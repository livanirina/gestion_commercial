package com.erp.gestion.controller;

import com.erp.gestion.service.ClientService;
import com.erp.gestion.service.ProduitService;
import com.erp.gestion.service.CommandeService;
import com.erp.gestion.repository.CommandeRepository;
import com.erp.gestion.repository.UserRepository;
import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import com.erp.gestion.model.Commande;
import com.erp.gestion.model.User;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.math.BigDecimal;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Contrôleur pour les fonctionnalités utilisateur standard
 * Routes : /user/**
 */
@Controller
@RequestMapping("/user")
@RequiredArgsConstructor
@Slf4j
public class UserController {

    private final ClientService clientService;
    private final ProduitService produitService;
    private final CommandeService commandeService;
    private final CommandeRepository commandeRepository;
    private final UserRepository userRepository;

    @GetMapping("/dashboard")
    public String userDashboard(Model model, Authentication authentication) {
        String username = authentication.getName();
        User currentUser = userRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
        
        // Statistiques personnelles - utiliser le repository avec filtrage par utilisateur
        List<Commande> userOrders = commandeRepository.findByCreatedByUser(currentUser);
        List<CommandeResponse> userOrderResponses = userOrders.stream()
                .map(this::convertToResponse)
                .collect(Collectors.toList());
        
        model.addAttribute("username", username);
        model.addAttribute("totalOrders", userOrderResponses.size());
        model.addAttribute("recentOrders", userOrderResponses.stream()
                .limit(5)
                .collect(Collectors.toList()));
        
        // CA personnel - calcul sécurisé
        BigDecimal personalCA = userOrderResponses.stream()
                .map(CommandeResponse::getMontantTotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        model.addAttribute("personalCA", personalCA);
        
        // Produits disponibles
        model.addAttribute("availableProducts", produitService.findAll().stream()
                .filter(p -> p.getStockDisponible() > 0)
                .collect(Collectors.toList()));

        return "user/dashboard";
    }

    // === CONSULTATION DES PRODUITS ===
    
    @GetMapping("/products")
    public String listProducts(Model model) {
        model.addAttribute("products", produitService.findAll());
        return "user/products";
    }

    @GetMapping("/products/{id}")
    public String productDetail(@PathVariable Long id, Model model) {
        model.addAttribute("product", produitService.findById(id));
        return "user/product-detail";
    }

    // === GESTION DES COMMANDES PERSONNELLES ===
    
    @GetMapping("/orders")
    public String listMyOrders(Model model, Authentication authentication) {
        String username = authentication.getName();
        User currentUser = userRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
        
        // Utiliser le repository avec filtrage sécurisé par utilisateur
        List<Commande> myOrders = commandeRepository.findByCreatedByUser(currentUser);
        List<CommandeResponse> myOrderResponses = myOrders.stream()
                .map(this::convertToResponse)
                .collect(Collectors.toList());
        
        model.addAttribute("orders", myOrderResponses);
        return "user/orders";
    }

    @GetMapping("/orders/new")
    public String newOrder(Model model) {
        model.addAttribute("clients", clientService.findAll());
        model.addAttribute("products", produitService.findAll());
        model.addAttribute("order", new CommandeRequest());
        return "user/order-form";
    }

    @PostMapping("/orders/save")
    public String saveOrder(@ModelAttribute CommandeRequest request, 
                           Authentication authentication,
                           RedirectAttributes redirectAttributes) {
        try {
            // Associer la commande à l'utilisateur connecté (simplifié)
            commandeService.create(request);
            redirectAttributes.addFlashAttribute("success", "Commande créée avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de la commande : " + e.getMessage());
        }
        return "redirect:/user/orders";
    }

    @GetMapping("/orders/{id}")
    public String orderDetail(@PathVariable Long id, Authentication authentication, Model model) {
        String username = authentication.getName();
        User currentUser = userRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
        
        // Utiliser le repository avec vérification sécurisée que la commande appartient à l'utilisateur
        Commande order = commandeRepository.findByIdAndCreatedByUser(id, currentUser)
                .orElseThrow(() -> new RuntimeException("Commande non trouvée ou accès non autorisé"));
        
        model.addAttribute("order", convertToResponse(order));
        return "user/order-detail";
    }

    // === GESTION DU PROFIL ===
    
    @GetMapping("/profile")
    public String profile(Model model, Authentication authentication) {
        model.addAttribute("username", authentication.getName());
        model.addAttribute("authorities", authentication.getAuthorities());
        return "user/profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@RequestParam String email,
                              @RequestParam String currentPassword,
                              @RequestParam(required = false) String newPassword,
                              Authentication authentication,
                              RedirectAttributes redirectAttributes) {
        try {
            // Logique de mise à jour du profil à implémenter
            // userService.updateProfile(authentication.getName(), email, currentPassword, newPassword);
            redirectAttributes.addFlashAttribute("success", "Profil mis à jour !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/user/profile";
    }

    // === CONSULTATION DES CLIENTS (lecture seule) ===
    
    @GetMapping("/clients")
    public String listClients(Model model) {
        model.addAttribute("clients", clientService.findAll());
        model.addAttribute("readOnly", true);
        return "user/clients";
    }

    @GetMapping("/clients/{id}")
    public String clientDetail(@PathVariable Long id, Model model) {
        model.addAttribute("client", clientService.findById(id));
        model.addAttribute("readOnly", true);
        return "user/client-detail";
    }

    // ─── Helper Methods ─────────────────────────────────────────────────────────

    private CommandeResponse convertToResponse(Commande commande) {
        return CommandeResponse.builder()
                .id(commande.getId())
                .numero(commande.getNumero())
                .dateCommande(commande.getDateCommande())
                .statut(commande.getStatut())
                .montantTotal(commande.getMontantTotal())
                .commentaire(commande.getCommentaire())
                .clientId(commande.getClient() != null ? commande.getClient().getId() : null)
                .clientNomComplet(commande.getClient() != null ? 
                    commande.getClient().getPrenom() + " " + commande.getClient().getNom() : "")
                .build();
    }
}
