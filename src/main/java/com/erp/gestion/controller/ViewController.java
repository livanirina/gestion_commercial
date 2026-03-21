package com.erp.gestion.controller;

import com.erp.gestion.service.ClientService;
import com.erp.gestion.service.ProduitService;
import com.erp.gestion.service.CommandeService;
import com.erp.gestion.service.AuthService;
import com.erp.gestion.repository.UserRepository;
import com.erp.gestion.dto.request.RegisterRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.erp.gestion.dto.request.ClientRequest;
import com.erp.gestion.dto.request.ProduitRequest;
import com.erp.gestion.dto.request.CommandeRequest;

import java.math.BigDecimal;
import java.util.stream.Collectors;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletResponse;
import com.erp.gestion.dto.request.LoginRequest;

@Controller
@RequiredArgsConstructor
public class ViewController {

    private final ClientService clientService;
    private final ProduitService produitService;
    private final CommandeService commandeService;
    private final UserRepository userRepository;
    private final AuthService authService;

    @GetMapping("/")
    public String dashboard(Model model, Authentication authentication) {
        if (authentication != null) {
            model.addAttribute("username", authentication.getName());
            // Ajouter les informations de rôle pour le template
            boolean isAdmin = authentication.getAuthorities().stream()
                .anyMatch(auth -> auth.getAuthority().equals("ROLE_ADMIN"));
            model.addAttribute("isAdmin", isAdmin);
        }
        
        // Data for stats
        model.addAttribute("totalClients", clientService.findAll().size());
        model.addAttribute("totalProduits", produitService.findAll().size());
        
        // Simple CA calcul (total of all validated commandes)
        BigDecimal ca = commandeService.findAll().stream()
                .map(c -> c.getMontantTotal())
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        model.addAttribute("caTotal", ca);
        
        // Recent commandes
        model.addAttribute("recentCommandes", commandeService.findAll().stream()
                .limit(5)
                .collect(Collectors.toList()));

        return "index";
    }

    @GetMapping("/ui/login")
    public String login() {
        return "login";
    }

    @PostMapping("/ui/login-process")
    public String processLogin(
            @RequestParam String username,
            @RequestParam String password,
            HttpServletResponse response,
            RedirectAttributes redirectAttributes) {
        try {
            LoginRequest loginRequest = new LoginRequest();
            loginRequest.setUsername(username);
            loginRequest.setPassword(password);
            
            var authResponse = authService.login(loginRequest);
            
            Cookie jwtCookie = new Cookie("jwt", authResponse.getToken());
            jwtCookie.setHttpOnly(true);
            jwtCookie.setPath("/api"); 
            jwtCookie.setMaxAge(24 * 60 * 60); // 1 day
            response.addCookie(jwtCookie);
            
            return "redirect:/";
        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/ui/login?error=true";
        }
    }

    @GetMapping("/ui/logout")
    public String processLogout(HttpServletResponse response) {
        Cookie jwtCookie = new Cookie("jwt", null);
        jwtCookie.setMaxAge(0);
        jwtCookie.setPath("/api");
        response.addCookie(jwtCookie);
        return "redirect:/ui/login";
    }

    @GetMapping("/ui/register")
    public String register(Model model) {
        model.addAttribute("registerRequest", new RegisterRequest());
        return "register";
    }

    @PostMapping("/ui/register")
    public String processRegistration(@ModelAttribute RegisterRequest registerRequest, 
                                     RedirectAttributes redirectAttributes) {
        try {
            authService.register(registerRequest);
            redirectAttributes.addFlashAttribute("success", "Inscription réussie ! Vous pouvez maintenant vous connecter.");
            return "redirect:/ui/login";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de l'inscription : " + e.getMessage());
            return "redirect:/ui/register";
        }
    }

    @GetMapping("/ui/clients")
    public String listClients(Model model) {
        model.addAttribute("clients", clientService.findAll());
        return "clients";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/clients/nouveau")
    public String nouveauClient(Model model) {
        model.addAttribute("client", new ClientRequest());
        model.addAttribute("isNew", true);
        return "clients-form";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/clients/modifier/{id}")
    public String modifierClient(@PathVariable Long id, Model model) {
        model.addAttribute("client", clientService.findById(id));
        model.addAttribute("clientId", id);
        model.addAttribute("isNew", false);
        return "clients-form";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping("/ui/clients/enregistrer")
    public String enregistrerClient(@ModelAttribute ClientRequest request, 
                                   @RequestParam(required = false) Long id,
                                   RedirectAttributes redirectAttributes) {
        try {
            if (id == null) {
                clientService.create(request);
                redirectAttributes.addFlashAttribute("success", "Client créé avec succès !");
            } else {
                clientService.update(id, request);
                redirectAttributes.addFlashAttribute("success", "Client mis à jour !");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/ui/clients";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/clients/supprimer/{id}")
    public String supprimerClient(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            clientService.delete(id);
            redirectAttributes.addFlashAttribute("success", "Client supprimé !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Impossible de supprimer le client : " + e.getMessage());
        }
        return "redirect:/ui/clients";
    }

    @GetMapping("/ui/produits")
    public String listProduits(Model model) {
        model.addAttribute("produits", produitService.findAll());
        return "produits";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/produits/nouveau")
    public String nouveauProduit(Model model) {
        model.addAttribute("produit", new ProduitRequest());
        model.addAttribute("isNew", true);
        return "produits-form";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/produits/modifier/{id}")
    public String modifierProduit(@PathVariable Long id, Model model) {
        model.addAttribute("produit", produitService.findById(id));
        model.addAttribute("produitId", id);
        model.addAttribute("isNew", false);
        return "produits-form";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @PostMapping("/ui/produits/enregistrer")
    public String enregistrerProduit(@ModelAttribute ProduitRequest request, 
                                    @RequestParam(required = false) Long id,
                                    RedirectAttributes redirectAttributes) {
        try {
            if (id == null) {
                produitService.create(request);
                redirectAttributes.addFlashAttribute("success", "Produit ajouté au catalogue !");
            } else {
                produitService.update(id, request);
                redirectAttributes.addFlashAttribute("success", "Produit mis à jour !");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur : " + e.getMessage());
        }
        return "redirect:/ui/produits";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/produits/supprimer/{id}")
    public String supprimerProduit(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            produitService.delete(id);
            redirectAttributes.addFlashAttribute("success", "Produit supprimé !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de la suppression : " + e.getMessage());
        }
        return "redirect:/ui/produits";
    }

    @GetMapping("/ui/commandes")
    public String listCommandes(Model model) {
        model.addAttribute("commandes", commandeService.findAll());
        return "commandes";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/commandes/nouveau")
    public String nouvelleCommande(Model model) {
        model.addAttribute("clients", clientService.findAll());
        model.addAttribute("produits", produitService.findAll());
        model.addAttribute("commande", new CommandeRequest());
        return "commandes-form";
    }

    @PreAuthorize("isAuthenticated()")
    @PostMapping("/ui/commandes/enregistrer")
    public String enregistrerCommande(@ModelAttribute CommandeRequest request, 
                                     Principal principal,
                                     RedirectAttributes redirectAttributes) {
        try {
            commandeService.create(request, principal.getName());
            redirectAttributes.addFlashAttribute("success", "Commande enregistrée avec succès !");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de la commande : " + e.getMessage());
        }
        return "redirect:/ui/commandes";
    }

    @GetMapping("/ui/commandes/{id}")
    public String detailCommande(@PathVariable Long id, Model model) {
        model.addAttribute("commande", commandeService.findById(id));
        return "commandes-detail";
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/ui/utilisateurs")
    public String listUtilisateurs(Model model) {
        model.addAttribute("utilisateurs", userRepository.findAll());
        return "utilisateurs";
    }
}
