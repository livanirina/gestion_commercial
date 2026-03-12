package com.erp.gestion.model;

import com.erp.gestion.model.enums.StatutCommande;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Entité Commande.
 * Relations :
 *  - ManyToOne  → Client
 *  - OneToMany  → LigneCommande (composition)
 *  - OneToOne   → Facture (créée lors de la validation)
 */
@Entity
@Table(name = "commandes")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(callSuper = false, exclude = {"lignes", "facture"})
@ToString(exclude = {"lignes", "facture"})
public class Commande extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "seq_commande_gen")
    @SequenceGenerator(name = "seq_commande_gen", sequenceName = "seq_commande", allocationSize = 1)
    private Long id;

    @Column(nullable = false, unique = true)
    private String numero;

    @NotNull
    @Column(nullable = false)
    private LocalDateTime dateCommande;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    @Builder.Default
    private StatutCommande statut = StatutCommande.EN_COURS;

    /**
     * Relation ManyToOne : plusieurs commandes pour un client.
     */
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "client_id", nullable = false)
    private Client client;

    /**
     * Relation OneToMany : lignes de détail de la commande.
     * Cascade ALL + orphanRemoval pour la composition.
     */
    @OneToMany(mappedBy = "commande",
               cascade = CascadeType.ALL,
               orphanRemoval = true,
               fetch = FetchType.LAZY)
    @Builder.Default
    private List<LigneCommande> lignes = new ArrayList<>();

    /**
     * Relation OneToOne : une commande validée possède une facture.
     */
    @OneToOne(mappedBy = "commande",
              cascade = CascadeType.ALL,
              fetch = FetchType.LAZY)
    private Facture facture;

    @Column(length = 500)
    private String commentaire;

    /**
     * Utilisateur qui a créé la commande
     */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "created_by_user_id")
    private User createdByUser;

    // ─── Méthodes métier ────────────────────────────────────────────────────────

    /**
     * Calcule le montant total HT de la commande.
     */
    public BigDecimal getMontantTotal() {
        return lignes.stream()
                .map(LigneCommande::getSousTotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    /**
     * Ajoute une ligne à la commande.
     */
    public void addLigne(LigneCommande ligne) {
        lignes.add(ligne);
        ligne.setCommande(this);
    }

    /**
     * Supprime une ligne de la commande.
     */
    public void removeLigne(LigneCommande ligne) {
        lignes.remove(ligne);
        ligne.setCommande(null);
    }

    public boolean isEnCours()  { return statut == StatutCommande.EN_COURS; }
    public boolean isValidee()  { return statut == StatutCommande.VALIDEE;  }
    public boolean isAnnulee()  { return statut == StatutCommande.ANNULEE;  }
}
