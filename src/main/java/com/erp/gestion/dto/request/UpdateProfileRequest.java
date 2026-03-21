package com.erp.gestion.dto.request;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

/**
 * DTO pour la mise à jour du profil utilisateur.
 */
@Data
public class UpdateProfileRequest {

    @Email(message = "Format email invalide")
    private String email;

    @NotBlank(message = "Le mot de passe actuel est obligatoire")
    private String currentPassword;

    @Size(min = 8, message = "Le nouveau mot de passe doit contenir au moins 8 caractères")
    private String newPassword; // optionnel : null ou vide = pas de changement de mot de passe
}
