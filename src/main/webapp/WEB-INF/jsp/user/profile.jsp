<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mon Profil - ERP</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
    <style>
        :root {
            --primary: #3b82f6;
            --primary-dark: #2563eb;
            --secondary: #64748b;
            --bg: #0f172a;
            --card-bg: rgba(30, 41, 59, 0.8);
            --text: #f8fafc;
            --text-muted: #94a3b8;
            --accent: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
        }

        body {
            background-color: var(--bg);
            color: var(--text);
            font-family: 'Outfit', sans-serif;
            min-height: 100vh;
            background-image: 
                radial-gradient(at 0% 0%, rgba(59, 130, 246, 0.15) 0, transparent 50%),
                radial-gradient(at 100% 100%, rgba(16, 185, 129, 0.1) 0, transparent 50%);
        }

        .user-container {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 250px;
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            border-right: 1px solid rgba(255, 255, 255, 0.1);
            padding: 2rem 0;
        }

        .sidebar-header {
            padding: 0 1.5rem 2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 2rem;
        }

        .sidebar-logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .sidebar-menu {
            list-style: none;
            padding: 0;
        }

        .sidebar-menu li {
            margin-bottom: 0.5rem;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.75rem 1.5rem;
            color: var(--text);
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .sidebar-menu a:hover,
        .sidebar-menu a.active {
            background: rgba(59, 130, 246, 0.1);
            color: var(--primary);
            border-left: 3px solid var(--primary);
        }

        .main-content {
            flex: 1;
            padding: 2rem;
            overflow-y: auto;
        }

        .content-section {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .profile-header {
            display: flex;
            align-items: center;
            gap: 2rem;
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2.5rem;
            font-weight: 700;
            flex-shrink: 0;
        }

        .profile-info h2 {
            font-size: 1.75rem;
            margin-bottom: 0.5rem;
            color: var(--text);
        }

        .profile-info .role {
            display: inline-block;
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
            background: rgba(59, 130, 246, 0.1);
            color: var(--primary);
            border: 1px solid rgba(59, 130, 246, 0.2);
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-weight: 500;
            margin-bottom: 0.5rem;
            color: var(--text);
        }

        .form-group input {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
            padding: 0.75rem 1rem;
            color: var(--text);
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--primary);
            background: rgba(255, 255, 255, 0.08);
        }

        .form-group input:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .form-actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-top: 2rem;
        }

        .stat-item {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1rem;
            text-align: center;
        }

        .stat-item .value {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.25rem;
        }

        .stat-item .label {
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        .alert {
            padding: 1rem;
            border-radius: 0.5rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .alert-success {
            background: rgba(16, 185, 129, 0.1);
            border: 1px solid rgba(16, 185, 129, 0.2);
            color: #10b981;
        }

        .alert-danger {
            background: rgba(239, 68, 68, 0.1);
            border: 1px solid rgba(239, 68, 68, 0.2);
            color: #ef4444;
        }

        .password-section {
            background: rgba(255, 255, 255, 0.03);
            border-radius: 0.5rem;
            padding: 1.5rem;
            margin-top: 2rem;
        }

        .password-section h3 {
            font-size: 1.1rem;
            margin-bottom: 1rem;
            color: var(--text);
        }
    </style>
</head>
<body>
    <div class="user-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <div class="sidebar-logo">
                    <i class="fas fa-user"></i>
                    Espace Client
                </div>
            </div>
            <ul class="sidebar-menu">
                <li>
                    <a href="/api/user/dashboard">
                        <i class="fas fa-tachometer-alt"></i>
                        Tableau de bord
                    </a>
                </li>
                <li>
                    <a href="/api/user/orders">
                        <i class="fas fa-shopping-cart"></i>
                        Mes commandes
                    </a>
                </li>
                <li>
                    <a href="/api/user/products">
                        <i class="fas fa-box"></i>
                        Catalogue produits
                    </a>
                </li>
                <li>
                    <a href="/api/user/clients">
                        <i class="fas fa-user-tie"></i>
                        Annuaire clients
                    </a>
                </li>
                <li>
                    <a href="/api/user/profile" class="active">
                        <i class="fas fa-user-cog"></i>
                        Mon profil
                    </a>
                </li>
                <li style="margin-top: 2rem; border-top: 1px solid rgba(255, 255, 255, 0.1); padding-top: 2rem;">
                    <a href="/api/ui/logout">
                        <i class="fas fa-sign-out-alt"></i>
                        Déconnexion
                    </a>
                </li>
            </ul>
        </aside>

        <!-- Main Content -->
        <main class="main-content">
            <div class="content-section">
                <h1 class="section-title">
                    <i class="fas fa-user-cog"></i>
                    Mon Profil
                </h1>

                <c:if test="${not empty success}">
                    <div class="alert alert-success">
                        <i class="fas fa-check-circle"></i>
                        ${success}
                    </div>
                </c:if>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger">
                        <i class="fas fa-exclamation-triangle"></i>
                        ${error}
                    </div>
                </c:if>

                <div class="profile-header">
                    <div class="profile-avatar">${username.charAt(0)}</div>
                    <div class="profile-info">
                        <h2>${username}</h2>
                        <span class="role">
                            <c:forEach var="auth" items="${authorities}">
                                ${auth.authority.replace('ROLE_', '')}
                            </c:forEach>
                        </span>
                    </div>
                </div>

                <form action="/api/user/profile/update" method="post">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="username">Nom d'utilisateur</label>
                            <input type="text" id="username" name="username" value="${username}" disabled>
                            <small style="color: var(--text-muted);">Le nom d'utilisateur ne peut pas être modifié</small>
                        </div>
                        <div class="form-group">
                            <label for="email">Adresse email</label>
                            <input type="email" id="email" name="email" value="${user.email}" placeholder="votre@email.com">
                        </div>
                    </div>

                    <div class="password-section">
                        <h3>
                            <i class="fas fa-lock me-2"></i>
                            Changer le mot de passe
                        </h3>
                        <div class="form-grid">
                            <div class="form-group">
                                <label for="currentPassword">Mot de passe actuel</label>
                                <input type="password" id="currentPassword" name="currentPassword" placeholder="••••••••">
                            </div>
                            <div class="form-group">
                                <label for="newPassword">Nouveau mot de passe</label>
                                <input type="password" id="newPassword" name="newPassword" placeholder="••••••••">
                                <small style="color: var(--text-muted);">Laissez vide pour ne pas modifier</small>
                            </div>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save me-2"></i>
                            Enregistrer les modifications
                        </button>
                        <button type="button" class="btn btn-outline" onclick="window.location.href='/api/user/dashboard'">
                            <i class="fas fa-times me-2"></i>
                            Annuler
                        </button>
                    </div>
                </form>
            </div>

            <!-- Statistiques personnelles -->
            <div class="content-section">
                <h2 class="section-title">
                    <i class="fas fa-chart-bar"></i>
                    Mes Statistiques
                </h2>
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="value">0</div>
                        <div class="label">Commandes créées</div>
                    </div>
                    <div class="stat-item">
                        <div class="value">0 €</div>
                        <div class="label">Chiffre d'affaires</div>
                    </div>
                    <div class="stat-item">
                        <div class="value">0</div>
                        <div class="label">Produits commandés</div>
                    </div>
                    <div class="stat-item">
                        <div class="value">Aujourd'hui</div>
                        <div class="label">Dernière activité</div>
                    </div>
                </div>
            </div>

            <!-- Informations système -->
            <div class="content-section">
                <h2 class="section-title">
                    <i class="fas fa-info-circle"></i>
                    Informations du compte
                </h2>
                <div style="display: grid; gap: 1rem;">
                    <div style="display: flex; justify-content: space-between; padding: 0.75rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                        <span style="color: var(--text-muted);">Type de compte</span>
                        <span style="font-weight: 600;">Utilisateur standard</span>
                    </div>
                    <div style="display: flex; justify-content: space-between; padding: 0.75rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                        <span style="color: var(--text-muted);">Date de création</span>
                        <span style="font-weight: 600;">Non disponible</span>
                    </div>
                    <div style="display: flex; justify-content: space-between; padding: 0.75rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                        <span style="color: var(--text-muted);">Dernière connexion</span>
                        <span style="font-weight: 600;">Aujourd'hui</span>
                    </div>
                    <div style="display: flex; justify-content: space-between; padding: 0.75rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                        <span style="color: var(--text-muted);">Statut du compte</span>
                        <span style="font-weight: 600; color: var(--accent);">Actif</span>
                    </div>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
