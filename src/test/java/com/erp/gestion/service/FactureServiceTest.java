package com.erp.gestion.service;

import com.erp.gestion.dto.response.FactureResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.model.Client;
import com.erp.gestion.model.Commande;
import com.erp.gestion.model.Facture;
import com.erp.gestion.model.enums.StatutFacture;
import com.erp.gestion.repository.FactureRepository;
import com.erp.gestion.service.impl.FactureServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class FactureServiceTest {

    @Mock
    private FactureRepository factureRepository;

    @InjectMocks
    private FactureServiceImpl factureService;

    private Commande commande;
    private Client client;

    @BeforeEach
    void setUp() {
        client = Client.builder().id(1L).nom("Doe").prenom("John").build();
        commande = mock(Commande.class);
        lenient().when(commande.getId()).thenReturn(1L);
        lenient().when(commande.getNumero()).thenReturn("CMD-001");
        lenient().when(commande.getClient()).thenReturn(client);
        lenient().when(commande.getMontantTotal()).thenReturn(new BigDecimal("1000"));
    }

    @Test
    void testGenererFacture_RoundingCheck() {
        // HT = 1000, TVA 20% = 200, TTC = 1200
        when(factureRepository.existsByCommandeId(1L)).thenReturn(false);
        when(factureRepository.save(any(Facture.class))).thenAnswer(invocation -> {
            Facture f = invocation.getArgument(0);
            if (f.getId() == null) f.setId(50L);
            return f;
        });

        FactureResponse response = factureService.genererFacture(commande);

        assertNotNull(response);
        assertEquals(new BigDecimal("1000"), response.getMontantHT());
        assertEquals(new BigDecimal("200.00"), response.getMontantTVA());
        assertEquals(new BigDecimal("1200.00"), response.getMontantTTC());
        assertEquals(StatutFacture.NON_PAYEE, response.getStatut());
    }

    @Test
    void testAnnulerFacture_Success() {
        Facture facture = Facture.builder()
                .id(1L)
                .numero("FAC-001")
                .statut(StatutFacture.NON_PAYEE)
                .commande(commande)
                .build();

        when(factureRepository.findById(1L)).thenReturn(Optional.of(facture));
        when(factureRepository.save(any(Facture.class))).thenReturn(facture);

        FactureResponse response = factureService.annuler(1L);

        assertEquals(StatutFacture.ANNULEE, response.getStatut());
        verify(factureRepository).save(facture);
    }

    @Test
    void testAnnulerFacture_AlreadyPaid() {
        Facture facture = Facture.builder()
                .id(1L)
                .statut(StatutFacture.PAYEE)
                .build();

        when(factureRepository.findById(1L)).thenReturn(Optional.of(facture));

        BusinessException exception = assertThrows(BusinessException.class, () -> factureService.annuler(1L));
        assertTrue(exception.getMessage().contains("déjà payée"));
    }
}
