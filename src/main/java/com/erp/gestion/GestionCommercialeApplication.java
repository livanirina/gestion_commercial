package com.erp.gestion;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

/**
 * Point d'entrée de l'application Mini ERP - Gestion Commerciale.
 * Étend SpringBootServletInitializer pour le déploiement WAR sur Tomcat externe.
 */
@SpringBootApplication
public class GestionCommercialeApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(GestionCommercialeApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(GestionCommercialeApplication.class, args);
    }
}
