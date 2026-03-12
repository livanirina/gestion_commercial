package com.erp.gestion.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.ArrayList;
import java.util.List;

/**
 * Entité Client.
 * Un client peut avoir plusieurs commandes (OneToMany).
 */
@Entity
@Table(name = "clients")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(callSuper = false, exclude = "commandes")
@ToString(exclude = "commandes")
public class Client extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Le nom est obligatoire")
    @Size(min = 2, max = 100)
    @Column(nullable = false)
    private String nom;

    @NotBlank(message = "Le prénom est obligatoire")
    @Size(min = 2, max = 100)
    @Column(nullable = false)
    private String prenom;

    @Email(message = "Format email invalide")
    @NotBlank(message = "L'email est obligatoire")
    @Column(nullable = false, unique = true)
    private String email;

    @Pattern(regexp = "^[0-9+\\-\\s]{8,20}$", message = "Numéro de téléphone invalide")
    @Column
    private String telephone;

    @Size(max = 255)
    @Column
    private String adresse;

    @Size(max = 50)
    @Column
    private String ville;

    @Size(max = 20)
    @Column
    private String codePostal;

    /**
     * Relation OneToMany : un client possède plusieurs commandes.
     * Suppression interdite si des commandes existent (vérifiée en service).
     */
    @OneToMany(mappedBy = "client",
               cascade = {CascadeType.PERSIST, CascadeType.MERGE},
               fetch = FetchType.LAZY)
    @Builder.Default
    private List<Commande> commandes = new ArrayList<>();

}
