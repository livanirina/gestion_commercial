<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Dashboard - Gestion Commerciale</title>
                <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary: #6366f1;
                        --primary-dark: #4f46e5;
                        --secondary: #64748b;
                        --bg: #0f172a;
                        --card-bg: rgba(30, 41, 59, 0.7);
                        --text: #f8fafc;
                        --text-muted: #94a3b8;
                        --accent: #10b981;
                    }

                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                        font-family: 'Outfit', sans-serif;
                    }

                    body {
                        background-color: var(--bg);
                        color: var(--text);
                        min-height: 100vh;
                        background-image:
                            radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.15) 0, transparent 50%),
                            radial-gradient(at 100% 100%, rgba(16, 185, 129, 0.1) 0, transparent 50%);
                    }

                    .container {
                        max-width: 1200px;
                        margin: 0 auto;
                        padding: 2rem;
                    }

                    header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 3rem;
                        padding-bottom: 1rem;
                        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                    }

                    .logo {
                        font-size: 1.5rem;
                        font-weight: 700;
                        background: linear-gradient(to right, #6366f1, #10b981);
                        -webkit-background-clip: text;
                        background-clip: text;
                        -webkit-text-fill-color: transparent;
                    }

                    .user-nav {
                        display: flex;
                        gap: 1.5rem;
                        align-items: center;
                    }

                    .btn {
                        padding: 0.6rem 1.2rem;
                        border-radius: 0.5rem;
                        text-decoration: none;
                        font-weight: 500;
                        transition: all 0.3s ease;
                        cursor: pointer;
                        border: none;
                    }

                    .btn-outline {
                        background: transparent;
                        border: 1px solid rgba(255, 255, 255, 0.2);
                        color: var(--text);
                    }

                    .btn-outline:hover {
                        border-color: var(--primary);
                        color: var(--primary);
                    }

                    .welcome-section {
                        margin-bottom: 3rem;
                    }

                    h1 {
                        font-size: 2.5rem;
                        margin-bottom: 0.5rem;
                    }

                    .stats-grid {
                        display: grid;
                        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                        gap: 1.5rem;
                        margin-bottom: 3rem;
                    }

                    .stat-card {
                        background: var(--card-bg);
                        backdrop-filter: blur(12px);
                        padding: 1.5rem;
                        border-radius: 1rem;
                        border: 1px solid rgba(255, 255, 255, 0.1);
                        transition: transform 0.3s ease, border-color 0.3s ease;
                    }

                    .stat-card:hover {
                        transform: translateY(-5px);
                        border-color: var(--primary);
                    }

                    .stat-card .label {
                        color: var(--text-muted);
                        font-size: 0.9rem;
                        margin-bottom: 0.5rem;
                    }

                    .stat-card .value {
                        font-size: 2rem;
                        font-weight: 700;
                    }

                    .recent-section {
                        background: var(--card-bg);
                        backdrop-filter: blur(12px);
                        border-radius: 1rem;
                        padding: 2rem;
                        border: 1px solid rgba(255, 255, 255, 0.1);
                    }

                    .section-title {
                        margin-bottom: 1.5rem;
                        font-size: 1.25rem;
                        display: flex;
                        align-items: center;
                        gap: 0.5rem;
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
                        padding: 0.3rem 0.6rem;
                        border-radius: 2rem;
                        font-size: 0.75rem;
                        font-weight: 600;
                    }

                    .badge-success {
                        background: rgba(16, 185, 129, 0.2);
                        color: #10b981;
                    }

                    .badge-warning {
                        background: rgba(245, 158, 11, 0.2);
                        color: #f59e0b;
                    }

                    @keyframes fadeIn {
                        from {
                            opacity: 0;
                            transform: translateY(20px);
                        }

                        to {
                            opacity: 1;
                            transform: translateY(0);
                        }
                    }

                    .animate {
                        animation: fadeIn 0.8s ease backwards;
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <header class="animate" style="animation-delay: 0.1s">
                        <div class="logo">ERP Gestion</div>
                        <nav class="user-nav">
                            <a href="/api/ui/clients" class="btn btn-outline">Clients</a>
                            <a href="/api/ui/produits" class="btn btn-outline">Produits</a>
                            <a href="/api/ui/commandes" class="btn btn-outline">Commandes</a>
                            <sec:authorize access="hasRole('ADMIN')">
                                <a href="/api/ui/utilisateurs" class="btn btn-outline">Utilisateurs</a>
                            </sec:authorize>
                            <a href="/api/ui/logout" class="btn btn-outline">Déconnexion</a>
                        </nav>
                    </header>

                    <section class="welcome-section animate" style="animation-delay: 0.2s">
                        <h1>Bienvenue, <span style="color: var(--primary)">${username != null ? username :
                                'Utilisateur'}</span></h1>
                        <c:choose>
                            <c:when test="${isAdmin}">
                                <p style="color: var(--text-muted)">Tableau de bord Administrateur - Gestion complète du
                                    système</p>
                            </c:when>
                            <c:otherwise>
                                <p style="color: var(--text-muted)">Tableau de bord Utilisateur - Consultation des
                                    données commerciales</p>
                            </c:otherwise>
                        </c:choose>
                    </section>

                    <div class="stats-grid">
                        <div class="stat-card animate" style="animation-delay: 0.3s">
                            <div class="label">Total Clients</div>
                            <div class="value">${totalClients != null ? totalClients : '0'}</div>
                        </div>
                        <div class="stat-card animate" style="animation-delay: 0.4s">
                            <div class="label">Produits en Stock</div>
                            <div class="value">${totalProduits != null ? totalProduits : '0'}</div>
                        </div>
                        <div class="stat-card animate" style="animation-delay: 0.5s">
                            <div class="label">Chiffre d'Affaires</div>
                            <div class="value" style="color: var(--accent)">${caTotal != null ? caTotal : '0,00'} Ar
                            </div>
                        </div>
                        <c:if test="${isAdmin}">
                            <div class="stat-card animate" style="animation-delay: 0.6s">
                                <div class="label">Rôle</div>
                                <div class="value" style="color: var(--primary); font-size: 1.2rem;">ADMIN</div>
                            </div>
                        </c:if>
                    </div>

                    <!-- Section Actions rapides pour les administrateurs -->
                    <c:if test="${isAdmin}">
                        <section class="recent-section animate" style="animation-delay: 0.7s; margin-bottom: 2rem;">
                            <h2 class="section-title">
                                <i class="fas fa-bolt"></i>
                                Actions Rapides
                            </h2>
                            <div
                                style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem;">
                                <a href="/api/ui/clients/nouveau" class="btn btn-primary"
                                    style="padding: 1rem; text-decoration: none; display: flex; align-items: center; justify-content: center; gap: 0.5rem;">
                                    <i class="fas fa-user-plus"></i>
                                    Nouveau Client
                                </a>
                                <a href="/api/ui/produits/nouveau" class="btn btn-primary"
                                    style="padding: 1rem; text-decoration: none; display: flex; align-items: center; justify-content: center; gap: 0.5rem;">
                                    <i class="fas fa-box"></i>
                                    Nouveau Produit
                                </a>
                                <a href="/api/ui/commandes/nouveau" class="btn btn-primary"
                                    style="padding: 1rem; text-decoration: none; display: flex; align-items: center; justify-content: center; gap: 0.5rem;">
                                    <i class="fas fa-shopping-cart"></i>
                                    Nouvelle Commande
                                </a>
                                <a href="/api/ui/register" class="btn btn-secondary"
                                    style="padding: 1rem; text-decoration: none; display: flex; align-items: center; justify-content: center; gap: 0.5rem;">
                                    <i class="fas fa-user-plus"></i>
                                    Nouvel Utilisateur
                                </a>
                            </div>
                        </section>
                    </c:if>

                    <section class="recent-section animate" style="animation-delay: 0.8s">
                        <h2 class="section-title">
                            <i class="fas fa-shopping-cart"></i>
                            Commandes Récentes
                        </h2>
                        <table>
                            <thead>
                                <tr>
                                    <th>N° Commande</th>
                                    <th>Client</th>
                                    <th>Montant</th>
                                    <th>Statut</th>
                                    <c:if test="${isAdmin}">
                                        <th>Actions</th>
                                    </c:if>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="cmd" items="${recentCommandes}">
                                    <tr>
                                        <td>#${cmd.numero}</td>
                                        <td>${cmd.clientNomComplet}</td>
                                        <td>${cmd.montantTotal} Ar</td>
                                        <td><span class="badge badge-success">${cmd.statut}</span></td>
                                        <c:if test="${isAdmin}">
                                            <td>
                                                <a href="/api/ui/commandes/${cmd.id}" class="btn btn-sm btn-outline"
                                                    style="padding: 0.25rem 0.5rem; text-decoration: none;">
                                                    <i class="fas fa-eye"></i> Voir
                                                </a>
                                            </td>
                                        </c:if>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty recentCommandes}">
                                    <tr>
                                        <td colspan="${isAdmin ? '5' : '4'}"
                                            style="text-align: center; color: var(--text-muted); padding: 2rem;">
                                            Aucune commande récente à afficher.
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </section>
                </div>
            </body>

            </html>