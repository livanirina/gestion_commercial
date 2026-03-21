package com.erp.gestion.controller;

import com.erp.gestion.dto.response.FactureResponse;
import com.erp.gestion.service.FactureService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;


/**
 * Contrôleur REST - Factures
 * Base URL : /api/factures
 *
 * Les factures sont générées automatiquement lors de la validation d'une commande.
 * Ce contrôleur permet la consultation et le marquage du paiement.
 *
 * PATCH  /{id}/payer   → Marquer payée     [ADMIN]
 * PATCH  /{id}/annuler → Annuler           [ADMIN]
 */
@RestController
@RequestMapping("/api/factures")
@RequiredArgsConstructor
public class FactureController {

    private final FactureService factureService;

    @GetMapping
    public ResponseEntity<Page<FactureResponse>> findAll(@PageableDefault(size = 20) Pageable pageable) {
        return ResponseEntity.ok(factureService.findAllPaged(pageable));
    }

    @GetMapping("/{id}")
    public ResponseEntity<FactureResponse> findById(@PathVariable Long id) {
        return ResponseEntity.ok(factureService.findById(id));
    }

    @GetMapping("/commande/{commandeId}")
    public ResponseEntity<FactureResponse> findByCommande(@PathVariable Long commandeId) {
        return ResponseEntity.ok(factureService.findByCommande(commandeId));
    }

    /**
     * Marque une facture comme payée.
     */
    @PatchMapping("/{id}/payer")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<FactureResponse> marquerPayee(@PathVariable Long id) {
        return ResponseEntity.ok(factureService.marquerPayee(id));
    }

    /**
     * Annule manuellement une facture (cas de correction administrative).
     * Note : l'annulation automatique passe par CommandeService.annuler().
     */
    @PatchMapping("/{id}/annuler")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<FactureResponse> annuler(@PathVariable Long id) {
        return ResponseEntity.ok(factureService.annuler(id));
    }
}

