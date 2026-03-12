package com.erp.gestion.service;

import com.erp.gestion.dto.request.ClientRequest;
import com.erp.gestion.dto.response.ClientResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import java.util.List;

public interface ClientService {
    ClientResponse create(ClientRequest request);
    ClientResponse findById(Long id);
    /** Renvoie tous les clients (sans pagination — usage interne). */
    List<ClientResponse> findAll();
    /** Renvoie une page de clients. */
    Page<ClientResponse> findAllPaged(Pageable pageable);
    List<ClientResponse> search(String query);
    ClientResponse update(Long id, ClientRequest request);
    void delete(Long id);
    
    // === Méthodes de statistiques optimisées ===
    long count();
}

