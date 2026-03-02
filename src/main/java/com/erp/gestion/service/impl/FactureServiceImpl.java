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
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class FactureServiceImpl implements FactureService {

    private final FactureRepository factureRepository;
    private static final AtomicLong counter = new AtomicLong(1);

    /**
     * Génère automatiquement une facture après validation d'une commande.
     * Calcule HT, TVA 20%, TTC.
     */
    @Override
    @Transactional
    public FactureResponse genererFacture(Commande commande) {
        if (factureRepository.existsByCommandeId(commande.getId())) {
            throw new BusinessException("Une facture existe déjà pour la commande : " + commande.getNumero());
        }

        Facture facture = Facture.builder()
                .numero(genererNumeroFacture())
                .dateEmission(LocalDateTime.now())
                .statut(StatutFacture.NON_PAYEE)
                .commande(commande)
                .build();

        facture.calculerMontants(commande.getMontantTotal());
        facture = factureRepository.save(facture);

        log.info("Facture {} générée pour la commande {}", facture.getNumero(), commande.getNumero());
        return mapToResponse(facture);
    }

    @Override
    @Transactional(readOnly = true)
    public FactureResponse findById(Long id) {
        return mapToResponse(getFactureOrThrow(id));
    }

    @Override
    @Transactional(readOnly = true)
    public FactureResponse findByCommande(Long commandeId) {
        return factureRepository.findByCommandeId(commandeId)
                .map(this::mapToResponse)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Facture introuvable pour la commande id : " + commandeId));
    }

    @Override
    @Transactional(readOnly = true)
    public List<FactureResponse> findAll() {
        return factureRepository.findAll()
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    /**
     * Marque une facture comme payée.
     */
    @Override
    @Transactional
    public FactureResponse marquerPayee(Long id) {
        Facture facture = getFactureOrThrow(id);

        if (facture.getStatut() == StatutFacture.PAYEE) {
            throw new BusinessException("La facture " + facture.getNumero() + " est déjà payée");
        }

        facture.marquerPayee();
        facture = factureRepository.save(facture);

        log.info("Facture {} marquée payée", facture.getNumero());
        return mapToResponse(facture);
    }

    // ─── Helpers ─────────────────────────────────────────────────────────────────

    private Facture getFactureOrThrow(Long id) {
        return factureRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Facture", id));
    }

    private String genererNumeroFacture() {
        String date = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMM"));
        return "FAC-" + date + "-" + String.format("%04d", counter.getAndIncrement());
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
