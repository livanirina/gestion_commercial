<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catalogue Produits - Utilisateur</title>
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
        }
        .card {
            background: var(--card-bg);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-top: 2rem;
        }
        .product-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }
        .product-card:hover {
            transform: translateY(-2px);
            border-color: var(--primary);
        }
        .product-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 1rem;
        }
        .product-ref {
            color: var(--text-muted);
            font-size: 0.9rem;
        }
        .product-name {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        .product-price {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.5rem;
        }
        .product-stock {
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }
        .stock-available { color: #10b981; }
        .stock-low { color: #f59e0b; }
        .stock-out { color: #ef4444; }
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
            width: 100%;
            justify-content: center;
        }
        .btn:hover {
            background: #2563eb;
        }
        .btn:disabled {
            background: var(--text-muted);
            cursor: not-allowed;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-box me-2"></i>
                Catalogue des Produits
            </h1>
            
            <div class="product-grid">
                <c:forEach var="product" items="${products}">
                    <div class="product-card">
                        <div class="product-header">
                            <div>
                                <div class="product-ref">${product.reference}</div>
                                <div class="product-name">${product.designation}</div>
                            </div>
                        </div>
                        <div class="product-price">${product.prixUnitaire} €</div>
                        <div class="product-stock">
                            <c:choose>
                                <c:when test="${product.stockDisponible == 0}">
                                    <span class="stock-out">Rupture de stock</span>
                                </c:when>
                                <c:when test="${product.stockDisponible < 5}">
                                    <span class="stock-low">Stock faible (${product.stockDisponible})</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="stock-available">Disponible (${product.stockDisponible})</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <a href="/api/user/products/${product.id}" class="btn">
                            <i class="fas fa-eye"></i>
                            Voir détails
                        </a>
                    </div>
                </c:forEach>
                
                <c:if test="${empty products}">
                    <div style="grid-column: 1 / -1; text-align: center; color: var(--text-muted); padding: 2rem;">
                        Aucun produit disponible
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>
