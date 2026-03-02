package com.erp.gestion.repository;

import com.erp.gestion.model.Client;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ClientRepository extends JpaRepository<Client, Long> {

    Optional<Client> findByEmail(String email);

    boolean existsByEmail(String email);

    List<Client> findByNomContainingIgnoreCaseOrPrenomContainingIgnoreCase(String nom, String prenom);

    List<Client> findByVille(String ville);

    /**
     * Vérifie si un client possède des commandes (avant suppression).
     */
    @Query("SELECT COUNT(c) > 0 FROM Commande c WHERE c.client.id = :clientId")
    boolean hasCommandes(Long clientId);
}
