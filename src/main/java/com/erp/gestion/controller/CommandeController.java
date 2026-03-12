package com.erp.gestion.controller;

import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import com.erp.gestion.service.CommandeService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.*;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Contrôleur REST - Commandes
 * Base URL : /api/commandes
 *
 * POST   /                    → Créer une commande
 * GET    /                    → Lister toutes les commandes
 * GET    /{id}                → Détail
 * GET    /client/{clientId}   → Commandes d'un client
 * POST   /{id}/valider        → Valider (vérifie stock, génère facture)  [ADMIN]
 * POST   /{id}/annuler        → Annuler (restitue le stock si VALIDEE)
 * DELETE /{id}                → Supprimer (EN_COURS uniquement)          [ADMIN]
 */
@RestController
@RequestMapping("/commandes")
@RequiredArgsConstructor
public class CommandeController {

    private final CommandeService commandeService;

    @PostMapping
    public ResponseEntity<CommandeResponse> create(@Valid @RequestBody CommandeRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(commandeService.create(request));
    }

    @GetMapping
    public ResponseEntity<Page<CommandeResponse>> findAll(@PageableDefault(size = 20) Pageable pageable) {
        return ResponseEntity.ok(commandeService.findAllPaged(pageable));
    }

    @GetMapping("/{id}")
    public ResponseEntity<CommandeResponse> findById(@PathVariable Long id) {
        return ResponseEntity.ok(commandeService.findById(id));
    }

    @GetMapping("/client/{clientId}")
    public ResponseEntity<List<CommandeResponse>> findByClient(@PathVariable Long clientId) {
        return ResponseEntity.ok(commandeService.findByClient(clientId));
    }

    @PostMapping("/{id}/valider")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<CommandeResponse> valider(@PathVariable Long id) {
        return ResponseEntity.ok(commandeService.valider(id));
    }

    @PostMapping("/{id}/annuler")
    public ResponseEntity<CommandeResponse> annuler(@PathVariable Long id) {
        return ResponseEntity.ok(commandeService.annuler(id));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        commandeService.delete(id);
        return ResponseEntity.noContent().build();
    }
}
