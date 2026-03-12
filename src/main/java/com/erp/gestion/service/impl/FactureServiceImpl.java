package com.erp.gestion.service.impl;

import com.erp.gestion.dto.response.FactureResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.exception.ResourceNotFoundException;
import com.erp.gestion.model.Commande;
import com.erp.gestion.model.Facture;
import com.erp.gestion.model.Client;
import com.erp.gestion.model.enums.StatutFacture;
import com.erp.gestion.repository.FactureRepository;
import com.erp.gestion.service.FactureService;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class FactureServiceImpl implements FactureService {

    private final FactureRepository factureRepository;

    /**
     * Génère automatiquement une facture après validation d'une commande.
     * Calcule HT, TVA 20%, TTC.
     * Le numéro est basé sur l'ID de séquence DB — garanti unique après redémarrage.
     */
    @Override
    @Transactional
    public FactureResponse genererFacture(@NonNull Commande commande) {
        if (factureRepository.existsByCommandeId(commande.getId())) {
            throw new BusinessException("Une facture existe déjà pour la commande : " + commande.getNumero());
        }

        Facture facture = Facture.builder()
                .numero("TEMP-" + java.util.UUID.randomUUID().toString())
                .dateEmission(LocalDateTime.now())
                .statut(StatutFacture.NON_PAYEE)
                .commande(commande)
                .build();

        facture.calculerMontants(commande.getMontantTotal());

        // Persist first to get the sequence ID, then set the number
        facture = factureRepository.save(facture);
        facture.setNumero(genererNumeroFacture(facture.getId()));
        facture = factureRepository.save(facture);

        log.info("Facture {} générée pour la commande {}", facture.getNumero(), commande.getNumero());
        return mapToResponse(facture);
    }

    @Override
    @Transactional(readOnly = true)
    public FactureResponse findById(@NonNull Long id) {
        return mapToResponse(getFactureOrThrow(id));
    }

    @Override
    @Transactional(readOnly = true)
    public FactureResponse findByCommande(Long commandeId) {
        return factureRepository.findByCommandeId(commandeId)
                .map(this::mapToResponse)
                .orElseThrow(() -> new ResourceNotFoundException("Facture", commandeId));  // #11 fix
    }

    @Override
    @Transactional(readOnly = true)
    public List<FactureResponse> findAll() {
        return factureRepository.findAll()
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public org.springframework.data.domain.Page<FactureResponse> findAllPaged(@NonNull org.springframework.data.domain.Pageable pageable) {
        return factureRepository.findAll(pageable)
                .map(this::mapToResponse);
    }

    /**
     * Marque une facture comme payée.
     */
    @Override
    @Transactional
    public FactureResponse marquerPayee(@NonNull Long id) {
        Facture facture = getFactureOrThrow(id);

        if (facture.getStatut() == StatutFacture.PAYEE) {
            throw new BusinessException("La facture " + facture.getNumero() + " est déjà payée");
        }
        if (facture.getStatut() == StatutFacture.ANNULEE) {
            throw new BusinessException("La facture " + facture.getNumero() + " est annulée et ne peut pas être payée");
        }

        facture.marquerPayee();
        facture = factureRepository.save(facture);

        log.info("Facture {} marquée payée", facture.getNumero());
        return mapToResponse(facture);
    }

    /**
     * Annule une facture suite à l'annulation de la commande associée. (#8 fix)
     */
    @Override
    @Transactional
    public FactureResponse annuler(@NonNull Long id) {
        Facture facture = getFactureOrThrow(id);

        if (facture.getStatut() == StatutFacture.ANNULEE) {
            throw new BusinessException("La facture " + facture.getNumero() + " est déjà annulée");
        }
        if (facture.getStatut() == StatutFacture.PAYEE) {
            throw new BusinessException(
                    "La facture " + facture.getNumero() + " est déjà payée — remboursement manuel requis");
        }

        facture.setStatut(StatutFacture.ANNULEE);
        facture = factureRepository.save(facture);

        log.info("Facture {} annulée", facture.getNumero());
        return mapToResponse(facture);
    }

    // ─── Helpers ─────────────────────────────────────────────────────────────────

    private Facture getFactureOrThrow(@NonNull Long id) {
        return factureRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Facture", id));
    }

    /**
     * Numéro basé sur l'ID de séquence DB — jamais réinitialisé après redémarrage. (#3 fix)
     */
    private String genererNumeroFacture(Long id) {
        String date = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMM"));
        return "FAC-" + date + "-" + String.format("%04d", id);
    }

    private FactureResponse mapToResponse(Facture f) {
        Client client = f.getCommande().getClient();
        return FactureResponse.builder()
                .id(f.getId())
                .numero(f.getNumero())
                .dateEmission(f.getDateEmission())
                .montantHT(f.getMontantHT())
                .tauxTVA(f.getTauxTVA())
                .montantTVA(f.getMontantTVA())
                .montantTTC(f.getMontantTTC())
                .statut(f.getStatut())
                .datePaiement(f.getDatePaiement())
                .commandeId(f.getCommande().getId())
                .commandeNumero(f.getCommande().getNumero())
                .clientNomComplet(client.getPrenom() + " " + client.getNom())
                .build();
    }
}
