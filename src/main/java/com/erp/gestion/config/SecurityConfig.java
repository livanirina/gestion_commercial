package com.erp.gestion.config;

import com.erp.gestion.security.JwtAuthenticationFilter;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.*;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.*;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.*;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

/**
 * Configuration Spring Security.
 *
 * Architecture :
 *  - Stateless (JWT, pas de session HTTP)
 *  - Rôles : ROLE_ADMIN, ROLE_USER
 *  - @PreAuthorize activé via @EnableMethodSecurity
 */
@Configuration
@EnableWebSecurity
@EnableMethodSecurity(prePostEnabled = true)
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtAuthFilter;
    private final UserDetailsService userDetailsService;

    // ─── Chaîne de filtres ────────────────────────────────────────────────────────

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        return http
                .csrf(AbstractHttpConfigurer::disable)
                .sessionManagement(session ->
                    session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
                .authorizeHttpRequests(auth -> auth
                    // ─── Endpoints publics ─────────────────────────────────────
                    .requestMatchers("/auth/**").permitAll()
                    .requestMatchers("/h2-console/**").permitAll()
                    // ─── Lecture accessible aux USER et ADMIN ─────────────────
                    .requestMatchers(HttpMethod.GET, "/clients/**").hasAnyRole("USER", "ADMIN")
                    .requestMatchers(HttpMethod.GET, "/produits/**").hasAnyRole("USER", "ADMIN")
                    .requestMatchers(HttpMethod.GET, "/commandes/**").hasAnyRole("USER", "ADMIN")
                    .requestMatchers(HttpMethod.GET, "/factures/**").hasAnyRole("USER", "ADMIN")
                    // ─── Écriture accessible aux ADMIN uniquement ──────────────
                    .requestMatchers("/clients/**").hasRole("ADMIN")
                    .requestMatchers("/produits/**").hasRole("ADMIN")
                    // ─── Commandes et factures : USER peut créer/valider ───────
                    .requestMatchers("/commandes/**").hasAnyRole("USER", "ADMIN")
                    .requestMatchers("/factures/**").hasAnyRole("USER", "ADMIN")
                    // ─── Tout le reste : authentifié ───────────────────────────
                    .anyRequest().authenticated()
                )
                .authenticationProvider(authenticationProvider())
                .addFilterBefore(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class)
                // Nécessaire pour H2 console (frames)
                .headers(headers -> headers.frameOptions(frameOptions -> frameOptions.disable()))
                .build();
    }

    // ─── Beans d'authentification ─────────────────────────────────────────────────

    @Bean
    public DaoAuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider provider = new DaoAuthenticationProvider();
        provider.setUserDetailsService(userDetailsService);
        provider.setPasswordEncoder(passwordEncoder());
        return provider;
    }

    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration config)
            throws Exception {
        return config.getAuthenticationManager();
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);
    }
}
