package com.erp.gestion.dto.request;

import jakarta.validation.constraints.*;
import lombok.Data;

@Data
public class ClientRequest {

    @NotBlank(message = "Le nom est obligatoire")
    @Size(min = 2, max = 100)
    private String nom;

    @NotBlank(message = "Le prénom est obligatoire")
    @Size(min = 2, max = 100)
    private String prenom;

    @Email(message = "Format email invalide")
    @NotBlank(message = "L'email est obligatoire")
    private String email;

    @Pattern(regexp = "^[0-9+\\-\\s]{8,20}$", message = "Téléphone invalide")
    private String telephone;

    @Size(max = 255)
    private String adresse;

    @Size(max = 50)
    private String ville;

    @Size(max = 20)
    private String codePostal;
}
