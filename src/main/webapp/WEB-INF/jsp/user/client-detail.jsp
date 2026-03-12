<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails Client - Utilisateur</title>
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
            max-width: 800px;
            margin: 0 auto;
        }
        .card {
            background: var(--card-bg);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .client-header {
            display: flex;
            align-items: center;
            gap: 2rem;
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        .client-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 700;
            font-size: 2rem;
            flex-shrink: 0;
        }
        .client-name {
            font-size: 1.75rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        .client-email {
            color: var(--text-muted);
            font-size: 1.1rem;
        }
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
            background: #2563eb;
        }
        .btn-secondary {
            background: var(--text-muted);
        }
        .btn-secondary:hover {
            background: #64748b;
        }
        .readonly-notice {
            background: rgba(245, 158, 11, 0.1);
            border: 1px solid rgba(245, 158, 11, 0.2);
            color: #f59e0b;
            padding: 1rem;
            border-radius: 0.5rem;
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <c:if test="${readOnly}">
                <div class="readonly-notice">
                    <i class="fas fa-info-circle"></i>
                    <span>En tant qu'utilisateur, vous ne pouvez que consulter les informations des clients.</span>
                </div>
            </c:if>
            
            <div class="client-header">
                <div class="client-avatar">${client.prenom.charAt(0)}${client.nom.charAt(0)}</div>
                <div>
                    <div class="client-name">${client.prenom} ${client.nom}</div>
                    <div class="client-email">${client.email}</div>
                </div>
            </div>

            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-phone me-2"></i>Téléphone
                    </div>
                    <div class="info-value">${client.telephone ?: 'Non renseigné'}</div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-envelope me-2"></i>Email
                    </div>
                    <div class="info-value">${client.email}</div>
                </div>
                
                <c:if test="${not empty client.adresse}">
                    <div class="info-item">
                        <div class="info-label">
                            <i class="fas fa-map-marker-alt me-2"></i>Adresse
                        </div>
                        <div class="info-value">${client.adresse}</div>
                    </div>
                </c:if>
                
                <c:if test="${not empty client.ville}">
                    <div class="info-item">
                        <div class="info-label">
                            <i class="fas fa-city me-2"></i>Ville
                        </div>
                        <div class="info-value">${client.ville}</div>
                    </div>
                </c:if>
                
                <c:if test="${not empty client.codePostal}">
                    <div class="info-item">
                        <div class="info-label">
                            <i class="fas fa-mail-bulk me-2"></i>Code Postal
                        </div>
                        <div class="info-value">${client.codePostal}</div>
                    </div>
                </c:if>
            </div>

            <div style="margin-top: 2rem; display: flex; gap: 1rem;">
                <a href="/api/user/clients" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i>
                    Retour à l'annuaire
                </a>
                <c:if test="${!readOnly}">
                    <a href="/api/user/clients/${client.id}/edit" class="btn">
                        <i class="fas fa-edit"></i>
                        Modifier
                    </a>
                </c:if>
                <a href="/api/user/orders/new?clientId=${client.id}" class="btn">
                    <i class="fas fa-shopping-cart"></i>
                    Créer une commande
                </a>
            </div>
        </div>
    </div>
</body>
</html>
