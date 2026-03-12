package com.erp.gestion.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;

/**
 * Configure l'audit JPA pour remplir automatiquement 
 * dateCreation et dateModification dans BaseEntity.
 */
@Configuration
@EnableJpaAuditing
public class AuditConfig {
}
