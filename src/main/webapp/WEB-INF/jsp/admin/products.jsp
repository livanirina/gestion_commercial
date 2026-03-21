<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Produits - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="/api/static/css/styles.css" rel="stylesheet">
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
        }
        .card {
            background: var(--card-bg);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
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
        .stock-low {
            color: #f59e0b;
            font-weight: 600;
        }
        .stock-ok {
            color: #10b981;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-box me-2"></i>
                Gestion des Produits
            </h1>
            
            <a href="/api/admin/products/new" class="btn" style="margin-bottom: 1rem;">
                <i class="fas fa-plus"></i>
                Nouveau Produit
            </a>
            
            <table>
                <thead>
                    <tr>
                        <th>Référence</th>
                        <th>Désignation</th>
                        <th>Prix Unitaire</th>
                        <th>Stock</th>
                        <th>Statut</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>${product.reference}</td>
                            <td>${product.designation}</td>
                            <td>${product.prixUnitaire} €</td>
                            <td>
                                <c:choose>
                                    <c:when test="${product.stockDisponible < 5}">
                                        <span class="stock-low">${product.stockDisponible}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="stock-ok">${product.stockDisponible}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${product.stockDisponible == 0}">
                                        <span style="color: #ef4444;">Rupture</span>
                                    </c:when>
                                    <c:when test="${product.stockDisponible < 5}">
                                        <span style="color: #f59e0b;">Stock faible</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #10b981;">Disponible</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="/api/admin/products/edit/${product.id}" class="btn" style="padding: 0.25rem 0.5rem; font-size: 0.8rem;">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <form method="post" action="/api/admin/products/delete/${product.id}"
                                      style="display:inline;"
                                      onsubmit="return confirm('Supprimer ce produit ?');">
                                    <button type="submit" class="btn"
                                            style="padding: 0.25rem 0.5rem; font-size: 0.8rem; background:#991b1b;">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty products}">
                        <tr>
                            <td colspan="6" style="text-align: center; color: var(--text-muted); padding: 2rem;">
                                Aucun produit trouvé
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
