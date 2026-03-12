<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:if test="${isNew}">Nouveau</c:if><c:if test="${!isNew}">Modifier</c:if> Produit - Admin</title>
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
            max-width: 800px;
            margin: 0 auto;
        }
        .card {
            background: var(--card-bg);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--text);
        }
        .form-control {
            width: 100%;
            padding: 0.75rem 1rem;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
            color: var(--text);
            font-size: 1rem;
        }
        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            background: rgba(255, 255, 255, 0.08);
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
            font-size: 1rem;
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
        .form-actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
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
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-box me-2"></i>
                <c:if test="${isNew}">Nouveau Produit</c:if>
                <c:if test="${!isNew}">Modifier Produit</c:if>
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

            <form method="post" action="${isNew ? '/api/admin/products/save' : '/api/admin/products/save'}">
                <c:if test="${!isNew}">
                    <input type="hidden" name="id" value="${productId}"/>
                </c:if>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="reference">Référence *</label>
                        <input type="text" class="form-control" id="reference" name="reference" required 
                               value="${product.reference}" placeholder="REF001">
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="categorie">Catégorie</label>
                        <input type="text" class="form-control" id="categorie" name="categorie" 
                               value="${product.categorie}" placeholder="Électronique">
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="designation">Désignation *</label>
                    <input type="text" class="form-control" id="designation" name="designation" required 
                           value="${product.designation}" placeholder="Nom du produit">
                </div>

                <div class="form-group">
                    <label class="form-label" for="description">Description</label>
                    <textarea class="form-control" id="description" name="description" rows="3">${product.description}</textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="prixUnitaire">Prix Unitaire (€) *</label>
                        <input type="number" step="0.01" min="0" class="form-control" id="prixUnitaire" name="prixUnitaire" required 
                               value="${product.prixUnitaire}" placeholder="99.99">
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="stockDisponible">Stock Disponible *</label>
                        <input type="number" min="0" class="form-control" id="stockDisponible" name="stockDisponible" required 
                               value="${product.stockDisponible}" placeholder="100">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="stockMinimum">Stock Minimum</label>
                        <input type="number" min="0" class="form-control" id="stockMinimum" name="stockMinimum" 
                               value="${product.stockMinimum}" placeholder="10">
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="statut">Statut</label>
                        <select class="form-control" id="statut" name="statut">
                            <option value="ACTIF" ${product.statut == 'ACTIF' ? 'selected' : ''}>Actif</option>
                            <option value="INACTIF" ${product.statut == 'INACTIF' ? 'selected' : ''}>Inactif</option>
                        </select>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn">
                        <i class="fas fa-save me-2"></i>
                        <c:if test="${isNew}">Créer</c:if>
                        <c:if test="${!isNew}">Mettre à jour</c:if>
                    </button>
                    <a href="/api/admin/products" class="btn btn-secondary">
                        <i class="fas fa-times me-2"></i>
                        Annuler
                    </a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
