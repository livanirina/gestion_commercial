package com.erp.gestion.service;

import com.erp.gestion.dto.request.ProduitRequest;
import com.erp.gestion.dto.response.ProduitResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import java.util.List;

public interface ProduitService {
    ProduitResponse create(ProduitRequest request);
    ProduitResponse findById(Long id);
    /** Renvoie tous les produits (sans pagination — usage interne). */
    List<ProduitResponse> findAll();
    /** Renvoie une page de produits. */
    Page<ProduitResponse> findAllPaged(Pageable pageable);
    List<ProduitResponse> search(String query);
    List<ProduitResponse> findSousSeuilStock();
    ProduitResponse update(Long id, ProduitRequest request);
    void delete(Long id);
    
    // === Méthodes de statistiques optimisées ===
    long count();
    List<ProduitResponse> findLowStockProducts(int threshold);
}

