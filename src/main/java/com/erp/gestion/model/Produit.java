package com.erp.gestion.model;

import com.erp.gestion.exception.BusinessException;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.math.BigDecimal;

/**
 * Entité Produit avec gestion du stock.
 */
@Entity
@Table(name = "produits")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(callSuper = false)
public class Produit extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "La référence est obligatoire")
    @Size(max = 50)
    @Column(nullable = false, unique = true)
    private String reference;

    @NotBlank(message = "La désignation est obligatoire")
    @Size(max = 200)
    @Column(nullable = false)
    private String designation;

    @Size(max = 500)
    @Column
    private String description;

    @NotNull(message = "Le prix est obligatoire")
    @DecimalMin(value = "0.0", inclusive = false, message = "Le prix doit être positif")
    @Digits(integer = 10, fraction = 2)
    @Column(nullable = false, precision = 12, scale = 2)
    private BigDecimal prixUnitaire;

    @NotNull(message = "Le stock est obligatoire")
    @Min(value = 0, message = "Le stock ne peut pas être négatif")
    @Column(nullable = false)
    private Integer stockDisponible;

    @Min(value = 0)
    @Column(nullable = false)
    @Builder.Default
    private Integer stockMinimum = 0;

    @Size(max = 100)
    @Column
    private String categorie;

    /**
     * Vérifie si le stock est suffisant pour la quantité demandée.
     */
    public boolean isStockSuffisant(int quantite) {
        return stockDisponible >= quantite;
    }

    /**
     * Diminue le stock après validation d'une commande.
     */
    public void diminuerStock(int quantite) {
        if (!isStockSuffisant(quantite)) {
            throw new BusinessException(
                "STOCK_INSUFFISANT",
                "Stock insuffisant pour le produit : " + designation +
                ". Disponible : " + stockDisponible + ", Demandé : " + quantite
            );
        }
        this.stockDisponible -= quantite;
    }

    /**
     * Augmente le stock (annulation, livraison).
     */
    public void augmenterStock(int quantite) {
        this.stockDisponible += quantite;
    }
}
