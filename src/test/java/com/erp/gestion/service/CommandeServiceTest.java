package com.erp.gestion.service;

import com.erp.gestion.dto.request.CommandeRequest;
import com.erp.gestion.dto.request.LigneCommandeRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.model.*;
import com.erp.gestion.model.enums.StatutCommande;
import com.erp.gestion.repository.*;
import com.erp.gestion.service.impl.CommandeServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class CommandeServiceTest {

    @Mock
    private CommandeRepository commandeRepository;
    @Mock
    private ClientRepository clientRepository;
    @Mock
    private ProduitRepository produitRepository;
    @Mock
    private FactureRepository factureRepository;
    @Mock
    private FactureService factureService;

    @InjectMocks
    private CommandeServiceImpl commandeService;

    private Client client;
    private Produit produit;

    @BeforeEach
    void setUp() {
        // Wire the circular dependency manually as in the config
        commandeService.setFactureService(factureService);

        client = Client.builder().id(1L).nom("Doe").prenom("John").build();
        produit = Produit.builder().id(1L).reference("REF1").designation("Produit 1").prixUnitaire(new BigDecimal("100")).stockDisponible(10).build();
    }

    @Test
    void testCreateCommande_Success() {
        CommandeRequest request = new CommandeRequest();
        request.setClientId(1L);
        LigneCommandeRequest ligneRequest = new LigneCommandeRequest();
        ligneRequest.setProduitId(1L);
        ligneRequest.setQuantite(2);
        request.setLignes(Collections.singletonList(ligneRequest));

        when(clientRepository.findById(1L)).thenReturn(Optional.of(client));
        when(produitRepository.findById(1L)).thenReturn(Optional.of(produit));
        
        // Mocking the sequence-based numbering
        when(commandeRepository.save(any(Commande.class))).thenAnswer(invocation -> {
            Commande c = invocation.getArgument(0);
            if (c.getId() == null) c.setId(100L); // Simulate first save
            return c;
        });

        CommandeResponse response = commandeService.create(request);

        assertNotNull(response);
        assertEquals("CMD-202603-0100", response.getNumero().substring(0, 15)); // Format depends on date
        verify(commandeRepository, times(2)).save(any(Commande.class));
    }

    @Test
    void testValiderCommande_StockInsuffisant() {
        Commande commande = Commande.builder()
                .id(1L)
                .numero("CMD-001")
                .statut(StatutCommande.EN_COURS)
                .client(client)
                .build();
        LigneCommande ligne = LigneCommande.builder().produit(produit).quantite(20).prixUnitaire(produit.getPrixUnitaire()).build();
        commande.addLigne(ligne);

        when(commandeRepository.findByIdWithLignes(1L)).thenReturn(Optional.of(commande));
        when(produitRepository.findAllByIdWithLock(anyList())).thenReturn(Collections.singletonList(produit));

        BusinessException exception = assertThrows(BusinessException.class, () -> commandeService.valider(1L));
        assertTrue(exception.getMessage().contains("Stock insuffisant"));
    }

    @Test
    void testAnnulerCommande_RestitutionStock() {
        Commande commande = Commande.builder()
                .id(1L)
                .numero("CMD-001")
                .statut(StatutCommande.VALIDEE)
                .client(client)
                .build();
        LigneCommande ligne = LigneCommande.builder().produit(produit).quantite(5).prixUnitaire(produit.getPrixUnitaire()).build();
        commande.addLigne(ligne);

        when(commandeRepository.findByIdWithLignes(1L)).thenReturn(Optional.of(commande));
        when(produitRepository.findAllByIdWithLock(anyList())).thenReturn(Collections.singletonList(produit));
        when(commandeRepository.save(any(Commande.class))).thenReturn(commande);
        when(factureRepository.findByCommandeId(1L)).thenReturn(Optional.empty());

        commandeService.annuler(1L);

        assertEquals(15, produit.getStockDisponible());
        assertEquals(StatutCommande.ANNULEE, commande.getStatut());
        verify(produitRepository).save(produit);
    }
}
