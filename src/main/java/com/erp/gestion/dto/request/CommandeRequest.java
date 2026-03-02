package com.erp.gestion.dto.request;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import lombok.Data;
import java.util.List;

@Data
public class CommandeRequest {

    @NotNull(message = "Le client est obligatoire")
    private Long clientId;

    @NotEmpty(message = "La commande doit contenir au moins une ligne")
    @Valid
    private List<LigneCommandeRequest> lignes;

    @Size(max = 500)
    private String commentaire;
}
