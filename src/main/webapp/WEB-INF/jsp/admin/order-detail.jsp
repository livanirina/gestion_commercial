<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails Commande - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
    <style>
        :root {
            --primary: #dc2626;
            --bg: #0f172a;
            --card-bg: rgba(30, 41, 59, 0.8);
            --text: #f8fafc;
            --text-muted: #94a3b8;
        }
        body {
            background-color: var(--bg);
            color: var(--text);
            font-family: 'Outfit', sans-serif;
            min-height: 100vh;
        }
        .container {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }
        .card {
            background: var(--card-bg);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 2rem;
        }
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        .order-number {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.5rem;
        }
        .order-date {
            color: var(--text-muted);
        }
        .badge {
            padding: 0.5rem 1rem;
            border-radius: 9999px;
            font-size: 0.875rem;
            font-weight: 600;
            text-transform: uppercase;
        }
        .badge-success { background: rgba(16, 185, 129, 0.1); color: #10b981; }
        .badge-warning { background: rgba(245, 158, 11, 0.1); color: #f59e0b; }
        .badge-danger { background: rgba(239, 68, 68, 0.1); color: #ef4444; }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .info-item {
            background: rgba(255, 255, 255, 0.05);
            padding: 1rem;
            border-radius: 0.5rem;
        }
        .info-label {
            color: var(--text-muted);
            font-size: 0.875rem;
            margin-bottom: 0.25rem;
        }
        .info-value {
            font-weight: 600;
        }
        .total-amount {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            text-align: right;
            margin-top: 1rem;
        }
        .btn {
            background: var(--primary);
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }
        .btn:hover {
            background: #b91c1c;
        }
        .btn-secondary {
            background: var(--text-muted);
        }
        .btn-secondary:hover {
            background: #64748b;
        }
        .btn-success {
            background: #10b981;
        }
        .btn-success:hover {
            background: #059669;
        }
        .btn-danger {
            background: #ef4444;
        }
        .btn-danger:hover {
            background: #dc2626;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }
        th, td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        th {
            color: var(--text-muted);
            font-weight: 400;
        }
        .actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <div class="order-header">
                <div>
                    <div class="order-number">Commande #${order.numero}</div>
                    <div class="order-date">Date: <fmt:formatDate value="${order.dateCommande}" pattern="dd/MM/yyyy HH:mm"/></div>
                </div>
                <div>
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
                </div>
            </div>

            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Client</div>
                    <div class="info-value">${order.clientNomComplet}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">ID Client</div>
                    <div class="info-value">${order.clientId}</div>
                </div>
                <c:if test="${not empty order.commentaire}">
                    <div class="info-item">
                        <div class="info-label">Commentaire</div>
                        <div class="info-value">${order.commentaire}</div>
                    </div>
                </c:if>
            </div>

            <h3 style="margin-bottom: 1rem;">
                <i class="fas fa-list me-2"></i>
                Articles de la commande
            </h3>
            
            <table>
                <thead>
                    <tr>
                        <th>Référence</th>
                        <th>Désignation</th>
                        <th>Quantité</th>
                        <th>Prix unitaire</th>
                        <th>Total</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${not empty order.lignes}">
                        <c:forEach var="ligne" items="${order.lignes}">
                            <tr>
                                <td>${ligne.produit.reference}</td>
                                <td>${ligne.produit.designation}</td>
                                <td>${ligne.quantite}</td>
                                <td><fmt:formatNumber value="${ligne.prixUnitaire}" pattern="#,##0.00"/> €</td>
                                <td><fmt:formatNumber value="${ligne.prixUnitaire * ligne.quantite}" pattern="#,##0.00"/> €</td>
                            </tr>
                        </c:forEach>
                    </c:if>
                    <c:if test="${empty order.lignes}">
                        <tr>
                            <td colspan="5" style="text-align: center; color: var(--text-muted); padding: 2rem;">
                                Aucun article dans cette commande
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>

            <div class="total-amount">
                Total: <fmt:formatNumber value="${order.montantTotal}" pattern="#,##0.00"/> €
            </div>

            <div class="actions">
                <a href="/api/admin/orders" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i>
                    Retour aux commandes
                </a>
                <c:if test="${order.statut == 'EN_COURS'}">
                    <form action="/api/admin/orders/${order.id}/validate" method="post" style="display: inline;">
                        <button type="submit" class="btn btn-success">
                            <i class="fas fa-check"></i>
                            Valider
                        </button>
                    </form>
                    <form action="/api/admin/orders/${order.id}/cancel" method="post" style="display: inline;">
                        <button type="submit" class="btn btn-danger">
                            <i class="fas fa-times"></i>
                            Annuler
                        </button>
                    </form>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>
