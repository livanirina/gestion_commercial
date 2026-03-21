package com.erp.gestion.repository;

import com.erp.gestion.model.Commande;
import com.erp.gestion.model.User;
import com.erp.gestion.model.enums.StatutCommande;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface CommandeRepository extends JpaRepository<Commande, Long> {

    Optional<Commande> findByNumero(String numero);

    /**
     * Liste paginée de commandes avec client et lignes préchargés pour éviter le N+1.
     */
    @Override
    @EntityGraph(attributePaths = {"client", "lignes", "lignes.produit"})
    Page<Commande> findAll(Pageable pageable);

    List<Commande> findByClientId(Long clientId);

    List<Commande> findByStatut(StatutCommande statut);

    List<Commande> findByClientIdAndStatut(Long clientId, StatutCommande statut);

    List<Commande> findByDateCommandeBetween(LocalDateTime debut, LocalDateTime fin);

    /**
     * Commandes avec leurs lignes chargées (évite N+1).
     */
    @Query("SELECT DISTINCT c FROM Commande c " +
           "LEFT JOIN FETCH c.lignes l " +
           "LEFT JOIN FETCH l.produit " +
           "WHERE c.id = :id")
    Optional<Commande> findByIdWithLignes(Long id);

    /**
     * Nombre de commandes par client.
     */
    long countByClientId(Long clientId);

    // === Méthodes pour la gestion par utilisateur ===

    /**
     * Trouver toutes les commandes créées par un utilisateur spécifique.
     */
    List<Commande> findByCreatedByUser(User user);

    /**
     * Trouver une commande spécifique créée par un utilisateur spécifique.
     */
    Optional<Commande> findByIdAndCreatedByUser(Long id, User user);

    /**
     * Compter les commandes d'un utilisateur
     */
    @Query("SELECT COUNT(c) FROM Commande c WHERE c.createdByUser.id = :userId")
    long countByCreatedByUserId(@Param("userId") Long userId);

    /**
     * Calculer le chiffre d'affaires total d'un utilisateur
     */
    @Query("SELECT COALESCE(SUM(l.prixUnitaire * l.quantite), 0) FROM Commande c JOIN c.lignes l WHERE c.createdByUser.id = :userId AND c.statut = 'VALIDEE'")
    BigDecimal calculateTotalRevenueByCreatedByUserId(@Param("userId") Long userId);

    /**
     * Calculer le chiffre d'affaires total (toutes commandes validées)
     */
    @Query("SELECT COALESCE(SUM(l.prixUnitaire * l.quantite), 0) FROM Commande c JOIN c.lignes l WHERE c.statut = 'VALIDEE'")
    BigDecimal calculateTotalRevenue();
}
