package com.erp.gestion.repository;

import com.erp.gestion.model.Facture;
import com.erp.gestion.model.enums.StatutFacture;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface FactureRepository extends JpaRepository<Facture, Long> {

    Optional<Facture> findByNumero(String numero);

    Optional<Facture> findByCommandeId(Long commandeId);

    List<Facture> findByStatut(StatutFacture statut);

    boolean existsByCommandeId(Long commandeId);
}
