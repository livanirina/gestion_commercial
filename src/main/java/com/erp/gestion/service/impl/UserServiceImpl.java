package com.erp.gestion.service.impl;

import com.erp.gestion.dto.request.UpdateProfileRequest;
import com.erp.gestion.dto.response.CommandeResponse;
import com.erp.gestion.exception.BusinessException;
import com.erp.gestion.exception.ResourceNotFoundException;
import com.erp.gestion.model.Commande;
import com.erp.gestion.model.User;
import com.erp.gestion.repository.CommandeRepository;
import com.erp.gestion.repository.UserRepository;
import com.erp.gestion.service.UserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final CommandeRepository commandeRepository;
    private final PasswordEncoder passwordEncoder;

    @Override
    @Transactional(readOnly = true)
    public User findByUsername(String username) {
        return userRepository.findByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("Utilisateur introuvable: " + username));
    }

    @Override
    @Transactional
    public void updateProfile(String username, UpdateProfileRequest request) {
        User user = findByUsername(username);

        // Verify current password before allowing any change
        if (!passwordEncoder.matches(request.getCurrentPassword(), user.getPassword())) {
            throw new BusinessException("Mot de passe actuel incorrect");
        }

        // Update email if provided
        if (StringUtils.hasText(request.getEmail())) {
            if (!request.getEmail().equals(user.getEmail())
                    && userRepository.existsByEmail(request.getEmail())) {
                throw new BusinessException("Cet email est déjà utilisé par un autre compte");
            }
            user.setEmail(request.getEmail());
        }

        // Update password only if a new one is provided
        if (StringUtils.hasText(request.getNewPassword())) {
            user.setPassword(passwordEncoder.encode(request.getNewPassword()));
            log.info("Mot de passe mis à jour pour l'utilisateur '{}'", username);
        }

        userRepository.save(user);
        log.info("Profil mis à jour pour l'utilisateur '{}'", username);
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommandeResponse> findOrdersByUsername(String username) {
        User user = findByUsername(username);
        return commandeRepository.findByCreatedByUser(user)
                .stream()
                .map(this::convertToResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional(readOnly = true)
    public CommandeResponse findOrderByIdAndUsername(Long orderId, String username) {
        User user = findByUsername(username);
        Commande commande = commandeRepository.findByIdAndCreatedByUser(orderId, user)
                .orElseThrow(() -> new ResourceNotFoundException("Commande", orderId));
        return convertToResponse(commande);
    }

    @Override
    @Transactional(readOnly = true)
    public BigDecimal calculatePersonalRevenue(String username) {
        User user = findByUsername(username);
        BigDecimal result = commandeRepository.calculateTotalRevenueByCreatedByUserId(user.getId());
        return result != null ? result : BigDecimal.ZERO;
    }

    // ─── Helper ──────────────────────────────────────────────────────────────────

    private CommandeResponse convertToResponse(Commande commande) {
        return com.erp.gestion.dto.response.CommandeResponse.builder()
                .id(commande.getId())
                .numero(commande.getNumero())
                .dateCommande(commande.getDateCommande())
                .statut(commande.getStatut())
                .montantTotal(commande.getMontantTotal())
                .commentaire(commande.getCommentaire())
                .clientId(commande.getClient() != null ? commande.getClient().getId() : null)
                .clientNomComplet(commande.getClient() != null
                        ? commande.getClient().getPrenom() + " " + commande.getClient().getNom()
                        : "")
                .build();
    }
}
