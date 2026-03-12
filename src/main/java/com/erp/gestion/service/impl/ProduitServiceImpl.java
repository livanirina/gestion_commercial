package com.erp.gestion.service.impl;

import com.erp.gestion.dto.request.ProduitRequest;
import com.erp.gestion.dto.response.ProduitResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.exception.ResourceNotFoundException;
import com.erp.gestion.model.Produit;
import com.erp.gestion.repository.ProduitRepository;
import com.erp.gestion.service.ProduitService;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class ProduitServiceImpl implements ProduitService {

    private final ProduitRepository produitRepository;

    @Override
    @Transactional
    public ProduitResponse create(@NonNull ProduitRequest request) {
        if (produitRepository.existsByReference(request.getReference())) {
            throw new BusinessException("Référence produit déjà existante : " + request.getReference());
        }
        @NonNull Produit produit = mapToEntity(request);
        produit = produitRepository.save(produit);
        log.info("Produit créé : {} ({})", produit.getReference(), produit.getId());
        return mapToResponse(produit);
    }

    @Override
    @Transactional(readOnly = true)
    public ProduitResponse findById(@NonNull Long id) {
        return mapToResponse(getProduitOrThrow(id));
    }

    @Override
    @Transactional(readOnly = true)
    public List<ProduitResponse> findAll() {
        return produitRepository.findAll()
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public Page<ProduitResponse> findAllPaged(@NonNull Pageable pageable) {
        return produitRepository.findAll(pageable)
                .map(this::mapToResponse);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ProduitResponse> search(String query) {
        return produitRepository.findByDesignationContainingIgnoreCase(query)
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public List<ProduitResponse> findSousSeuilStock() {
        return produitRepository.findProduitsSousSeuilMinimum()
                .stream().map(this::mapToResponse).collect(Collectors.toList());
    }

    @Override
    @Transactional
    public ProduitResponse update(@NonNull Long id, @NonNull ProduitRequest request) {
        Produit produit = getProduitOrThrow(id);

        produitRepository.findByReference(request.getReference())
                .ifPresent(existing -> {
                    if (!existing.getId().equals(id)) {
                        throw new BusinessException("Référence déjà utilisée : " + request.getReference());
                    }
                });

        produit.setReference(request.getReference());
        produit.setDesignation(request.getDesignation());
        produit.setDescription(request.getDescription());
        produit.setPrixUnitaire(request.getPrixUnitaire());
        produit.setStockDisponible(request.getStockDisponible());
        produit.setStockMinimum(request.getStockMinimum());
        produit.setCategorie(request.getCategorie());

        return mapToResponse(produitRepository.save(produit));
    }

    @Override
    @Transactional
    public void delete(@NonNull Long id) {
        getProduitOrThrow(id);
        produitRepository.deleteById(id);
        log.info("Produit supprimé : {}", id);
    }

    // === Méthodes de statistiques optimisées ===

    @Override
    @Transactional(readOnly = true)
    public long count() {
        return produitRepository.count();
    }

    @Override
    @Transactional(readOnly = true)
    public List<ProduitResponse> findLowStockProducts(int threshold) {
        return produitRepository.findByStockDisponibleLessThanEqual(threshold)
                .stream()
                .map(this::mapToResponse)
                .collect(Collectors.toList());
    }

    // ─── Helpers ─────────────────────────────────────────────────────────────────

    private Produit getProduitOrThrow(@NonNull Long id) {
        return produitRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Produit", id));
    }

    private Produit mapToEntity(@NonNull ProduitRequest r) {
        return Produit.builder()
                .reference(r.getReference())
                .designation(r.getDesignation())
                .description(r.getDescription())
                .prixUnitaire(r.getPrixUnitaire())
                .stockDisponible(r.getStockDisponible())
                .stockMinimum(r.getStockMinimum() != null ? r.getStockMinimum() : 0)
                .categorie(r.getCategorie())
                .build();
    }

    public ProduitResponse mapToResponse(@NonNull Produit p) {
        return ProduitResponse.builder()
                .id(p.getId())
                .reference(p.getReference())
                .designation(p.getDesignation())
                .description(p.getDescription())
                .prixUnitaire(p.getPrixUnitaire())
                .stockDisponible(p.getStockDisponible())
                .stockMinimum(p.getStockMinimum())
                .categorie(p.getCategorie())
                .stockAlerte(p.getStockDisponible() <= p.getStockMinimum())
                .build();
    }
}
