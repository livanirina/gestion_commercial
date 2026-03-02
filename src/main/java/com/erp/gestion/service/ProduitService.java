package com.erp.gestion.service;

import com.erp.gestion.dto.request.ProduitRequest;
import com.erp.gestion.dto.response.ProduitResponse;
import java.util.List;

public interface ProduitService {
    ProduitResponse create(ProduitRequest request);
    ProduitResponse findById(Long id);
    List<ProduitResponse> findAll();
    List<ProduitResponse> search(String query);
    List<ProduitResponse> findSousSeuilStock();
    ProduitResponse update(Long id, ProduitRequest request);
    void delete(Long id);
}
