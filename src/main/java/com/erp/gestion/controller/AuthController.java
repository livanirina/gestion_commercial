package com.erp.gestion.controller;

import com.erp.gestion.dto.request.LoginRequest;
import com.erp.gestion.dto.request.RegisterRequest;
import com.erp.gestion.dto.response.AuthResponse;
import com.erp.gestion.service.AuthService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.*;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Contrôleur d'authentification.
 * Endpoints publics : POST /auth/login, POST /auth/register
 */
@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    /**
     * Connexion : retourne un token JWT.
     * POST /api/auth/login
     */
    @PostMapping("/login")
    public ResponseEntity<AuthResponse> login(@Valid @RequestBody LoginRequest request) {
        return ResponseEntity.ok(authService.login(request));
    }

    /**
     * Inscription d'un nouvel utilisateur (ADMIN uniquement).
     * POST /api/auth/register
     */
    @PostMapping("/register")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<AuthResponse> register(@Valid @RequestBody RegisterRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(authService.register(request));
    }

    /**
     * Déconnexion (côté serveur, redirection simple).
     * GET /api/auth/logout
     */
    @GetMapping("/logout")
    public ResponseEntity<Void> logout() {
        // En stateless JWT, le logout se fait côté client par suppression du token.
        // Ici on retourne une réponse OK pour éviter le 500.
        return ResponseEntity.status(HttpStatus.SEE_OTHER)
                .header(HttpHeaders.LOCATION, "/api/ui/login")
                .build();
    }
}
