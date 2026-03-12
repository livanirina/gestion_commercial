package com.erp.gestion.config;

import com.erp.gestion.model.User;
import com.erp.gestion.model.enums.Role;
import com.erp.gestion.repository.UserRepository;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

/**
 * Initialisation des données de base au démarrage.
 * Crée les comptes admin et user par défaut si absents.
 */
@Component
@RequiredArgsConstructor
@Slf4j
public class DataInitializer implements CommandLineRunner {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    @Value("${app.init.admin.password}")
    private String adminPassword;

    @Value("${app.init.user.password}")
    private String userPassword;

    @Override
    public void run(String... args) {
        createUserIfNotExists("admin", adminPassword, "admin@erp.com", Role.ROLE_ADMIN);
        createUserIfNotExists("user",  userPassword,  "user@erp.com",  Role.ROLE_USER);
    }

    private void createUserIfNotExists(String username, String password, String email, Role role) {
        if (!userRepository.existsByUsername(username)) {
            @NonNull User user = User.builder()
                    .username(username)
                    .password(passwordEncoder.encode(password))
                    .email(email)
                    .role(role)
                    .enabled(true)
                    .build();
            userRepository.save(user);
            log.info("Utilisateur '{}' créé avec le rôle {}", username, role);
        }
    }
}
