<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>Détail Commande #${commande.numero} - ERP</title>
                <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary: #6366f1;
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
                    }

                    .container {
                        max-width: 900px;
                        margin: 0 auto;
                    }

                    .card {
                        background: var(--card-bg);
                        backdrop-filter: blur(12px);
                        border-radius: 1rem;
                        padding: 2rem;
                        border: 1px solid rgba(255, 255, 255, 0.1);
                        margin-bottom: 2rem;
                    }

                    .header-info {
                        display: grid;
                        grid-template-columns: 1fr 1fr;
                        gap: 2rem;
                        margin-bottom: 2rem;
                    }

                    .label {
                        color: var(--text-muted);
                        font-size: 0.85rem;
                        margin-bottom: 0.25rem;
                    }

                    .value {
                        font-size: 1.1rem;
                        font-weight: 600;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 1.5rem;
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

                    .total-row {
                        font-size: 1.25rem;
                        font-weight: 700;
                        color: #10b981;
                    }

                    .btn {
                        padding: 0.75rem 1.5rem;
                        border-radius: 0.5rem;
                        text-decoration: none;
                        font-weight: 600;
                        cursor: pointer;
                        border: none;
                        transition: 0.3s;
                        display: inline-block;
                    }

                    .btn-outline {
                        background: transparent;
                        border: 1px solid rgba(255, 255, 255, 0.2);
                        color: var(--text);
                    }

                    .badge {
                        padding: 0.4rem 0.8rem;
                        border-radius: 2rem;
                        font-size: 0.85rem;
                        font-weight: 700;
                        background: rgba(16, 185, 129, 0.2);
                        color: #10b981;
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <header>
                        <div class="logo">ERP Gestion</div>
                        <nav
                            style="display: flex; gap: 1rem; align-items: center; margin-top: 1rem; margin-bottom: 2rem; border-bottom: 1px solid rgba(255, 255, 255, 0.1); padding-bottom: 1rem;">
                            <a href="/api/" class="btn btn-outline"
                                style="flex: none; padding: 0.4rem 0.8rem;">Dashboard</a>
                            <a href="/api/ui/clients" class="btn btn-outline"
                                style="flex: none; padding: 0.4rem 0.8rem;">Clients</a>
                            <a href="/api/ui/produits" class="btn btn-outline"
                                style="flex: none; padding: 0.4rem 0.8rem;">Produits</a>
                            <a href="/api/ui/commandes" class="btn btn-outline"
                                style="flex: none; padding: 0.4rem 0.8rem; border-color: var(--primary); color: var(--primary);">Commandes</a>
                            <a href="/api/ui/logout" class="btn btn-outline"
                                style="flex: none; padding: 0.4rem 0.8rem;">Déconnexion</a>
                        </nav>
                        <div
                            style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                            <h1>Commande <span style="color: var(--primary)">#${commande.numero}</span></h1>
                            <a href="/api/ui/commandes" class="btn btn-outline">← Retour</a>
                        </div>
                    </header>

                    <div class="card">
                        <div class="header-info">
                            <div>
                                <div class="label">Client</div>
                                <div class="value">${commande.clientNomComplet}</div>
                            </div>
                            <div>
                                <div class="label">Statut</div>
                                <div><span class="badge">${commande.statut}</span></div>
                            </div>
                            <div>
                                <div class="label">Date de commande</div>
                                <div class="value">${commande.dateCommande}</div>
                            </div>
                            <c:if test="${not empty commande.commentaire}">
                                <div style="grid-column: span 2;">
                                    <div class="label">Commentaire</div>
                                    <div class="value" style="font-style: italic; font-weight: 400;">
                                        "${commande.commentaire}"</div>
                                </div>
                            </c:if>
                        </div>

                        <h3>Articles commandés</h3>
                        <table>
                            <thead>
                                <tr>
                                    <th>Référence</th>
                                    <th>Désignation</th>
                                    <th>Prix Unitaire</th>
                                    <th>Quantité</th>
                                    <th style="text-align: right;">Sous-total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="ligne" items="${commande.lignes}">
                                    <tr>
                                        <td><code>${ligne.produitReference}</code></td>
                                        <td>${ligne.produitDesignation}</td>
                                        <td>${ligne.prixUnitaire} Ar</td>
                                        <td>${ligne.quantite}</td>
                                        <td style="text-align: right; font-weight: 600;">${ligne.sousTotal} Ar</td>
                                    </tr>
                                </c:forEach>
                                <tr class="total-row">
                                    <td colspan="4" style="text-align: right; border: none; padding-top: 2rem;">Total
                                        TTC</td>
                                    <td style="text-align: right; border: none; padding-top: 2rem;">
                                        ${commande.montantTotal} Ar</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </body>

            </html>