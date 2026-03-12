package com.erp.gestion.service;

import com.erp.gestion.dto.request.LoginRequest;
import com.erp.gestion.dto.request.RegisterRequest;
import com.erp.gestion.dto.response.AuthResponse;
import com.erp.gestion.model.enums.Role;

public interface AuthService {
    AuthResponse login(LoginRequest request);
    AuthResponse register(RegisterRequest request);
    void promoteUser(Long userId, Role newRole);
}
