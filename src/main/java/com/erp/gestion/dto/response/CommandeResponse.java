package com.erp.gestion.dto.response;

import com.erp.gestion.model.enums.StatutCommande;
import lombok.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Data @Builder @NoArgsConstructor @AllArgsConstructor
public class CommandeResponse {
    private Long id;
    private String numero;
    private LocalDateTime dateCommande;
    private StatutCommande statut;
    private Long clientId;
    private String clientNomComplet;
    private List<LigneCommandeResponse> lignes;
    private BigDecimal montantTotal;
    private String commentaire;
    private Long factureId;
}
