package com.erp.gestion.controller;

import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.request.UpdateProfileRequest;
import com.erp.gestion.service.ClientService;
import com.erp.gestion.service.CommandeService;
import com.erp.gestion.service.ProduitService;
import com.erp.gestion.service.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * Contrôleur pour les fonctionnalités utilisateur standard.
 * Routes : /user/**
 *
 * Toute logique métier (filtrage des commandes par utilisateur,
 * mise à jour du profil) est déléguée à {@link UserService}.
 */
@Controller
@RequestMapping("/user")
@RequiredArgsConstructor
@Slf4j
public class UserController {

    private final ClientService clientService;
    private final ProduitService produitService;
    private final CommandeService commandeService;
    private final UserService userService;

    // ── Dashboard ─────────────────────────────────────────────────────────────

    @GetMapping("/dashboard")
    public String userDashboard(Model model, Authentication authentication) {
        String username = authentication.getName();
        var myOrders = userService.findOrdersByUsername(username);

        model.addAttribute("username", username);
        model.addAttribute("totalOrders", myOrders.size());
        model.addAttribute("recentOrders", myOrders.stream().limit(5).toList());
        model.addAttribute("personalCA", userService.calculatePersonalRevenue(username));
        model.addAttribute("availableProducts", produitService.findAll().stream()
                .filter(p -> p.getStockDisponible() > 0).toList());

        return "user/dashboard";
    }

    // ── Produits (consultation) ────────────────────────────────────────────────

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

    // ── Commandes personnelles ─────────────────────────────────────────────────

    @GetMapping("/orders")
    public String listMyOrders(Model model, Authentication authentication) {
        model.addAttribute("orders", userService.findOrdersByUsername(authentication.getName()));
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
            commandeService.create(request, authentication.getName());
            redirectAttributes.addFlashAttribute("success", "Commande créée avec succès !");
        } catch (Exception e) {
            log.warn("Erreur lors de la création de commande pour '{}': {}", authentication.getName(), e.getMessage());
            redirectAttributes.addFlashAttribute("error", "Erreur lors de la commande : " + e.getMessage());
        }
        return "redirect:/user/orders";
    }

    @GetMapping("/orders/{id}")
    public String orderDetail(@PathVariable Long id, Authentication authentication, Model model) {
        // userService enforces that the order belongs to the current user
        model.addAttribute("order", userService.findOrderByIdAndUsername(id, authentication.getName()));
        return "user/order-detail";
    }

    // ── Profil ────────────────────────────────────────────────────────────────

    @GetMapping("/profile")
    public String profile(Model model, Authentication authentication) {
        model.addAttribute("username", authentication.getName());
        model.addAttribute("user", userService.findByUsername(authentication.getName()));
        model.addAttribute("updateRequest", new UpdateProfileRequest());
        return "user/profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@Valid @ModelAttribute UpdateProfileRequest updateRequest,
                                Authentication authentication,
                                RedirectAttributes redirectAttributes) {
        try {
            userService.updateProfile(authentication.getName(), updateRequest);
            redirectAttributes.addFlashAttribute("success", "Profil mis à jour avec succès !");
        } catch (Exception e) {
            log.warn("Erreur mise à jour profil pour '{}': {}", authentication.getName(), e.getMessage());
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/user/profile";
    }

    // ── Clients (lecture seule) ───────────────────────────────────────────────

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
}
