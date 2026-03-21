package com.erp.gestion.service;

import com.erp.gestion.dto.request.UpdateProfileRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import com.erp.gestion.model.User;

import java.math.BigDecimal;
import java.util.List;

/**
 * Service métier pour la gestion du profil utilisateur et de ses commandes.
 */
public interface UserService {

    /**
     * Charge un utilisateur par son nom d'utilisateur.
     * @throws com.erp.gestion.exception.ResourceNotFoundException si introuvable
     */
    User findByUsername(String username);

    /**
     * Met à jour le profil (email, mot de passe) de l'utilisateur courant.
     * Vérifie le mot de passe actuel avant d'appliquer le changement.
     */
    void updateProfile(String username, UpdateProfileRequest request);

    /**
     * Retourne la liste des commandes appartenant à l'utilisateur.
     */
    List<CommandeResponse> findOrdersByUsername(String username);

    /**
     * Retourne la commande identifiée par {@code orderId} si et seulement si
     * elle appartient à l'utilisateur identifié par {@code username}.
     * @throws com.erp.gestion.exception.ResourceNotFoundException si introuvable ou accès refusé
     */
    CommandeResponse findOrderByIdAndUsername(Long orderId, String username);

    /**
     * Calcule le chiffre d'affaires personnel des commandes validées de l'utilisateur.
     */
    BigDecimal calculatePersonalRevenue(String username);
}
