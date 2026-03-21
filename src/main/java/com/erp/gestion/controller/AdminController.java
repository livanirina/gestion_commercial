package com.erp.gestion.controller;

import com.erp.gestion.service.ClientService;
import com.erp.gestion.service.ProduitService;
import com.erp.gestion.service.CommandeService;
import com.erp.gestion.service.AuthService;
import com.erp.gestion.repository.UserRepository;
import com.erp.gestion.dto.request.ClientRequest;
import com.erp.gestion.dto.request.ProduitRequest;
import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.request.RegisterRequest;
import com.erp.gestion.model.enums.Role;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.validation.BindingResult;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.math.BigDecimal;

/**
 * Contrôleur pour les fonctionnalités administrateur
 * Routes : /admin/**
 */
@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminController {

    private final ClientService clientService;
    private final ProduitService produitService;
    private final CommandeService commandeService;
    private final AuthService authService;
    private final UserRepository userRepository;

    @GetMapping("/dashboard")
    @PreAuthorize("hasRole('ADMIN')")
    public String adminDashboard(Model model) {
        // Statistiques globales optimisées
        model.addAttribute("totalClients", clientService.count());
        model.addAttribute("totalProduits", produitService.count());
        model.addAttribute("totalCommandes", commandeService.count());
        model.addAttribute("totalUsers", userRepository.count());
        
        // Chiffre d'affaires total optimisé
        BigDecimal caTotal = commandeService.calculateTotalRevenue();
        model.addAttribute("caTotal", caTotal);
        
        // Commandes récentes (limité pour performance)
        model.addAttribute("recentCommandes", commandeService.findRecentOrders(10));
        
        // Produits en stock faible (optimisé)
        model.addAttribute("lowStockProducts", produitService.findLowStockProducts(5));

        return "admin/dashboard";
    }

    // === GESTION DES UTILISATEURS ===
    
    @GetMapping("/users")
    @PreAuthorize("hasRole('ADMIN')")
    public String listUsers(Model model) {
        // Utiliser une liste simple pour l'instant
        model.addAttribute("users", userRepository.findAll());
        return "admin/users";
    }

    @GetMapping("/users/new")
    @PreAuthorize("hasRole('ADMIN')")
    public String newUser(Model model) {
        model.addAttribute("registerRequest", new RegisterRequest());
        model.addAttribute("isNew", true);
        return "admin/user-form";
    }

    @PostMapping("/users/save")
    @PreAuthorize("hasRole('ADMIN')")
    public String saveUser(@Valid @ModelAttribute RegisterRequest request,
                          BindingResult result,
                          RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Erreur de validation : " + result.getAllErrors().get(0).getDefaultMessage());
            return "redirect:/admin/users/new";
        }
        try {
            // Role is chosen by the admin in the form (defaults to ROLE_USER if not provided)
            if (request.getRole() == null) {
                request.setRole(Role.ROLE_USER);
            }
            authService.register(request);
            redirectAttributes.addFlashAttribute("success", "Utilisateur créé avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/admin/users";
    }

    @PostMapping("/users/{id}/promote")
    @PreAuthorize("hasRole('ADMIN')")
    public String promoteUser(@PathVariable Long id, 
                            @RequestParam Role newRole,
                            RedirectAttributes redirectAttributes) {
        try {
            authService.promoteUser(id, newRole);
            redirectAttributes.addFlashAttribute("success", "Utilisateur promu avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/admin/users";
    }

    // === GESTION DES CLIENTS ===
    
    @GetMapping("/clients")
    @PreAuthorize("hasRole('ADMIN')")
    public String listClients(Model model) {
        model.addAttribute("clients", clientService.findAll());
        return "admin/clients";
    }

    @GetMapping("/clients/new")
    @PreAuthorize("hasRole('ADMIN')")
    public String newClient(Model model) {
        model.addAttribute("client", new ClientRequest());
        model.addAttribute("isNew", true);
        return "admin/client-form";
    }

    @GetMapping("/clients/edit/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String editClient(@PathVariable Long id, Model model) {
        model.addAttribute("client", clientService.findById(id));
        model.addAttribute("clientId", id);
        model.addAttribute("isNew", false);
        return "admin/client-form";
    }

    @PostMapping("/clients/save")
    @PreAuthorize("hasRole('ADMIN')")
    public String saveClient(@Valid @ModelAttribute ClientRequest request, 
                            BindingResult result,
                            @RequestParam(required = false) Long id,
                            RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("error", "Erreur de validation : " + result.getAllErrors().get(0).getDefaultMessage());
            return id != null ? "redirect:/admin/clients/edit/" + id : "redirect:/admin/clients/new";
        }
        
        try {
            if (id == null) {
                clientService.create(request);
                redirectAttributes.addFlashAttribute("success", "Client créé avec succès !");
            } else {
                clientService.update(id, request);
                redirectAttributes.addFlashAttribute("success", "Client mis à jour !");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de l'opération : " + e.getMessage());
        }
        return "redirect:/admin/clients";
    }

    @PostMapping("/clients/delete/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String deleteClient(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            clientService.delete(id);
            redirectAttributes.addFlashAttribute("success", "Client supprimé !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Impossible de supprimer le client : " + e.getMessage());
        }
        return "redirect:/admin/clients";
    }

    // === GESTION DES PRODUITS ===
    
    @GetMapping("/products")
    @PreAuthorize("hasRole('ADMIN')")
    public String listProducts(Model model) {
        model.addAttribute("products", produitService.findAll());
        return "admin/products";
    }

    @GetMapping("/products/new")
    @PreAuthorize("hasRole('ADMIN')")
    public String newProduct(Model model) {
        model.addAttribute("product", new ProduitRequest());
        model.addAttribute("isNew", true);
        return "admin/product-form";
    }

    @GetMapping("/products/edit/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String editProduct(@PathVariable Long id, Model model) {
        model.addAttribute("product", produitService.findById(id));
        model.addAttribute("productId", id);
        model.addAttribute("isNew", false);
        return "admin/product-form";
    }

    @PostMapping("/products/save")
    @PreAuthorize("hasRole('ADMIN')")
    public String saveProduct(@ModelAttribute ProduitRequest request, 
                             @RequestParam(required = false) Long id,
                             RedirectAttributes redirectAttributes) {
        try {
            if (id == null) {
                produitService.create(request);
                redirectAttributes.addFlashAttribute("success", "Produit créé avec succès !");
            } else {
                produitService.update(id, request);
                redirectAttributes.addFlashAttribute("success", "Produit mis à jour !");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/admin/products";
    }

    @PostMapping("/products/delete/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String deleteProduct(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            produitService.delete(id);
            redirectAttributes.addFlashAttribute("success", "Produit supprimé !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de la suppression : " + e.getMessage());
        }
        return "redirect:/admin/products";
    }

    // === GESTION DES COMMANDES ===
    
    @GetMapping("/orders")
    @PreAuthorize("hasRole('ADMIN')")
    public String listOrders(Model model) {
        model.addAttribute("orders", commandeService.findAll());
        return "admin/orders";
    }

    @GetMapping("/orders/new")
    @PreAuthorize("hasRole('ADMIN')")
    public String newOrder(Model model) {
        model.addAttribute("clients", clientService.findAll());
        model.addAttribute("products", produitService.findAll());
        model.addAttribute("order", new CommandeRequest());
        return "admin/order-form";
    }

    @PostMapping("/orders/save")
    @PreAuthorize("hasRole('ADMIN')")
    public String saveOrder(@ModelAttribute CommandeRequest request, 
                           Principal principal,
                           RedirectAttributes redirectAttributes) {
        try {
            commandeService.create(request, principal.getName());
            redirectAttributes.addFlashAttribute("success", "Commande créée avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de la commande : " + e.getMessage());
        }
        return "redirect:/admin/orders";
    }

    @GetMapping("/orders/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String orderDetail(@PathVariable Long id, Model model) {
        model.addAttribute("order", commandeService.findById(id));
        return "admin/order-detail";
    }

    @PostMapping("/orders/{id}/validate")
    @PreAuthorize("hasRole('ADMIN')")
    public String validateOrder(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            commandeService.valider(id);
            redirectAttributes.addFlashAttribute("success", "Commande validée !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de la validation : " + e.getMessage());
        }
        return "redirect:/admin/orders";
    }

    @PostMapping("/orders/{id}/cancel")
    @PreAuthorize("hasRole('ADMIN')")
    public String cancelOrder(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            commandeService.annuler(id);
            redirectAttributes.addFlashAttribute("success", "Commande annulée !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de l'annulation : " + e.getMessage());
        }
        return "redirect:/admin/orders";
    }

    // === STATISTIQUES ===
    
    @GetMapping("/statistics")
    @PreAuthorize("hasRole('ADMIN')")
    public String statistics(Model model) {
        // Use optimised count/aggregate methods — do NOT load all entities into memory
        model.addAttribute("totalClients", clientService.count());
        model.addAttribute("totalProducts", produitService.count());
        model.addAttribute("totalOrders", commandeService.count());
        model.addAttribute("totalUsers", userRepository.count());
        model.addAttribute("caTotal", commandeService.calculateTotalRevenue());
        return "admin/statistics";
    }

    // === PARAMÈTRES ===
    
    @GetMapping("/settings")
    @PreAuthorize("hasRole('ADMIN')")
    public String settings() {
        return "admin/settings";
    }
}
