<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="fr">

        <head>
            <meta charset="UTF-8">
            <title>Nouvelle Commande - ERP</title>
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
                    max-width: 800px;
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

                .form-group {
                    margin-bottom: 1.5rem;
                }

                label {
                    display: block;
                    margin-bottom: 0.5rem;
                    color: var(--text-muted);
                    font-size: 0.9rem;
                }

                select,
                input,
                textarea {
                    width: 100%;
                    padding: 0.75rem;
                    border-radius: 0.5rem;
                    background: rgba(0, 0, 0, 0.2);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    color: white;
                    transition: all 0.3s;
                }

                select:focus,
                input:focus {
                    outline: none;
                    border-color: var(--primary);
                }

                .ligne-item {
                    display: flex;
                    gap: 1rem;
                    margin-bottom: 1rem;
                    align-items: flex-end;
                    padding-bottom: 1rem;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                }

                .btn {
                    padding: 0.75rem 1.5rem;
                    border-radius: 0.5rem;
                    text-decoration: none;
                    font-weight: 600;
                    cursor: pointer;
                    border: none;
                    transition: 0.3s;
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

                .btn-danger {
                    background: rgba(239, 68, 68, 0.2);
                    color: #ef4444;
                }

                .btn-add {
                    background: rgba(16, 185, 129, 0.1);
                    color: #10b981;
                    margin-bottom: 2rem;
                    width: 100%;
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
                    <h1 style="margin-top: 2rem;">Nouvelle Commande</h1>
                    <p style="color: var(--text-muted)">Sélectionnez un client et ajoutez les produits souhaités.</p>
                </header>

                <form action="/api/ui/commandes/enregistrer" method="POST">
                    <div class="card">
                        <div class="form-group">
                            <label>Client</label>
                            <select name="clientId" required>
                                <option value="">-- Choisir un client --</option>
                                <c:forEach var="client" items="${clients}">
                                    <option value="${client.id}">${client.prenom} ${client.nom} (${client.ville})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Commentaire (Optionnel)</label>
                            <textarea name="commentaire" rows="2" placeholder="Instructions spéciales..."></textarea>
                        </div>
                    </div>

                    <h3 style="margin-bottom: 1rem;">Produits</h3>
                    <div id="lignes-container">
                        <div class="ligne-item">
                            <div style="flex: 3;">
                                <label>Produit</label>
                                <select name="lignes[0].produitId" required>
                                    <option value="">-- Choisir --</option>
                                    <c:forEach var="p" items="${produits}">
                                        <option value="${p.id}">${p.designation} (${p.prixUnitaire} Ar) - Stock:
                                            ${p.stockDisponible}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div style="flex: 1;">
                                <label>Quantité</label>
                                <input type="number" name="lignes[0].quantite" value="1" min="1" required>
                            </div>
                        </div>
                    </div>

                    <button type="button" class="btn btn-add" id="add-ligne">+ Ajouter un produit</button>

                    <div style="display: flex; gap: 1rem;">
                        <a href="/api/ui/commandes" class="btn btn-outline"
                            style="flex: 1; text-align: center;">Annuler</a>
                        <button type="submit" class="btn btn-primary" style="flex: 2;">Valider la commande</button>
                    </div>
                </form>
            </div>

            <script>
                let ligneCount = 1;
                const container = document.getElementById('lignes-container');
                const addBtn = document.getElementById('add-ligne');

                addBtn.addEventListener('click', () => {
                    const firstLigne = container.querySelector('.ligne-item');
                    const newLigne = firstLigne.cloneNode(true);

                    // Update names for Spring binding
                    newLigne.querySelectorAll('select, input').forEach(el => {
                        const name = el.getAttribute('name');
                        el.setAttribute('name', name.replace('[0]', '[' + ligneCount + ']'));
                        if (el.tagName === 'INPUT') el.value = 1;
                    });

                    // Add remove button
                    const removeBtn = document.createElement('button');
                    removeBtn.type = 'button';
                    removeBtn.className = 'btn btn-danger';
                    removeBtn.style.padding = '0.75rem';
                    removeBtn.innerHTML = '✕';
                    removeBtn.onclick = function () { newLigne.remove(); };
                    newLigne.appendChild(removeBtn);

                    container.appendChild(newLigne);
                    ligneCount++;
                });
            </script>
        </body>

        </html>