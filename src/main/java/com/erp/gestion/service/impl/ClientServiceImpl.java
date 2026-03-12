package com.erp.gestion.service.impl;

import com.erp.gestion.dto.request.ClientRequest;
import com.erp.gestion.dto.response.ClientResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.exception.ResourceNotFoundException;
import com.erp.gestion.model.Client;
import com.erp.gestion.repository.ClientRepository;
import com.erp.gestion.repository.CommandeRepository;
import com.erp.gestion.service.ClientService;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class ClientServiceImpl implements ClientService {

    private final ClientRepository clientRepository;
    private final CommandeRepository commandeRepository;

    @Override
    @Transactional
    public ClientResponse create(@NonNull ClientRequest request) {
        if (clientRepository.existsByEmail(request.getEmail())) {
            throw new BusinessException("Email déjà utilisé par un autre client : " + request.getEmail());
        }

        @NonNull Client client = mapToEntity(request);
        client = clientRepository.save(client);
        log.info("Client créé avec l'id : {}", client.getId());
        return mapToResponse(client);
    }

    @Override
    @Transactional(readOnly = true)
    public ClientResponse findById(@NonNull Long id) {
        Client client = getClientOrThrow(id);
        return mapToResponse(client);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ClientResponse> findAll() {
        return clientRepository.findAll()
                .stream()
                .map(this::mapToResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public org.springframework.data.domain.Page<ClientResponse> findAllPaged(@NonNull org.springframework.data.domain.Pageable pageable) {
        return clientRepository.findAll(pageable)
                .map(this::mapToResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ClientResponse> search(String query) {
        return clientRepository.findByNomContainingIgnoreCaseOrPrenomContainingIgnoreCase(query, query)
                .stream()
                .map(this::mapToResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public ClientResponse update(@NonNull Long id, @NonNull ClientRequest request) {
        Client client = getClientOrThrow(id);

        clientRepository.findByEmail(request.getEmail())
                .ifPresent(existing -> {
                    if (!existing.getId().equals(id)) {
                        throw new BusinessException("Email déjà utilisé par un autre client : " + request.getEmail());
                    }
                });

        client.setNom(request.getNom());
        client.setPrenom(request.getPrenom());
        client.setEmail(request.getEmail());
        client.setTelephone(request.getTelephone());
        client.setAdresse(request.getAdresse());
        client.setVille(request.getVille());
        client.setCodePostal(request.getCodePostal());

        return mapToResponse(clientRepository.save(client));
    }

    @Override
    @Transactional
    public void delete(@NonNull Long id) {
        getClientOrThrow(id);

        // ── Règle : impossible de supprimer un client ayant des commandes ──────────
        if (clientRepository.hasCommandes(id)) {
            throw new BusinessException(
                "Impossible de supprimer le client " + id +
                " : il possède des commandes. Annulez les commandes d'abord.");
        }

        clientRepository.deleteById(id);
        log.info("Client supprimé : {}", id);
    }

    // === Méthodes de statistiques optimisées ===

    @Override
    @Transactional(readOnly = true)
    public long count() {
        return clientRepository.count();
    }

    // ─── Helpers ─────────────────────────────────────────────────────────────────

    private Client getClientOrThrow(@NonNull Long id) {
        return clientRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Client", id));
    }

    private Client mapToEntity(@NonNull ClientRequest req) {
        return Client.builder()
                .nom(req.getNom())
                .prenom(req.getPrenom())
                .email(req.getEmail())
                .telephone(req.getTelephone())
                .adresse(req.getAdresse())
                .ville(req.getVille())
                .codePostal(req.getCodePostal())
                .build();
    }

    private ClientResponse mapToResponse(Client c) {
        return ClientResponse.builder()
                .id(c.getId())
                .nom(c.getNom())
                .prenom(c.getPrenom())
                .email(c.getEmail())
                .telephone(c.getTelephone())
                .adresse(c.getAdresse())
                .ville(c.getVille())
                .codePostal(c.getCodePostal())
                .nombreCommandes(commandeRepository.countByClientId(c.getId()))
                .build();
    }
}
