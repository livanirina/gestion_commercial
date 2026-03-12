package com.erp.gestion.dto.response;

import lombok.*;

/** Réponse d'authentification JWT */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AuthResponse {
    private String token;
    private String username;
    private String role;
    @Builder.Default
    private String type = "Bearer";
}
