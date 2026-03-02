package com.erp.gestion.repository;

import com.erp.gestion.model.Commande;
import com.erp.gestion.model.enums.StatutCommande;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface CommandeRepository extends JpaRepository<Commande, Long> {

    Optional<Commande> findByNumero(String numero);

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
}
