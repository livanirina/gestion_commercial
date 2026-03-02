package com.erp.gestion.dto.response;

import lombok.*;
import java.math.BigDecimal;

@Data @Builder @NoArgsConstructor @AllArgsConstructor
public class ProduitResponse {
    private Long id;
    private String reference;
    private String designation;
    private String description;
    private BigDecimal prixUnitaire;
    private Integer stockDisponible;
    private Integer stockMinimum;
    private String categorie;
    private boolean stockAlerte;
}
