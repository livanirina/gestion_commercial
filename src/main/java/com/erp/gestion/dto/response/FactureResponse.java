package com.erp.gestion.dto.response;

import com.erp.gestion.model.enums.StatutFacture;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data @Builder @NoArgsConstructor @AllArgsConstructor
public class FactureResponse {
    private Long id;
    private String numero;
    private LocalDateTime dateEmission;
    private BigDecimal montantHT;
    private BigDecimal tauxTVA;
    private BigDecimal montantTVA;
    private BigDecimal montantTTC;
    private StatutFacture statut;
    private LocalDateTime datePaiement;
    private Long commandeId;
    private String commandeNumero;
    private String clientNomComplet;
}
