package com.erp.gestion.service.impl;

import com.erp.gestion.dto.request.LoginRequest;
import com.erp.gestion.dto.request.RegisterRequest;
import com.erp.gestion.dto.response.AuthResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.exception.ResourceNotFoundException;
import com.erp.gestion.model.User;
import com.erp.gestion.model.enums.Role;
import com.erp.gestion.repository.UserRepository;
import com.erp.gestion.security.JwtUtils;
import com.erp.gestion.service.AuthService;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.*;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
public class AuthServiceImpl implements AuthService {

    private final AuthenticationManager authenticationManager;
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtUtils jwtUtils;

    @Override
    @Transactional(readOnly = true)
    public AuthResponse login(LoginRequest request) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(request.getUsername(), request.getPassword())
        );

        User user = (User) authentication.getPrincipal();
        String token = jwtUtils.generateToken(user);

        log.info("User '{}' logged in successfully", user.getUsername());
        return AuthResponse.builder()
                .token(token)
                .username(user.getUsername())
                .role(user.getRole().name())
                .type("Bearer")
                .build();
    }

    @Override
    @Transactional
    public AuthResponse register(RegisterRequest request) {
        if (userRepository.existsByUsername(request.getUsername())) {
            throw new BusinessException("Nom d'utilisateur déjà utilisé : " + request.getUsername());
        }
        if (userRepository.existsByEmail(request.getEmail())) {
            throw new BusinessException("Email déjà utilisé : " + request.getEmail());
        }

        @NonNull User user = User.builder()
                .username(request.getUsername())
                .password(passwordEncoder.encode(request.getPassword()))
                .email(request.getEmail())
                .role(request.getRole())
                .enabled(true)
                .build();

        userRepository.save(user);
        String token = jwtUtils.generateToken(user);

        log.info("User '{}' registered with role {}", user.getUsername(), user.getRole());
        return AuthResponse.builder()
                .token(token)
                .username(user.getUsername())
                .role(user.getRole().name())
                .type("Bearer")
                .build();
    }

    @Override
    @Transactional
    public void promoteUser(Long userId, Role newRole) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Utilisateur", userId));
        
        Role oldRole = user.getRole();
        user.setRole(newRole);
        userRepository.save(user);
        
        log.info("User '{}' promoted from {} to {}", user.getUsername(), oldRole, newRole);
    }
}
