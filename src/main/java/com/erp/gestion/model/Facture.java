package com.erp.gestion.model;

import com.erp.gestion.model.enums.StatutFacture;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * Entité Facture.
 * Générée automatiquement lors de la validation d'une commande.
 * Relation OneToOne avec Commande.
 */
@Entity
@Table(name = "factures")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(exclude = "commande")
@ToString(exclude = "commande")
public class Facture {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String numero;

    @Column(nullable = false)
    private LocalDateTime dateEmission;

    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal montantHT;

    @Column(nullable = false, precision = 5, scale = 2)
    @Builder.Default
    private BigDecimal tauxTVA = BigDecimal.valueOf(20.0);

    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal montantTVA;

    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal montantTTC;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    @Builder.Default
    private StatutFacture statut = StatutFacture.NON_PAYEE;

    @Column
    private LocalDateTime datePaiement;

    /**
     * Relation OneToOne : une facture est liée à une commande.
     */
    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "commande_id", nullable = false, unique = true)
    private Commande commande;

    // ─── Méthodes métier ────────────────────────────────────────────────────────

    /**
     * Marque la facture comme payée.
     */
    public void marquerPayee() {
        this.statut = StatutFacture.PAYEE;
        this.datePaiement = LocalDateTime.now();
    }

    /**
     * Calcule les montants TVA et TTC à partir du HT.
     */
    public void calculerMontants(BigDecimal montantHT) {
        this.montantHT = montantHT;
        this.montantTVA = montantHT.multiply(tauxTVA).divide(BigDecimal.valueOf(100));
        this.montantTTC = montantHT.add(this.montantTVA);
    }
}
