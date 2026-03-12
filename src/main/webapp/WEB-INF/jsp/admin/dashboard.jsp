<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord Administrateur - ERP</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
    <style>
        :root {
            --primary: #dc2626;
            --primary-dark: #b91c1c;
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
                radial-gradient(at 0% 0%, rgba(220, 38, 38, 0.15) 0, transparent 50%),
                radial-gradient(at 100% 100%, rgba(16, 185, 129, 0.1) 0, transparent 50%);
        }

        .admin-container {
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
            background: rgba(220, 38, 38, 0.1);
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

        .stat-card.primary .icon { background: rgba(220, 38, 38, 0.2); color: var(--primary); }
        .stat-card.success .icon { background: rgba(16, 185, 129, 0.2); color: var(--accent); }
        .stat-card.warning .icon { background: rgba(245, 158, 11, 0.2); color: var(--warning); }
        .stat-card.info .icon { background: rgba(59, 130, 246, 0.2); color: #3b82f6; }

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
            justify-content: between;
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

        .alert-stock {
            background: rgba(245, 158, 11, 0.1);
            border: 1px solid rgba(245, 158, 11, 0.2);
            color: var(--warning);
            padding: 0.75rem 1rem;
            border-radius: 0.5rem;
            margin-bottom: 1rem;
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
        .badge-danger { background: rgba(239, 68, 68, 0.1); color: #ef4444; }
    </style>
</head>
<body>
    <div class="admin-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <div class="sidebar-logo">
                    <i class="fas fa-shield-alt"></i>
                    Admin Panel
                </div>
            </div>
            <ul class="sidebar-menu">
                <li>
                    <a href="/api/admin/dashboard" class="active">
                        <i class="fas fa-tachometer-alt"></i>
                        Tableau de bord
                    </a>
                </li>
                <li>
                    <a href="/api/admin/users">
                        <i class="fas fa-users"></i>
                        Utilisateurs
                    </a>
                </li>
                <li>
                    <a href="/api/admin/clients">
                        <i class="fas fa-user-tie"></i>
                        Clients
                    </a>
                </li>
                <li>
                    <a href="/api/admin/products">
                        <i class="fas fa-box"></i>
                        Produits
                    </a>
                </li>
                <li>
                    <a href="/api/admin/orders">
                        <i class="fas fa-shopping-cart"></i>
                        Commandes
                    </a>
                </li>
                <li>
                    <a href="/api/admin/statistics">
                        <i class="fas fa-chart-line"></i>
                        Statistiques
                    </a>
                </li>
                <li>
                    <a href="/api/admin/settings">
                        <i class="fas fa-cog"></i>
                        Paramètres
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
                <h1 style="margin-bottom: 0.5rem;">Tableau de bord Administrateur</h1>
                <p style="color: var(--text-muted);">Vue d'ensemble complète du système ERP</p>
            </div>

            <!-- Statistics Cards -->
            <div class="stats-grid">
                <div class="stat-card primary">
                    <div class="icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="value">${totalUsers}</div>
                    <div class="label">Utilisateurs</div>
                </div>
                <div class="stat-card success">
                    <div class="icon">
                        <i class="fas fa-user-tie"></i>
                    </div>
                    <div class="value">${totalClients}</div>
                    <div class="label">Clients</div>
                </div>
                <div class="stat-card warning">
                    <div class="icon">
                        <i class="fas fa-box"></i>
                    </div>
                    <div class="value">${totalProduits}</div>
                    <div class="label">Produits</div>
                </div>
                <div class="stat-card info">
                    <div class="icon">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div class="value">${totalCommandes}</div>
                    <div class="label">Commandes</div>
                </div>
            </div>

            <!-- Chiffre d'affaires -->
            <div class="content-section">
                <div class="section-header">
                    <h2 class="section-title">
                        <i class="fas fa-euro-sign"></i>
                        Chiffre d'Affaires
                    </h2>
                </div>
                <div style="display: flex; align-items: baseline; gap: 0.5rem;">
                    <span style="font-size: 2.5rem; font-weight: 700; color: var(--accent);">${caTotal}</span>
                    <span style="color: var(--text-muted);">€</span>
                </div>
            </div>

            <!-- Alertes Stock -->
            <c:if test="${not empty lowStockProducts}">
                <div class="content-section">
                    <div class="section-header">
                        <h2 class="section-title">
                            <i class="fas fa-exclamation-triangle" style="color: var(--warning);"></i>
                            Alertes Stock
                        </h2>
                    </div>
                    <div class="alert-stock">
                        <i class="fas fa-info-circle me-2"></i>
                        ${lowStockProducts.size()} produit(s) en stock faible
                    </div>
                    <table>
                        <thead>
                            <tr>
                                <th>Référence</th>
                                <th>Désignation</th>
                                <th>Stock actuel</th>
                                <th>Statut</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="product" items="${lowStockProducts}">
                                <tr>
                                    <td>${product.reference}</td>
                                    <td>${product.designation}</td>
                                    <td>${product.stockDisponible}</td>
                                    <td><span class="badge badge-warning">Stock faible</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>

            <!-- Commandes Récentes -->
            <div class="content-section">
                <div class="section-header">
                    <h2 class="section-title">
                        <i class="fas fa-shopping-cart"></i>
                        Commandes Récentes
                    </h2>
                    <a href="/api/admin/orders" class="btn btn-outline" style="text-decoration: none;">
                        Voir tout
                    </a>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th>N° Commande</th>
                            <th>Client</th>
                            <th>Montant</th>
                            <th>Statut</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${recentCommandes}">
                            <tr>
                                <td>#${order.numero}</td>
                                <td>${order.clientNomComplet}</td>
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
                                            <span class="badge badge-danger">${order.statut}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="/api/admin/orders/${order.id}" class="btn btn-sm btn-outline" style="text-decoration: none; margin-right: 0.5rem;">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <c:if test="${order.statut == 'EN_COURS'}">
                                        <form action="/api/admin/orders/${order.id}/validate" method="post" style="display: inline;">
                                            <button type="submit" class="btn btn-sm btn-primary">
                                                <i class="fas fa-check"></i>
                                            </button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty recentCommandes}">
                            <tr>
                                <td colspan="5" style="text-align: center; color: var(--text-muted); padding: 2rem;">
                                    Aucune commande récente
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</body>
</html>
