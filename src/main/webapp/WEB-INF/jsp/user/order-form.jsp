<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nouvelle Commande - Utilisateur</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
    <style>
        :root {
            --primary: #3b82f6;
            --primary-dark: #2563eb;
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
            background: var(--primary-dark);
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
        .lignes-container {
            margin-top: 2rem;
        }
        .ligne-item {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1rem;
            margin-bottom: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .ligne-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }
        .total-amount {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            text-align: right;
            margin-top: 1rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-shopping-cart me-2"></i>
                Nouvelle Commande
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

            <form:form method="post" action="/api/user/orders/save" modelAttribute="order">
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label" for="clientId">Client *</label>
                        <select name="clientId" class="form-control" id="clientId" required="true">
                            <option value="">Sélectionner un client...</option>
                            <c:forEach var="client" items="${clients}">
                                <option value="${client.id}">${client.prenom} ${client.nom}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="commentaire">Commentaire</label>
                        <input type="text" name="commentaire" class="form-control" id="commentaire"/>
                    </div>
                </div>

                <div class="lignes-container">
                    <h3 style="margin-bottom: 1rem;">
                        <i class="fas fa-list me-2"></i>
                        Articles de la commande
                    </h3>
                    
                    <div id="lignesContainer">
                        <div class="ligne-item">
                            <div class="ligne-header">
                                <h4>Article 1</h4>
                                <button type="button" class="btn btn-danger" onclick="removeLigne(this)" style="padding: 0.25rem 0.5rem; font-size: 0.8rem;">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">Produit *</label>
                                    <select name="produits[0].id" class="form-control produit-select" required="true" onchange="updatePrix(this)">
                                        <option value="">Sélectionner un produit...</option>
                                        <c:forEach var="produit" items="${products}">
                                            <c:if test="${produit.stockDisponible > 0}">
                                                <option value="${produit.id}" data-prix="${produit.prixUnitaire}" data-stock="${produit.stockDisponible}">
                                                    ${produit.reference} - ${produit.designation} (${produit.prixUnitaire}€)
                                                </option>
                                            </c:if>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Quantité *</label>
                                    <input type="number" name="produits[0].quantite" class="form-control quantite-input" min="1" value="1" required="true" onchange="updateTotal()">
                                </div>
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label">Prix unitaire</label>
                                    <input type="number" name="produits[0].prixUnitaire" class="form-control prix-input" readonly="true">
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Total</label>
                                    <input type="number" name="produits[0].total" class="form-control total-input" readonly="true">
                                </div>
                            </div>
                        </div>
                    </div>

                    <button type="button" class="btn btn-secondary" onclick="addLigne()" style="margin-top: 1rem;">
                        <i class="fas fa-plus me-2"></i>
                        Ajouter un article
                    </button>
                </div>

                <div class="total-amount">
                    Total: <span id="grandTotal">0.00</span> €
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn">
                        <i class="fas fa-save me-2"></i>
                        Créer la commande
                    </button>
                    <a href="/api/user/orders" class="btn btn-secondary">
                        <i class="fas fa-times me-2"></i>
                        Annuler
                    </a>
                </div>
            </form:form>
        </div>
    </div>

    <script>
        let ligneIndex = 1;

        function addLigne() {
            const container = document.getElementById('lignesContainer');
            const nouvelleLigne = document.createElement('div');
            nouvelleLigne.className = 'ligne-item';
            nouvelleLigne.innerHTML = `
                <div class="ligne-header">
                    <h4>Article ${ligneIndex + 1}</h4>
                    <button type="button" class="btn btn-danger" onclick="removeLigne(this)" style="padding: 0.25rem 0.5rem; font-size: 0.8rem;">
                        <i class="fas fa-trash"></i>
                    </button>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label">Produit *</label>
                        <select name="produits[${ligneIndex}].id" class="form-control produit-select" required="true" onchange="updatePrix(this)">
                            <option value="">Sélectionner un produit...</option>
                            <c:forEach var="produit" items="${products}">
                                <c:if test="${produit.stockDisponible > 0}">
                                    <option value="${produit.id}" data-prix="${produit.prixUnitaire}" data-stock="${produit.stockDisponible}">
                                        ${produit.reference} - ${produit.designation} (${produit.prixUnitaire}€)
                                    </option>
                                </c:if>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Quantité *</label>
                        <input type="number" name="produits[${ligneIndex}].quantite" class="form-control quantite-input" min="1" value="1" required="true" onchange="updateTotal()">
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label">Prix unitaire</label>
                        <input type="number" name="produits[${ligneIndex}].prixUnitaire" class="form-control prix-input" readonly="true">
                    </div>
                    <div class="form-group">
                        <label class="form-label">Total</label>
                        <input type="number" name="produits[${ligneIndex}].total" class="form-control total-input" readonly="true">
                    </div>
                </div>
            `;
            container.appendChild(nouvelleLigne);
            ligneIndex++;
        }

        function removeLigne(button) {
            const ligne = button.closest('.ligne-item');
            ligne.remove();
            updateTotal();
        }

        function updatePrix(select) {
            const option = select.options[select.selectedIndex];
            const prix = option.getAttribute('data-prix');
            const stock = option.getAttribute('data-stock');
            const ligne = select.closest('.ligne-item');
            const prixInput = ligne.querySelector('.prix-input');
            const quantiteInput = ligne.querySelector('.quantite-input');
            
            prixInput.value = prix || 0;
            
            if (stock && parseInt(stock) < parseInt(quantiteInput.value)) {
                quantiteInput.value = stock;
                alert('Stock disponible: ' + stock);
            }
            
            updateTotal();
        }

        function updateTotal() {
            let grandTotal = 0;
            const lignes = document.querySelectorAll('.ligne-item');
            
            lignes.forEach(ligne => {
                const prix = parseFloat(ligne.querySelector('.prix-input').value) || 0;
                const quantite = parseInt(ligne.querySelector('.quantite-input').value) || 0;
                const total = prix * quantite;
                ligne.querySelector('.total-input').value = total.toFixed(2);
                grandTotal += total;
            });
            
            document.getElementById('grandTotal').textContent = grandTotal.toFixed(2);
        }
    </script>
</body>
</html>
