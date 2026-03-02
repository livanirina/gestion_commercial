package com.erp.gestion.dto.request;

import jakarta.validation.constraints.*;
import lombok.Data;
import java.math.BigDecimal;

@Data
public class ProduitRequest {

    @NotBlank(message = "La référence est obligatoire")
    @Size(max = 50)
    private String reference;

    @NotBlank(message = "La désignation est obligatoire")
    @Size(max = 200)
    private String designation;

    @Size(max = 500)
    private String description;

    @NotNull(message = "Le prix est obligatoire")
    @DecimalMin(value = "0.01", message = "Le prix doit être positif")
    @Digits(integer = 10, fraction = 2)
    private BigDecimal prixUnitaire;

    @NotNull(message = "Le stock est obligatoire")
    @Min(value = 0, message = "Stock ne peut pas être négatif")
    private Integer stockDisponible;

    @Min(0)
    private Integer stockMinimum = 0;

    @Size(max = 100)
    private String categorie;
}
