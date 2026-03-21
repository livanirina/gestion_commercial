<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>Gestion des Produits - ERP</title>
                <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary: #10b981;
                        --bg: #0f172a;
                        --card-bg: rgba(30, 41, 59, 0.7);
                        --text: #f8fafc;
                        --text-muted: #94a3b8;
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
                        padding: 2rem;
                        background-image: radial-gradient(at 100% 0%, rgba(16, 185, 129, 0.1) 0, transparent 50%);
                    }

                    .container {
                        max-width: 1000px;
                        margin: 0 auto;
                    }

                    header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 2rem;
                    }

                    h1 {
                        font-size: 2rem;
                    }

                    .btn {
                        padding: 0.6rem 1.2rem;
                        border-radius: 0.5rem;
                        text-decoration: none;
                        font-weight: 500;
                        transition: all 0.3s;
                        cursor: pointer;
                        border: none;
                        display: inline-block;
                    }

                    .btn-primary {
                        background: var(--primary);
                        color: white;
                    }

                    .btn-outline {
                        background: transparent;
                        border: 1px solid rgba(255, 255, 255, 0.2);
                        color: var(--text);
                    }

                    .btn-outline:hover {
                        background: rgba(255, 255, 255, 0.05);
                    }

                    .card {
                        background: var(--card-bg);
                        backdrop-filter: blur(12px);
                        border-radius: 1rem;
                        padding: 1.5rem;
                        border: 1px solid rgba(255, 255, 255, 0.1);
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 1rem;
                    }

                    th {
                        text-align: left;
                        color: var(--text-muted);
                        padding: 1rem;
                        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                    }

                    td {
                        padding: 1rem;
                        border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                    }

                    .stock-low {
                        color: #ef4444;
                        font-weight: 600;
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <header>
                        <div class="logo">ERP Gestion</div>
                        <nav style="display: flex; gap: 1rem; align-items: center;">
                            <a href="/api/" class="btn btn-outline">Dashboard</a>
                            <a href="/api/ui/clients" class="btn btn-outline">Clients</a>
                            <a href="/api/ui/produits" class="btn btn-outline"
                                style="border-color: var(--primary); color: var(--primary);">Produits</a>
                            <a href="/api/ui/commandes" class="btn btn-outline">Commandes</a>
                            <sec:authorize access="hasRole('ADMIN')">
                                <a href="/api/ui/utilisateurs" class="btn btn-outline">Utilisateurs</a>
                            </sec:authorize>
                            <a href="/api/ui/logout" class="btn btn-outline">Déconnexion</a>
                            <sec:authorize access="hasRole('ADMIN')">
                                <a href="/api/ui/produits/nouveau" class="btn btn-primary" style="margin-left: 1rem;">+
                                    Nouveau</a>
                            </sec:authorize>
                        </nav>
                    </header>

                    <c:if test="${not empty success}">
                        <div
                            style="background: rgba(16, 185, 129, 0.2); color: #10b981; padding: 1rem; border-radius: 0.5rem; margin-bottom: 1.5rem; border: 1px solid rgba(16, 185, 129, 0.2);">
                            ${success}
                        </div>
                    </c:if>

                    <div class="card">
                        <table>
                            <thead>
                                <tr>
                                    <th>Référence</th>
                                    <th>Désignation</th>
                                    <th>Prix Unitaire</th>
                                    <th>Stock Actuel</th>
                                    <sec:authorize access="hasRole('ADMIN')">
                                        <th>Actions</th>
                                    </sec:authorize>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="prod" items="${produits}">
                                    <tr>
                                        <td><code>${prod.reference}</code></td>
                                        <td>${prod.designation}</td>
                                        <td>${prod.prixUnitaire} Ar</td>
                                        <td class="${prod.stockAlerte ? 'stock-low' : ''}">${prod.stockDisponible}</td>
                                        <sec:authorize access="hasRole('ADMIN')">
                                            <td style="display: flex; gap: 0.5rem;">
                                                <a href="/api/ui/produits/modifier/${prod.id}" class="btn-sm"
                                                    style="color: var(--primary); text-decoration: none;">Modifier</a>
                                                <a href="/api/ui/produits/supprimer/${prod.id}" class="btn-sm"
                                                    style="color: #ef4444; text-decoration: none;"
                                                    onclick="return confirm('Supprimer ce produit ?')">Supprimer</a>
                                            </td>
                                        </sec:authorize>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty produits}">
                                    <tr>
                                        <td colspan="4"
                                            style="text-align:center; padding: 2rem; color: var(--text-muted);">Aucun
                                            produit en stock.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </body>

            </html>