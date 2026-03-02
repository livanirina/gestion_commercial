package com.erp.gestion.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.math.BigDecimal;

/**
 * Entité LigneCommande.
 * Représente une ligne de détail dans une commande (produit + quantité + prix).
 */
@Entity
@Table(name = "lignes_commande")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(exclude = "commande")
@ToString(exclude = "commande")
public class LigneCommande {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /**
     * Relation ManyToOne vers la commande parente.
     */
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "commande_id", nullable = false)
    private Commande commande;

    /**
     * Relation ManyToOne vers le produit référencé.
     */
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "produit_id", nullable = false)
    private Produit produit;

    @NotNull(message = "La quantité est obligatoire")
    @Min(value = 1, message = "La quantité doit être au moins 1")
    @Column(nullable = false)
    private Integer quantite;

    /**
     * Prix unitaire au moment de la commande (snapshot pour l'historique).
     */
    @NotNull
    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal prixUnitaire;

    /**
     * Calcule le sous-total de la ligne.
     */
    public BigDecimal getSousTotal() {
        return prixUnitaire.multiply(BigDecimal.valueOf(quantite));
    }
}
