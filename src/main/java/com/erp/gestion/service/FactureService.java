package com.erp.gestion.service;

import com.erp.gestion.dto.response.FactureResponse;
import com.erp.gestion.model.Commande;
import java.util.List;

public interface FactureService {
    FactureResponse genererFacture(Commande commande);
    FactureResponse findById(Long id);
    FactureResponse findByCommande(Long commandeId);
    List<FactureResponse> findAll();
    FactureResponse marquerPayee(Long id);
}
