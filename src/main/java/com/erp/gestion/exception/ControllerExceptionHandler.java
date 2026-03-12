package com.erp.gestion.exception;

import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;

/**
 * Gestionnaire d'exceptions pour les contrôleurs JSP.
 * Fournit des réponses appropriées pour les erreurs dans les vues.
 */
@ControllerAdvice
@Slf4j
public class ControllerExceptionHandler {

    // ─── Ressource introuvable ────────────────────────────────────────────────────

    @ExceptionHandler(ResourceNotFoundException.class)
    public ModelAndView handleNotFound(ResourceNotFoundException ex, HttpServletRequest request) {
        log.warn("Resource not found: {}", ex.getMessage());
        
        ModelAndView mav = new ModelAndView();
        mav.addObject("error", "Ressource introuvable");
        mav.addObject("message", ex.getMessage());
        mav.addObject("timestamp", java.time.LocalDateTime.now());
        mav.setViewName("error/404");
        
        return mav;
    }

    // ─── Règle métier violée ──────────────────────────────────────────────────────

    @ExceptionHandler(BusinessException.class)
    public ModelAndView handleBusiness(BusinessException ex, HttpServletRequest request) {
        log.warn("Business rule violation: {}", ex.getMessage());
        
        ModelAndView mav = new ModelAndView();
        mav.addObject("error", "Opération non autorisée");
        mav.addObject("message", ex.getMessage());
        mav.addObject("timestamp", java.time.LocalDateTime.now());
        mav.setViewName("error/business");
        
        return mav;
    }

    // ─── Erreur de validation ───────────────────────────────────────────────────────

    @ExceptionHandler(org.springframework.validation.BindException.class)
    public ModelAndView handleValidation(org.springframework.validation.BindException ex, HttpServletRequest request) {
        log.warn("Validation error: {}", ex.getAllErrors());
        
        ModelAndView mav = new ModelAndView();
        mav.addObject("error", "Erreur de validation");
        mav.addObject("message", "Veuillez corriger les erreurs dans le formulaire");
        mav.addObject("validationErrors", ex.getBindingResult().getAllErrors());
        mav.addObject("timestamp", java.time.LocalDateTime.now());
        mav.setViewName("error/validation");
        
        return mav;
    }

    // ─── Erreur générique ─────────────────────────────────────────────────────────

    @ExceptionHandler(Exception.class)
    public ModelAndView handleGeneric(Exception ex, HttpServletRequest request) {
        log.error("Unexpected error: {}", ex.getMessage(), ex);
        
        ModelAndView mav = new ModelAndView();
        mav.addObject("error", "Erreur interne");
        mav.addObject("message", "Une erreur inattendue s'est produite. Veuillez réessayer plus tard.");
        mav.addObject("timestamp", java.time.LocalDateTime.now());
        mav.setViewName("error/500");
        
        return mav;
    }

    // ─── Méthode utilitaire pour ajouter des messages flash ───────────────────────────────

    /**
     * Ajoute un message d'erreur aux attributs de redirection.
     */
    public static void addErrorFlash(RedirectAttributes redirectAttributes, String message) {
        redirectAttributes.addFlashAttribute("error", message);
        redirectAttributes.addFlashAttribute("timestamp", java.time.LocalDateTime.now());
    }

    /**
     * Ajoute un message de succès aux attributs de redirection.
     */
    public static void addSuccessFlash(RedirectAttributes redirectAttributes, String message) {
        redirectAttributes.addFlashAttribute("success", message);
        redirectAttributes.addFlashAttribute("timestamp", java.time.LocalDateTime.now());
    }
}
