package com.erp.gestion.service.impl;

import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.request.LigneCommandeRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import com.erp.gestion.dto.response.LigneCommandeResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.exception.ResourceNotFoundException;
import com.erp.gestion.model.*;
import com.erp.gestion.model.enums.StatutCommande;
import com.erp.gestion.repository.*;
import com.erp.gestion.service.CommandeService;
import com.erp.gestion.service.FactureService;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Service Commande - Contient la logique métier principale :
 *  - Vérification du stock avant validation (verrou pessimiste pour éviter les conditions de course)
 *  - Décrément du stock à la validation
 *  - Génération automatique de la facture
 *  - Restitution du stock et annulation de la facture en cas d'annulation
 *
 * La dépendance circulaire avec {@link FactureService} est résolue par injection via
 * un setter dédié {@link #setFactureService(FactureService)} afin d'éviter la boucle.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class CommandeServiceImpl implements CommandeService {

    private final CommandeRepository commandeRepository;
    private final ClientRepository clientRepository;
    private final ProduitRepository produitRepository;
    private final FactureRepository factureRepository;
    private final UserRepository userRepository;

    // Injected by setter to avoid circular dependency with FactureService
    private FactureService factureService;

    /** Called by Spring after both beans are fully initialized. */
    public void setFactureService(FactureService factureService) {
        this.factureService = factureService;
    }

    @Override
    @Transactional
    public CommandeResponse create(@NonNull CommandeRequest request, @NonNull String username) {
        // 1. Récupérer l'utilisateur
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("User", "username", username));

        // 2. Récupérer le client
        @NonNull Client client = clientRepository.findById(request.getClientId())
                .orElseThrow(() -> new ResourceNotFoundException("Client", request.getClientId()));

        // 3. Créer la commande
        @NonNull Commande commande = Commande.builder()
                .numero("TEMP-" + UUID.randomUUID().toString())
                .dateCommande(LocalDateTime.now())
                .statut(StatutCommande.EN_COURS)
                .client(client)
                .commentaire(request.getCommentaire())
                .createdByUser(user)
                .build();

        // 3. Construire les lignes (numéro généré après persistance pour utiliser l'ID de séquence)
        for (LigneCommandeRequest ligneReq : request.getLignes()) {
            @NonNull Produit produit = produitRepository.findById(ligneReq.getProduitId())
                    .orElseThrow(() -> new ResourceNotFoundException("Produit", ligneReq.getProduitId()));

            LigneCommande ligne = LigneCommande.builder()
                    .produit(produit)
                    .quantite(ligneReq.getQuantite())
                    .prixUnitaire(produit.getPrixUnitaire())  // snapshot du prix
                    .build();

            commande.addLigne(ligne);
        }

        // 4. Persister d'abord pour obtenir l'ID de séquence, puis affecter le numéro
        commande = commandeRepository.save(commande);
        commande.setNumero(genererNumero(commande.getId()));
        commande = commandeRepository.save(commande);

        log.info("Commande créée : {}", commande.getNumero());
        return mapToResponse(commande);
    }

    @Override
    @Transactional(readOnly = true)
    public CommandeResponse findById(@NonNull Long id) {
        return mapToResponse(getCommandeOrThrow(id));
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponse> findAll() {
        return commandeRepository.findAll()
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponse> findAllByUsername(String username) {
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("User", "username", username));
        return commandeRepository.findByCreatedByUser(user)
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public org.springframework.data.domain.Page<CommandeResponse> findAllPaged(@NonNull org.springframework.data.domain.Pageable pageable) {
        return commandeRepository.findAll(pageable)
                .map(this::mapToResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponse> findByClient(Long clientId) {
        return commandeRepository.findByClientId(clientId)
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    /**
     * Validation d'une commande.
     * ── Règles métier ──────────────────────────────────────────────────────────
     * 1. La commande doit être EN_COURS
     * 2. Verrou pessimiste sur tous les produits concernés (évite la vente simultanée)
     * 3. Vérification du stock pour TOUS les produits (atomique)
     * 4. Décrémentation des stocks
     * 5. Changement de statut → VALIDEE
     * 6. Génération automatique de la facture
     */
    @Override
    @Transactional
    public CommandeResponse valider(@NonNull Long id) {
        Commande commande = commandeRepository.findByIdWithLignes(id)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", id));

        if (!commande.isEnCours()) {
            throw new BusinessException(
                "La commande " + commande.getNumero() +
                " ne peut pas être validée (statut actuel : " + commande.getStatut() + ")");
        }

        // ── 1. Verrou pessimiste sur tous les produits concernés ──────────────
        List<Long> produitIds = commande.getLignes().stream()
                .map(l -> l.getProduit().getId())
                .collect(Collectors.toList());
        Map<Long, Produit> produitsByIdLocked = produitRepository.findAllByIdWithLock(produitIds)
                .stream().collect(Collectors.toMap(Produit::getId, p -> p));

        // ── 2. Vérification globale du stock (AVANT toute modification) ───────
        List<String> erreurs = new ArrayList<>();
        for (LigneCommande ligne : commande.getLignes()) {
            Produit p = produitsByIdLocked.get(ligne.getProduit().getId());
            if (!p.isStockSuffisant(ligne.getQuantite())) {
                erreurs.add(String.format(
                    "Stock insuffisant pour '%s' (réf: %s) - Disponible: %d, Demandé: %d",
                    p.getDesignation(), p.getReference(),
                    p.getStockDisponible(), ligne.getQuantite()));
            }
        }

        if (!erreurs.isEmpty()) {
            throw new BusinessException("Validation impossible :\n" + String.join("\n", erreurs));
        }

        // ── 3. Décrémentation des stocks (objets verrouillés) ─────────────────
        for (LigneCommande ligne : commande.getLignes()) {
            Produit p = produitsByIdLocked.get(ligne.getProduit().getId());
            p.diminuerStock(ligne.getQuantite());
            produitRepository.save(p);
        }

        // ── 4. Changement de statut ───────────────────────────────────────────
        commande.setStatut(StatutCommande.VALIDEE);
        commande = commandeRepository.save(commande);

        // ── 5. Génération automatique de la facture ───────────────────────────
        factureService.genererFacture(commande);

        log.info("Commande {} validée. Facture générée.", commande.getNumero());
        return mapToResponse(commande);
    }

    /**
     * Annulation d'une commande.
     * Si la commande était VALIDEE : le stock est restitué ET la facture est annulée.
     */
    @Override
    @Transactional
    public CommandeResponse annuler(@NonNull Long id) {
        Commande commande = commandeRepository.findByIdWithLignes(id)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", id));

        if (commande.isAnnulee()) {
            throw new BusinessException("La commande " + commande.getNumero() + " est déjà annulée");
        }

        if (commande.isValidee()) {
            // Restitution du stock avec verrou pessimiste
            List<Long> produitIds = commande.getLignes().stream()
                    .map(l -> l.getProduit().getId())
                    .collect(Collectors.toList());
            Map<Long, Produit> locked = produitRepository.findAllByIdWithLock(produitIds)
                    .stream().collect(Collectors.toMap(Produit::getId, p -> p));

            for (LigneCommande ligne : commande.getLignes()) {
                Produit p = locked.get(ligne.getProduit().getId());
                p.augmenterStock(ligne.getQuantite());
                produitRepository.save(p);
            }
            log.info("Stock restitué après annulation de la commande {}", commande.getNumero());

            // Annulation de la facture associée (#8)
            factureRepository.findByCommandeId(commande.getId())
                    .ifPresent(facture -> {
                        factureService.annuler(facture.getId());
                        log.info("Facture {} annulée suite à l'annulation de la commande {}",
                                facture.getNumero(), commande.getNumero());
                    });
        }

        commande.setStatut(StatutCommande.ANNULEE);
        Commande savedCommande = commandeRepository.save(commande);

        log.info("Commande {} annulée", savedCommande.getNumero());
        return mapToResponse(savedCommande);
    }

    @Override
    @Transactional(readOnly = true)
    public long count() {
        return commandeRepository.count();
    }

    @Override
    @Transactional(readOnly = true)
    public long countByUsername(String username) {
        User user = userRepository.findByUsername(username).orElse(null);
        return user != null ? commandeRepository.countByCreatedByUserId(user.getId()) : 0;
    }

    @Override
    @Transactional(readOnly = true)
    public BigDecimal calculateTotalRevenue() {
        BigDecimal result = commandeRepository.calculateTotalRevenue();
        return result != null ? result : BigDecimal.ZERO;
    }

    @Override
    @Transactional(readOnly = true)
    public BigDecimal calculateTotalRevenueByUsername(String username) {
        User user = userRepository.findByUsername(username).orElse(null);
        if (user == null) return BigDecimal.ZERO;
        BigDecimal result = commandeRepository.calculateTotalRevenueByCreatedByUserId(user.getId());
        return result != null ? result : BigDecimal.ZERO;
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponse> findRecentOrders(int limit) {
        return commandeRepository.findAll(
                org.springframework.data.domain.PageRequest.of(0, limit, 
                    org.springframework.data.domain.Sort.by(org.springframework.data.domain.Sort.Direction.DESC, "dateCommande"))
            ).stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponse> findRecentOrdersByUsername(int limit, String username) {
        User user = userRepository.findByUsername(username).orElse(null);
        if (user == null) return Collections.emptyList();
        
        List<Commande> commandes = commandeRepository.findByCreatedByUser(user);
        return commandes.stream()
                .sorted(Comparator.comparing(Commande::getDateCommande).reversed())
                .limit(limit)
                .map(this::mapToResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public void delete(@NonNull Long id) {
        Commande commande = getCommandeOrThrow(id);
        if (!commande.isEnCours()) {
            throw new BusinessException("Seules les commandes en cours peuvent être supprimées. Annulez-la d'abord si nécessaire.");
        }
        commandeRepository.delete(commande);
        log.info("Commande supprimée : {}", commande.getNumero());
    }

    private Commande getCommandeOrThrow(@NonNull Long id) {
        return commandeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", id));
    }

    private String genererNumero(Long id) {
        String date = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd"));
        return "CMD-" + date + "-" + String.format("%04d", id);
    }

    private CommandeResponse mapToResponse(@NonNull Commande c) {
        List<LigneCommandeResponse> lignesDto = c.getLignes().stream()
                .map(l -> LigneCommandeResponse.builder()
                        .id(l.getId())
                        .produitId(l.getProduit().getId())
                        .produitDesignation(l.getProduit().getDesignation())
                        .produitReference(l.getProduit().getReference())
                        .quantite(l.getQuantite())
                        .prixUnitaire(l.getPrixUnitaire())
                        .sousTotal(l.getSousTotal())
                        .build())
                .collect(Collectors.toList());

        return CommandeResponse.builder()
                .id(c.getId())
                .numero(c.getNumero())
                .dateCommande(c.getDateCommande())
                .statut(c.getStatut())
                .clientId(c.getClient().getId())
                .clientNomComplet(c.getClient().getPrenom() + " " + c.getClient().getNom())
                .lignes(lignesDto)
                .montantTotal(c.getMontantTotal())
                .commentaire(c.getCommentaire())
                .factureId(c.getFacture() != null ? c.getFacture().getId() : null)
                .build();
    }
}
