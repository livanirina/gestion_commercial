package com.erp.gestion.dto.request;

import com.erp.gestion.model.enums.Role;
import jakarta.validation.constraints.*;
import lombok.Data;

/** DTO pour la création d'un utilisateur */
@Data
public class RegisterRequest {

    @NotBlank
    @Size(min = 3, max = 50)
    private String username;

    @NotBlank
    @Size(min = 6, max = 100)
    private String password;

    @Email
    @NotBlank
    private String email;

    private Role role = Role.ROLE_USER;
}
