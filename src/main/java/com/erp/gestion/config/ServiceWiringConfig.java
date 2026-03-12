package com.erp.gestion.config;

import com.erp.gestion.service.FactureService;
import com.erp.gestion.service.impl.CommandeServiceImpl;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.InitializingBean;
import org.springframework.context.annotation.Configuration;

/**
 * Résout la dépendance circulaire entre {@link CommandeServiceImpl} et {@link FactureService}
 * via injection setter post-construction, évitant ainsi l'utilisation de {@code @Lazy}.
 *
 * Cycle : CommandeService → FactureService → (rien vers CommandeService)
 * Solution : CommandeServiceImpl expose setFactureService(); Spring l'appelle ici après
 * que les deux beans sont entièrement initialisés.
 */
@Configuration
@RequiredArgsConstructor
public class ServiceWiringConfig implements InitializingBean {

    private final CommandeServiceImpl commandeService;
    private final FactureService factureService;

    @Override
    public void afterPropertiesSet() {
        commandeService.setFactureService(factureService);
    }
}
