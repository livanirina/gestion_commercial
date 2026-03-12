<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord Utilisateur - ERP</title>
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

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            padding: 1.5rem;
            border-radius: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            border-color: var(--primary);
        }

        .stat-card .icon {
            width: 50px;
            height: 50px;
            border-radius: 0.75rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 1rem;
        }

        .stat-card.primary .icon { background: rgba(59, 130, 246, 0.2); color: var(--primary); }
        .stat-card.success .icon { background: rgba(16, 185, 129, 0.2); color: var(--accent); }
        .stat-card.warning .icon { background: rgba(245, 158, 11, 0.2); color: var(--warning); }
        .stat-card.info .icon { background: rgba(139, 92, 246, 0.2); color: #8b5cf6; }

        .stat-card .value {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.25rem;
        }

        .stat-card .label {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .content-section {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 2rem;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        .section-title {
            font-size: 1.25rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }

        .quick-action {
            background: rgba(59, 130, 246, 0.1);
            border: 1px solid rgba(59, 130, 246, 0.2);
            border-radius: 0.75rem;
            padding: 1.5rem;
            text-align: center;
            text-decoration: none;
            color: var(--text);
            transition: all 0.3s ease;
        }

        .quick-action:hover {
            background: rgba(59, 130, 246, 0.2);
            transform: translateY(-2px);
            color: var(--text);
        }

        .quick-action i {
            font-size: 2rem;
            color: var(--primary);
            margin-bottom: 0.5rem;
            display: block;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            text-align: left;
            color: var(--text-muted);
            font-weight: 400;
            padding: 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        td {
            padding: 1rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .badge {
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .badge-success { background: rgba(16, 185, 129, 0.1); color: #10b981; }
        .badge-warning { background: rgba(245, 158, 11, 0.1); color: #f59e0b; }
        .badge-info { background: rgba(59, 130, 246, 0.1); color: #3b82f6; }

        .welcome-banner {
            background: linear-gradient(135deg, rgba(59, 130, 246, 0.1) 0%, rgba(139, 92, 246, 0.1) 100%);
            border: 1px solid rgba(59, 130, 246, 0.2);
            border-radius: 1rem;
            padding: 2rem;
            margin-bottom: 2rem;
            text-align: center;
        }

        .welcome-banner h1 {
            font-size: 2rem;
            margin-bottom: 0.5rem;
            color: var(--primary);
        }

        .user-info {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 0.75rem 1rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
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
            <div class="user-info">
                <div class="user-avatar">${username.charAt(0)}</div>
                <div>
                    <div style="font-weight: 600;">${username}</div>
                    <div style="font-size: 0.8rem; color: var(--text-muted);">Utilisateur</div>
                </div>
            </div>
            <ul class="sidebar-menu">
                <li>
                    <a href="/api/user/dashboard" class="active">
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
                    <a href="/api/user/profile">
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
            <div class="welcome-banner">
                <h1>Bienvenue, ${username} !</h1>
                <p style="color: var(--text-muted);">Votre espace personnel pour gérer vos commandes et consulter le catalogue</p>
            </div>

            <!-- Statistics Cards -->
            <div class="stats-grid">
                <div class="stat-card primary">
                    <div class="icon">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div class="value">${totalOrders}</div>
                    <div class="label">Mes commandes</div>
                </div>
                <div class="stat-card success">
                    <div class="icon">
                        <i class="fas fa-euro-sign"></i>
                    </div>
                    <div class="value">${personalCA}</div>
                    <div class="label">Mon CA total</div>
                </div>
                <div class="stat-card info">
                    <div class="icon">
                        <i class="fas fa-box"></i>
                    </div>
                    <div class="value">${availableProducts.size()}</div>
                    <div class="label">Produits disponibles</div>
                </div>
            </div>

            <!-- Actions Rapides -->
            <div class="content-section">
                <div class="section-header">
                    <h2 class="section-title">
                        <i class="fas fa-bolt"></i>
                        Actions Rapides
                    </h2>
                </div>
                <div class="quick-actions">
                    <a href="/api/user/orders/new" class="quick-action">
                        <i class="fas fa-plus-circle"></i>
                        <strong>Nouvelle commande</strong>
                        <small>Créer une nouvelle commande</small>
                    </a>
                    <a href="/api/user/products" class="quick-action">
                        <i class="fas fa-search"></i>
                        <strong>Parcourir le catalogue</strong>
                        <small>Découvrir nos produits</small>
                    </a>
                    <a href="/api/user/orders" class="quick-action">
                        <i class="fas fa-list"></i>
                        <strong>Historique</strong>
                        <small>Voir mes commandes</small>
                    </a>
                    <a href="/api/user/profile" class="quick-action">
                        <i class="fas fa-user-edit"></i>
                        <strong>Mon profil</strong>
                        <small>Gérer mes informations</small>
                    </a>
                </div>
            </div>

            <!-- Commandes Récentes -->
            <div class="content-section">
                <div class="section-header">
                    <h2 class="section-title">
                        <i class="fas fa-shopping-cart"></i>
                        Mes commandes récentes
                    </h2>
                    <a href="/api/user/orders" class="btn btn-outline" style="text-decoration: none;">
                        Voir tout
                    </a>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>N° Commande</th>
                            <th>Date</th>
                            <th>Montant</th>
                            <th>Statut</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${recentOrders}">
                            <tr>
                                <td>#${order.numero}</td>
                                <td>${order.dateCommande}</td>
                                <td>${order.montantTotal} €</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.statut == 'VALIDEE'}">
                                            <span class="badge badge-success">${order.statut}</span>
                                        </c:when>
                                        <c:when test="${order.statut == 'EN_COURS'}">
                                            <span class="badge badge-warning">${order.statut}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-info">${order.statut}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="/api/user/orders/${order.id}" class="btn btn-sm btn-outline" style="text-decoration: none;">
                                        <i class="fas fa-eye"></i> Détail
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty recentOrders}">
                            <tr>
                                <td colspan="5" style="text-align: center; color: var(--text-muted); padding: 2rem;">
                                    Vous n'avez pas encore de commande
                                    <div style="margin-top: 1rem;">
                                        <a href="/api/user/orders/new" class="btn btn-primary" style="text-decoration: none;">
                                            <i class="fas fa-plus me-2"></i>Créer ma première commande
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>

            <!-- Produits Recommandés -->
            <div class="content-section">
                <div class="section-header">
                    <h2 class="section-title">
                        <i class="fas fa-star"></i>
                        Produits disponibles
                    </h2>
                    <a href="/api/user/products" class="btn btn-outline" style="text-decoration: none;">
                        Voir tout
                    </a>
                </div>
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem;">
                    <c:forEach var="product" items="${availableProducts}" end="5">
                        <div style="background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem; padding: 1rem; text-align: center;">
                            <div style="font-weight: 600; margin-bottom: 0.5rem;">${product.designation}</div>
                            <div style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 0.5rem;">${product.reference}</div>
                            <div style="color: var(--accent); font-weight: 700;">${product.prixUnitaire} €</div>
                            <div style="color: var(--text-muted); font-size: 0.8rem; margin-top: 0.5rem;">
                                Stock: ${product.stockDisponible}
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
