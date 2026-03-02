package com.erp.gestion.controller;

import com.erp.gestion.dto.response.FactureResponse;
import com.erp.gestion.service.FactureService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Contrôleur REST - Factures
 * Base URL : /api/factures
 *
 * Les factures sont générées automatiquement lors de la validation d'une commande.
 * Ce contrôleur permet la consultation et le marquage du paiement.
 */
@RestController
@RequestMapping("/factures")
@RequiredArgsConstructor
public class FactureController {

    private final FactureService factureService;

    @GetMapping
    public ResponseEntity<List<FactureResponse>> findAll() {
        return ResponseEntity.ok(factureService.findAll());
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
     * PATCH /api/factures/{id}/payer
     */
    @PatchMapping("/{id}/payer")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<FactureResponse> marquerPayee(@PathVariable Long id) {
        return ResponseEntity.ok(factureService.marquerPayee(id));
    }
}
