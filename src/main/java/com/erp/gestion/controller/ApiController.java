package com.erp.gestion.controller;

import com.erp.gestion.dto.request.LoginRequest;
import com.erp.gestion.dto.response.AuthResponse;
import com.erp.gestion.service.AuthService;
import com.erp.gestion.service.ClientService;
import com.erp.gestion.service.ProduitService;
import com.erp.gestion.service.CommandeService;
import com.erp.gestion.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * Contrôleur pour les pages API (JWT)
 */
@Controller
@RequestMapping("/api")
@RequiredArgsConstructor
@Slf4j
public class ApiController {

    private final ClientService clientService;
    private final ProduitService produitService;
    private final CommandeService commandeService;
    private final UserRepository userRepository;
    private final AuthService authService;

    @GetMapping("/login")
    public String apiLogin() {
        return "api-login";
    }

    @PostMapping("/auth/login")
    @ResponseBody
    public AuthResponse apiAuthLogin(@RequestBody LoginRequest request) {
        try {
            log.info("Tentative de connexion pour: {}", request.getUsername());
            return authService.login(request);
        } catch (Exception e) {
            log.error("Erreur de connexion: {}", e.getMessage());
            throw new RuntimeException("Identifiants invalides");
        }
    }

    @GetMapping("/admin/dashboard")
    public String apiAdminDashboard(Model model, Authentication authentication) {
        // Statistiques
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalClients", clientService.count());
        stats.put("totalProduits", produitService.count());
        stats.put("totalCommandes", commandeService.count());
        stats.put("totalUsers", userRepository.count());
        
        // Informations utilisateur
        stats.put("currentUser", authentication.getName());
        stats.put("isAdmin", authentication.getAuthorities().stream()
                .anyMatch(auth -> auth.getAuthority().equals("ROLE_ADMIN")));
        
        model.addAttribute("stats", stats);
        
        return "api-dashboard";
    }

    @GetMapping("/user/dashboard")
    public String apiUserDashboard(Model model, Authentication authentication) {
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalClients", clientService.count());
        stats.put("totalProduits", produitService.count());
        stats.put("currentUser", authentication.getName());
        
        model.addAttribute("stats", stats);
        
        return "api-user-dashboard";
    }
}
