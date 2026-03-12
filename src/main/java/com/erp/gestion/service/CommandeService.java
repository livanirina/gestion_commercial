package com.erp.gestion.service;

import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import java.math.BigDecimal;
import java.util.List;

public interface CommandeService {
    CommandeResponse create(CommandeRequest request);
    CommandeResponse findById(Long id);
    /** Renvoie toutes les commandes (sans pagination — usage interne). */
    List<CommandeResponse> findAll();
    /** Renvoie une page de commandes. */
    Page<CommandeResponse> findAllPaged(Pageable pageable);
    List<CommandeResponse> findByClient(Long clientId);
    CommandeResponse valider(Long id);
    CommandeResponse annuler(Long id);
    void delete(Long id);
    
    // === Méthodes de statistiques optimisées ===
    long count();
    BigDecimal calculateTotalRevenue();
    List<CommandeResponse> findRecentOrders(int limit);
}

