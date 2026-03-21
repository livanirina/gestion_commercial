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
import java.security.Principal;

/**
 * Contrôleur REST - Commandes
 * Base URL : /api/commandes
 *
 * POST   /                    → Créer une commande                       [ADMIN]
 * GET    /                    → Lister toutes les commandes              [AUTH]
 * GET    /{id}                → Détail                                   [AUTH]
 * GET    /client/{clientId}   → Commandes d'un client                    [AUTH]
 * POST   /{id}/valider        → Valider (vérifie stock, génère facture)  [ADMIN]
 * POST   /{id}/annuler        → Annuler (restitue le stock si VALIDEE)   [ADMIN]
 * DELETE /{id}                → Supprimer (EN_COURS uniquement)          [ADMIN]
 */
@RestController
@RequestMapping("/api/commandes")
@RequiredArgsConstructor
public class CommandeController {

    private final CommandeService commandeService;

    @PostMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<CommandeResponse> create(@Valid @RequestBody CommandeRequest request, Principal principal) {
        return ResponseEntity.status(HttpStatus.CREATED).body(commandeService.create(request, principal.getName()));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<Page<CommandeResponse>> findAll(@PageableDefault(size = 20) Pageable pageable) {
        return ResponseEntity.ok(commandeService.findAllPaged(pageable));
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<CommandeResponse> findById(@PathVariable Long id) {
        return ResponseEntity.ok(commandeService.findById(id));
    }

    @GetMapping("/client/{clientId}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<List<CommandeResponse>> findByClient(@PathVariable Long clientId) {
        return ResponseEntity.ok(commandeService.findByClient(clientId));
    }

    @PostMapping("/{id}/valider")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<CommandeResponse> valider(@PathVariable Long id) {
        return ResponseEntity.ok(commandeService.valider(id));
    }

    @PostMapping("/{id}/annuler")
    @PreAuthorize("hasRole('ADMIN')")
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
