package com.erp.gestion.dto.response;

import lombok.*;
import java.math.BigDecimal;

@Data @Builder @NoArgsConstructor @AllArgsConstructor
public class LigneCommandeResponse {
    private Long id;
    private Long produitId;
    private String produitDesignation;
    private String produitReference;
    private Integer quantite;
    private BigDecimal prixUnitaire;
    private BigDecimal sousTotal;
}
