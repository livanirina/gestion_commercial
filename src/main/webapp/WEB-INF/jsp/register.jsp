<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Inscription - ERP Gestion Commerciale</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
                <style>
                    body {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        min-height: 100vh;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                    }

                    .register-container {
                        background: white;
                        border-radius: 15px;
                        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
                        overflow: hidden;
                        max-width: 500px;
                        width: 100%;
                    }

                    .register-header {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        color: white;
                        padding: 2rem;
                        text-align: center;
                    }

                    .register-body {
                        padding: 2rem;
                    }

                    .form-control:focus {
                        border-color: #667eea;
                        box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
                    }

                    .btn-register {
                        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                        border: none;
                        padding: 12px 30px;
                        font-weight: 600;
                        transition: transform 0.2s;
                    }

                    .btn-register:hover {
                        transform: translateY(-2px);
                        background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
                    }

                    .role-selector {
                        display: flex;
                        gap: 1rem;
                        margin-top: 0.5rem;
                    }

                    .role-option {
                        flex: 1;
                        padding: 1rem;
                        border: 2px solid #e9ecef;
                        border-radius: 10px;
                        cursor: pointer;
                        transition: all 0.3s;
                        text-align: center;
                    }

                    .role-option:hover {
                        border-color: #667eea;
                        background-color: #f8f9ff;
                    }

                    .role-option.selected {
                        border-color: #667eea;
                        background-color: #667eea;
                        color: white;
                    }

                    .role-option i {
                        font-size: 2rem;
                        margin-bottom: 0.5rem;
                        display: block;
                    }

                    .login-link {
                        text-align: center;
                        margin-top: 1.5rem;
                        padding-top: 1.5rem;
                        border-top: 1px solid #e9ecef;
                    }
                </style>
            </head>

            <body>
                <div class="register-container">
                    <div class="register-header">
                        <h3><i class="fas fa-user-plus me-2"></i>Créer un compte</h3>
                        <p class="mb-0">Rejoignez le système de gestion commerciale</p>
                    </div>

                    <div class="register-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="fas fa-exclamation-triangle me-2"></i>${error}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <c:if test="${not empty success}">
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <i class="fas fa-check-circle me-2"></i>${success}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <form action="<c:url value='/ui/register'/>" method="post" modelAttribute="registerRequest">
                            <div class="mb-3">
                                <label for="username" class="form-label">
                                    <i class="fas fa-user me-1"></i>Nom d'utilisateur
                                </label>
                                <input type="text" class="form-control" id="username" name="username"
                                    placeholder="Choisissez un nom d'utilisateur" required minlength="3" maxlength="50">
                                <div class="form-text">Entre 3 et 50 caractères</div>
                            </div>

                            <div class="mb-3">
                                <label for="email" class="form-label">
                                    <i class="fas fa-envelope me-1"></i>Adresse email
                                </label>
                                <input type="email" class="form-control" id="email" name="email"
                                    placeholder="votre@email.com" required>
                            </div>

                            <div class="mb-3">
                                <label for="password" class="form-label">
                                    <i class="fas fa-lock me-1"></i>Mot de passe
                                </label>
                                <input type="password" class="form-control" id="password" name="password"
                                    placeholder="Choisissez un mot de passe sécurisé" required minlength="6"
                                    maxlength="100">
                                <div class="form-text">Minimum 6 caractères</div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label">
                                    <i class="fas fa-user-tag me-1"></i>Rôle
                                </label>
                                <div class="role-selector">
                                    <div class="role-option" onclick="selectRole('ROLE_USER')">
                                        <i class="fas fa-user"></i>
                                        <strong>Utilisateur</strong>
                                        <small class="d-block">Accès consultation</small>
                                    </div>
                                    <div class="role-option" onclick="selectRole('ROLE_ADMIN')">
                                        <i class="fas fa-user-shield"></i>
                                        <strong>Administrateur</strong>
                                        <small class="d-block">Accès complet</small>
                                    </div>
                                </div>
                                <input type="hidden" id="role" name="role" value="ROLE_USER" required>
                            </div>

                            <div class="d-grid">
                                <button type="submit" class="btn btn-primary btn-register">
                                    <i class="fas fa-user-plus me-2"></i>S'inscrire
                                </button>
                            </div>
                        </form>

                        <div class="login-link">
                            <p class="mb-0">Déjà un compte ?
                                <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
                                <a href="<c:url value='/ui/login'/>" class="text-decoration-none">
                                    <strong>Connectez-vous ici</strong>
                                </a>
                            </p>
                        </div>
                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
                <script>
                    function selectRole(role) {
                        // Remove selected class from all options
                        document.querySelectorAll('.role-option').forEach(option => {
                            option.classList.remove('selected');
                        });

                        // Add selected class to clicked option
                        event.currentTarget.classList.add('selected');

                        // Set hidden input value
                        document.getElementById('role').value = role;
                    }

                    // Set default selection
                    document.addEventListener('DOMContentLoaded', function () {
                        document.querySelector('.role-option').classList.add('selected');
                    });
                </script>
            </body>

            </html>