package com.erp.gestion.dto.request;

import jakarta.validation.constraints.*;
import lombok.Data;

@Data
public class LigneCommandeRequest {

    @NotNull(message = "Le produit est obligatoire")
    private Long produitId;

    @NotNull(message = "La quantité est obligatoire")
    @Min(value = 1, message = "Quantité minimum : 1")
    private Integer quantite;
}
