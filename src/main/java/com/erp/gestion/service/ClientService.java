package com.erp.gestion.service;

import com.erp.gestion.dto.request.ClientRequest;
import com.erp.gestion.dto.response.ClientResponse;
import java.util.List;

public interface ClientService {
    ClientResponse create(ClientRequest request);
    ClientResponse findById(Long id);
    List<ClientResponse> findAll();
    List<ClientResponse> search(String query);
    ClientResponse update(Long id, ClientRequest request);
    void delete(Long id);
}
