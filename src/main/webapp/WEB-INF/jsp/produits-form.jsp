<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>${isNew ? 'Nouveau Produit' : 'Modifier Produit'} - ERP</title>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                rel="stylesheet">
            <style>
                :root {
                    --primary: #6366f1;
                    --primary-dark: #4f46e5;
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
                    background-image: radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.1) 0, transparent 50%);
                }

                .container {
                    max-width: 600px;
                    margin: 0 auto;
                }

                header {
                    margin-bottom: 2rem;
                }

                .card {
                    background: var(--card-bg);
                    backdrop-filter: blur(12px);
                    border-radius: 1rem;
                    padding: 2rem;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                }

                .form-group {
                    margin-bottom: 1.5rem;
                }

                label {
                    display: block;
                    margin-bottom: 0.5rem;
                    color: var(--text-muted);
                    font-size: 0.9rem;
                }

                input,
                select,
                textarea {
                    width: 100%;
                    padding: 0.75rem;
                    border-radius: 0.5rem;
                    background: rgba(0, 0, 0, 0.2);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    color: white;
                    transition: all 0.3s;
                }

                input:focus,
                select:focus,
                textarea:focus {
                    outline: none;
                    border-color: var(--primary);
                    background: rgba(0, 0, 0, 0.3);
                }

                .btn-group {
                    display: flex;
                    gap: 1rem;
                    margin-top: 2rem;
                }

                .btn {
                    padding: 0.75rem 1.5rem;
                    border-radius: 0.5rem;
                    text-decoration: none;
                    font-weight: 600;
                    transition: all 0.3s;
                    cursor: pointer;
                    border: none;
                    flex: 1;
                    text-align: center;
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
            </style>
        </head>

        <body>
            <div class="container">
                <header>
                    <div class="logo">ERP Gestion</div>
                    <nav style="display: flex; gap: 1rem; align-items: center; margin-top: 1rem;">
                        <a href="/api/" class="btn btn-outline"
                            style="flex: none; padding: 0.4rem 0.8rem;">Dashboard</a>
                        <a href="/api/ui/clients" class="btn btn-outline"
                            style="flex: none; padding: 0.4rem 0.8rem;">Clients</a>
                        <a href="/api/ui/produits" class="btn btn-outline"
                            style="flex: none; padding: 0.4rem 0.8rem;">Produits</a>
                        <a href="/api/ui/commandes" class="btn btn-outline"
                            style="flex: none; padding: 0.4rem 0.8rem;">Commandes</a>
                        <a href="/api/ui/logout" class="btn btn-outline"
                            style="flex: none; padding: 0.4rem 0.8rem;">Déconnexion</a>
                    </nav>
                    <h1 style="margin-top: 2rem;">${isNew ? 'Ajouter un produit' : 'Modifier le produit'}</h1>
                    <p style="color: var(--text-muted)">Gérez les stocks et les prix du catalogue.</p>
                </header>

                <div class="card">
                    <form action="/api/ui/produits/enregistrer" method="POST">
                        <c:if test="${not isNew}">
                            <input type="hidden" name="id" value="${produitId}">
                        </c:if>

                        <div class="form-group">
                            <label>Référence</label>
                            <input type="text" name="reference" value="${produit.reference}" required
                                placeholder="ex: PRD-001">
                        </div>

                        <div class="form-group">
                            <label>Désignation</label>
                            <input type="text" name="designation" value="${produit.designation}" required>
                        </div>

                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description" rows="3">${produit.description}</textarea>
                        </div>

                        <div style="display: flex; gap: 1rem;">
                            <div class="form-group" style="flex: 1;">
                                <label>Prix Unitaire (Ar)</label>
                                <input type="number" step="0.01" name="prixUnitaire" value="${produit.prixUnitaire}"
                                    required>
                            </div>
                            <div class="form-group" style="flex: 1;">
                                <label>Catégorie</label>
                                <input type="text" name="categorie" value="${produit.categorie}">
                            </div>
                        </div>

                        <div style="display: flex; gap: 1rem;">
                            <div class="form-group" style="flex: 1;">
                                <label>Stock Actuel</label>
                                <input type="number" name="stockDisponible" value="${produit.stockDisponible}" required>
                            </div>
                            <div class="form-group" style="flex: 1;">
                                <label>Stock Minimum (Alerte)</label>
                                <input type="number" name="stockMinimum"
                                    value="${produit.stockMinimum != null ? produit.stockMinimum : 0}">
                            </div>
                        </div>

                        <div class="btn-group">
                            <a href="/api/ui/produits" class="btn btn-outline">Annuler</a>
                            <button type="submit" class="btn btn-primary">${isNew ? 'Ajouter' : 'Enregistrer'}</button>
                        </div>
                    </form>
                </div>
            </div>
        </body>

        </html>