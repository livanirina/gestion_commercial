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
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.concurrent.atomic.AtomicLong;
import java.util.stream.Collectors;

/**
 * Service Commande - Contient la logique métier principale :
 *  - Vérification du stock avant validation
 *  - Décrément du stock à la validation
 *  - Génération automatique de la facture
 *  - Restitution du stock en cas d'annulation
 */
@Service
@Slf4j
public class CommandeServiceImpl implements CommandeService {

    private final CommandeRepository commandeRepository;
    private final ClientRepository clientRepository;
    private final ProduitRepository produitRepository;
    private final FactureService factureService;

    // Compteur pour la numérotation (en production, utiliser une séquence DB)
    private static final AtomicLong counter = new AtomicLong(1);

    public CommandeServiceImpl(CommandeRepository commandeRepository,
                                ClientRepository clientRepository,
                                ProduitRepository produitRepository,
                                @Lazy FactureService factureService) {
        this.commandeRepository = commandeRepository;
        this.clientRepository = clientRepository;
        this.produitRepository = produitRepository;
        this.factureService = factureService;
    }

    @Override
    @Transactional
    public CommandeResponse create(CommandeRequest request) {
        // 1. Récupérer le client
        Client client = clientRepository.findById(request.getClientId())
                .orElseThrow(() -> new ResourceNotFoundException("Client", request.getClientId()));

        // 2. Créer la commande
        Commande commande = Commande.builder()
                .numero(genererNumero())
                .dateCommande(LocalDateTime.now())
                .statut(StatutCommande.EN_COURS)
                .client(client)
                .commentaire(request.getCommentaire())
                .build();

        // 3. Construire les lignes et vérifier la disponibilité des produits
        for (LigneCommandeRequest ligneReq : request.getLignes()) {
            Produit produit = produitRepository.findById(ligneReq.getProduitId())
                    .orElseThrow(() -> new ResourceNotFoundException("Produit", ligneReq.getProduitId()));

            LigneCommande ligne = LigneCommande.builder()
                    .produit(produit)
                    .quantite(ligneReq.getQuantite())
                    .prixUnitaire(produit.getPrixUnitaire())  // snapshot du prix
                    .build();

            commande.addLigne(ligne);
        }

        commande = commandeRepository.save(commande);
        log.info("Commande créée : {}", commande.getNumero());
        return mapToResponse(commande);
    }

    @Override
    @Transactional(readOnly = true)
    public CommandeResponse findById(Long id) {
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
    public List<CommandeResponse> findByClient(Long clientId) {
        return commandeRepository.findByClientId(clientId)
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    /**
     * Validation d'une commande.
     * ── Règles métier ──────────────────────────────────────────────────────────
     * 1. La commande doit être EN_COURS
     * 2. Vérification du stock pour TOUS les produits (atomique)
     * 3. Décrémentation des stocks
     * 4. Changement de statut → VALIDEE
     * 5. Génération automatique de la facture
     */
    @Override
    @Transactional
    public CommandeResponse valider(Long id) {
        Commande commande = commandeRepository.findByIdWithLignes(id)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", id));

        if (!commande.isEnCours()) {
            throw new BusinessException(
                "La commande " + commande.getNumero() +
                " ne peut pas être validée (statut actuel : " + commande.getStatut() + ")");
        }

        // ── 1. Vérification globale du stock (AVANT toute modification) ──────────
        List<String> erreurs = new ArrayList<>();
        for (LigneCommande ligne : commande.getLignes()) {
            Produit p = ligne.getProduit();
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

        // ── 2. Décrémentation atomique des stocks ─────────────────────────────────
        for (LigneCommande ligne : commande.getLignes()) {
            ligne.getProduit().diminuerStock(ligne.getQuantite());
            produitRepository.save(ligne.getProduit());
        }

        // ── 3. Changement de statut ───────────────────────────────────────────────
        commande.setStatut(StatutCommande.VALIDEE);
        commande = commandeRepository.save(commande);

        // ── 4. Génération automatique de la facture ───────────────────────────────
        factureService.genererFacture(commande);

        log.info("Commande {} validée. Facture générée.", commande.getNumero());
        return mapToResponse(commande);
    }

    /**
     * Annulation d'une commande.
     * Si la commande était VALIDEE, le stock est restitué.
     */
    @Override
    @Transactional
    public CommandeResponse annuler(Long id) {
        Commande commande = commandeRepository.findByIdWithLignes(id)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", id));

        if (commande.isAnnulee()) {
            throw new BusinessException("La commande " + commande.getNumero() + " est déjà annulée");
        }

        // Restitution du stock si la commande était validée
        if (commande.isValidee()) {
            for (LigneCommande ligne : commande.getLignes()) {
                ligne.getProduit().augmenterStock(ligne.getQuantite());
                produitRepository.save(ligne.getProduit());
            }
            log.info("Stock restitué après annulation de la commande {}", commande.getNumero());
        }

        commande.setStatut(StatutCommande.ANNULEE);
        commande = commandeRepository.save(commande);

        log.info("Commande {} annulée", commande.getNumero());
        return mapToResponse(commande);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        Commande commande = getCommandeOrThrow(id);
        if (commande.isValidee()) {
            throw new BusinessException("Impossible de supprimer une commande validée. Annulez-la d'abord.");
        }
        commandeRepository.deleteById(id);
        log.info("Commande supprimée : {}", id);
    }

    // ─── Helpers ─────────────────────────────────────────────────────────────────

    private Commande getCommandeOrThrow(Long id) {
        return commandeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", id));
    }

    private String genererNumero() {
        String date = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMM"));
        return "CMD-" + date + "-" + String.format("%04d", counter.getAndIncrement());
    }

    public CommandeResponse mapToResponse(Commande c) {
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
