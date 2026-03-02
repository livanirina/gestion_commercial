package com.erp.gestion.service;

import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import java.util.List;

public interface CommandeService {
    CommandeResponse create(CommandeRequest request);
    CommandeResponse findById(Long id);
    List<CommandeResponse> findAll();
    List<CommandeResponse> findByClient(Long clientId);
    CommandeResponse valider(Long id);
    CommandeResponse annuler(Long id);
    void delete(Long id);
}
