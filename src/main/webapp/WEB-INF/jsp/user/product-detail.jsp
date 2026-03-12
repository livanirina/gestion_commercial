<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails Produit - Utilisateur</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
    <style>
        :root {
            --primary: #3b82f6;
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
        .product-header {
            display: flex;
            gap: 2rem;
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        .product-image {
            width: 200px;
            height: 200px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            font-size: 3rem;
            flex-shrink: 0;
        }
        .product-info {
            flex: 1;
        }
        .product-ref {
            color: var(--text-muted);
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
        }
        .product-name {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 1rem;
        }
        .product-price {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 1rem;
        }
        .stock-info {
            display: inline-block;
            padding: 0.5rem 1rem;
            border-radius: 9999px;
            font-size: 0.875rem;
            font-weight: 600;
            margin-bottom: 1rem;
        }
        .stock-available { background: rgba(16, 185, 129, 0.1); color: #10b981; }
        .stock-low { background: rgba(245, 158, 11, 0.1); color: #f59e0b; }
        .stock-out { background: rgba(239, 68, 68, 0.1); color: #ef4444; }
        .product-description {
            color: var(--text-muted);
            line-height: 1.6;
            margin-bottom: 2rem;
        }
        .btn {
            background: var(--primary);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 1.1rem;
        }
        .btn:hover {
            background: #2563eb;
        }
        .btn:disabled {
            background: var(--text-muted);
            cursor: not-allowed;
        }
        .btn-secondary {
            background: var(--text-muted);
        }
        .btn-secondary:hover {
            background: #64748b;
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .info-item {
            background: rgba(255, 255, 255, 0.05);
            padding: 1rem;
            border-radius: 0.5rem;
            text-align: center;
        }
        .info-value {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.25rem;
        }
        .info-label {
            color: var(--text-muted);
            font-size: 0.875rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <div class="product-header">
                <div class="product-image">
                    <i class="fas fa-box"></i>
                </div>
                <div class="product-info">
                    <div class="product-ref">Référence: ${product.reference}</div>
                    <div class="product-name">${product.designation}</div>
                    <div class="product-price">${product.prixUnitaire} €</div>
                    
                    <c:choose>
                        <c:when test="${product.stockDisponible == 0}">
                            <div class="stock-info stock-out">Rupture de stock</div>
                        </c:when>
                        <c:when test="${product.stockDisponible < 5}">
                            <div class="stock-info stock-low">Stock faible (${product.stockDisponible} unités)</div>
                        </c:when>
                        <c:otherwise>
                            <div class="stock-info stock-available">Disponible (${product.stockDisponible} unités)</div>
                        </c:otherwise>
                    </c:choose>
                    
                    <c:if test="${not empty product.description}">
                        <div class="product-description">${product.description}</div>
                    </c:if>
                    
                    <div style="display: flex; gap: 1rem;">
                        <a href="/api/user/orders/new?productId=${product.id}" class="btn" ${product.stockDisponible == 0 ? 'disabled' : ''}>
                            <i class="fas fa-shopping-cart"></i>
                            <c:choose>
                                <c:when test="${product.stockDisponible == 0}">
                                    Indisponible
                                </c:when>
                                <c:otherwise>
                                    Ajouter à une commande
                                </c:otherwise>
                            </c:choose>
                        </a>
                        <a href="/api/user/products" class="btn btn-secondary">
                            <i class="fas fa-arrow-left"></i>
                            Retour au catalogue
                        </a>
                    </div>
                </div>
            </div>

            <div class="info-grid">
                <div class="info-item">
                    <div class="info-value">${product.stockDisponible}</div>
                    <div class="info-label">Stock disponible</div>
                </div>
                <div class="info-item">
                    <div class="info-value">${product.stockMinimum ?: 0}</div>
                    <div class="info-label">Stock minimum</div>
                </div>
                <c:if test="${not empty product.categorie}">
                    <div class="info-item">
                        <div class="info-value">${product.categorie}</div>
                        <div class="info-label">Catégorie</div>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>
