<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Annuaire Clients - Utilisateur</title>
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
        .client-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
            margin-top: 2rem;
        }
        .client-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }
        .client-card:hover {
            transform: translateY(-2px);
            border-color: var(--primary);
        }
        .client-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
        }
        .client-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 700;
            font-size: 1.2rem;
        }
        .client-name {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.25rem;
        }
        .client-info {
            color: var(--text-muted);
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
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
            width: 100%;
            justify-content: center;
        }
        .btn:hover {
            background: #2563eb;
        }
        .search-box {
            margin-bottom: 2rem;
        }
        .search-input {
            width: 100%;
            padding: 1rem;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
            color: var(--text);
            font-size: 1rem;
        }
        .search-input:focus {
            outline: none;
            border-color: var(--primary);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-user-tie me-2"></i>
                Annuaire des Clients
            </h1>
            
            <div class="search-box">
                <input type="text" class="search-input" placeholder="Rechercher un client par nom, email..." id="searchInput">
            </div>
            
            <div class="client-grid">
                <c:forEach var="client" items="${clients}">
                    <div class="client-card">
                        <div class="client-header">
                            <div class="client-avatar">${client.prenom.charAt(0)}${client.nom.charAt(0)}</div>
                            <div>
                                <div class="client-name">${client.prenom} ${client.nom}</div>
                                <div class="client-info">${client.email}</div>
                            </div>
                        </div>
                        
                        <c:if test="${not empty client.telephone}">
                            <div class="client-info">
                                <i class="fas fa-phone me-2"></i>${client.telephone}
                            </div>
                        </c:if>
                        
                        <c:if test="${not empty client.adresse}">
                            <div class="client-info">
                                <i class="fas fa-map-marker-alt me-2"></i>${client.adresse}
                            </div>
                        </c:if>
                        
                        <a href="/api/user/clients/${client.id}" class="btn" style="margin-top: 1rem;">
                            <i class="fas fa-eye"></i>
                            Voir détails
                        </a>
                    </div>
                </c:forEach>
                
                <c:if test="${empty clients}">
                    <div style="grid-column: 1 / -1; text-align: center; color: var(--text-muted); padding: 2rem;">
                        Aucun client trouvé
                    </div>
                </c:if>
            </div>
        </div>
    </div>

    <script>
        // Simple search functionality
        document.getElementById('searchInput').addEventListener('input', function(e) {
            const searchTerm = e.target.value.toLowerCase();
            const cards = document.querySelectorAll('.client-card');
            
            cards.forEach(card => {
                const text = card.textContent.toLowerCase();
                card.style.display = text.includes(searchTerm) ? 'block' : 'none';
            });
        });
    </script>
</body>
</html>
