package com.erp.gestion.repository;

import com.erp.gestion.model.Produit;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProduitRepository extends JpaRepository<Produit, Long> {

    Optional<Produit> findByReference(String reference);

    boolean existsByReference(String reference);

    List<Produit> findByDesignationContainingIgnoreCase(String designation);

    List<Produit> findByCategorie(String categorie);

    /**
     * Produits dont le stock est en-dessous du minimum.
     */
    @Query("SELECT p FROM Produit p WHERE p.stockDisponible <= p.stockMinimum")
    List<Produit> findProduitsSousSeuilMinimum();

    /**
     * Produits en rupture de stock.
     */
    List<Produit> findByStockDisponibleEquals(int stock);
}
