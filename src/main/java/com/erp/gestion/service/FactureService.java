package com.erp.gestion.service;

import com.erp.gestion.dto.response.FactureResponse;
import com.erp.gestion.model.Commande;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import java.util.List;

public interface FactureService {
    FactureResponse genererFacture(Commande commande);
    FactureResponse findById(Long id);
    FactureResponse findByCommande(Long commandeId);
    List<FactureResponse> findAll();
    Page<FactureResponse> findAllPaged(Pageable pageable);
    FactureResponse marquerPayee(Long id);
    /**
     * Annule une facture suite à l'annulation de la commande associée.
     */
    FactureResponse annuler(Long id);
}

