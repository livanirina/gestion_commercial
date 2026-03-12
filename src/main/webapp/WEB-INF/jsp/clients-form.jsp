<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>${isNew ? 'Nouveau Client' : 'Modifier Client'} - ERP</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root { --primary: #6366f1; --primary-dark: #4f46e5; --bg: #0f172a; --card-bg: rgba(30, 41, 59, 0.7); --text: #f8fafc; --text-muted: #94a3b8; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Outfit', sans-serif; }
        body { background-color: var(--bg); color: var(--text); padding: 2rem; background-image: radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.1) 0, transparent 50%); }
        .container { max-width: 600px; margin: 0 auto; }
        header { margin-bottom: 2rem; }
        .card { background: var(--card-bg); backdrop-filter: blur(12px); border-radius: 1rem; padding: 2rem; border: 1px solid rgba(255, 255, 255, 0.1); }
        .form-group { margin-bottom: 1.5rem; }
        label { display: block; margin-bottom: 0.5rem; color: var(--text-muted); font-size: 0.9rem; }
        input { width: 100%; padding: 0.75rem; border-radius: 0.5rem; background: rgba(0, 0, 0, 0.2); border: 1px solid rgba(255, 255, 255, 0.1); color: white; transition: all 0.3s; }
        input:focus { outline: none; border-color: var(--primary); background: rgba(0, 0, 0, 0.3); }
        .btn-group { display: flex; gap: 1rem; margin-top: 2rem; }
        .btn { padding: 0.75rem 1.5rem; border-radius: 0.5rem; text-decoration: none; font-weight: 600; transition: all 0.3s; cursor: pointer; border: none; flex: 1; text-align: center; }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: var(--primary-dark); }
        .btn-outline { background: transparent; border: 1px solid rgba(255, 255, 255, 0.2); color: var(--text); }
        .btn-outline:hover { background: rgba(255, 255, 255, 0.05); }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="logo">ERP Gestion</div>
            <nav style="display: flex; gap: 1rem; align-items: center; margin-top: 1rem;">
                <a href="/api/" class="btn btn-outline" style="flex: none; padding: 0.4rem 0.8rem;">Dashboard</a>
                <a href="/api/ui/clients" class="btn btn-outline" style="flex: none; padding: 0.4rem 0.8rem;">Clients</a>
                <a href="/api/ui/produits" class="btn btn-outline" style="flex: none; padding: 0.4rem 0.8rem;">Produits</a>
                <a href="/api/ui/commandes" class="btn btn-outline" style="flex: none; padding: 0.4rem 0.8rem;">Commandes</a>
                <a href="/api/ui/logout" class="btn btn-outline" style="flex: none; padding: 0.4rem 0.8rem;">Déconnexion</a>
            </nav>
            <h1 style="margin-top: 2rem;">${isNew ? 'Créer un client' : 'Modifier le client'}</h1>
            <p style="color: var(--text-muted)">Remplissez les informations ci-dessous.</p>
        </header>

        <div class="card">
            <form action="/api/ui/clients/enregistrer" method="POST">
                <c:if test="${not isNew}">
                    <input type="hidden" name="id" value="${clientId}">
                </c:if>

                <div style="display: flex; gap: 1rem;">
                    <div class="form-group" style="flex: 1;">
                        <label>Nom</label>
                        <input type="text" name="nom" value="${client.nom}" required>
                    </div>
                    <div class="form-group" style="flex: 1;">
                        <label>Prénom</label>
                        <input type="text" name="prenom" value="${client.prenom}" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" value="${client.email}" required>
                </div>

                <div class="form-group">
                    <label>Téléphone</label>
                    <input type="text" name="telephone" value="${client.telephone}">
                </div>

                <div class="form-group">
                    <label>Adresse</label>
                    <input type="text" name="adresse" value="${client.adresse}">
                </div>

                <div style="display: flex; gap: 1rem;">
                    <div class="form-group" style="flex: 2;">
                        <label>Ville</label>
                        <input type="text" name="ville" value="${client.ville}">
                    </div>
                    <div class="form-group" style="flex: 1;">
                        <label>Code Postal</label>
                        <input type="text" name="codePostal" value="${client.codePostal}">
                    </div>
                </div>

                <div class="btn-group">
                    <a href="/api/ui/clients" class="btn btn-outline">Annuler</a>
                    <button type="submit" class="btn btn-primary">${isNew ? 'Créer' : 'Enregistrer'}</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
