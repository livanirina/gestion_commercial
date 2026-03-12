<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>Gestion des Utilisateurs - ERP</title>
                <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap"
                    rel="stylesheet">
                <style>
                    :root {
                        --primary: #8b5cf6;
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
                        background-image: radial-gradient(at 50% 0%, rgba(139, 92, 246, 0.1) 0, transparent 50%);
                    }

                    .container {
                        max-width: 1000px;
                        margin: 0 auto;
                    }

                    header {
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                        margin-bottom: 2rem;
                    }

                    .logo {
                        font-size: 1.5rem;
                        font-weight: 700;
                        background: linear-gradient(to right, #8b5cf6, #d946ef);
                        -webkit-background-clip: text;
                        background-clip: text;
                        -webkit-text-fill-color: transparent;
                    }

                    .btn {
                        padding: 0.6rem 1.2rem;
                        border-radius: 0.5rem;
                        text-decoration: none;
                        font-weight: 500;
                        transition: all 0.3s;
                        cursor: pointer;
                        border: none;
                        display: inline-block;
                    }

                    .btn-outline {
                        background: transparent;
                        border: 1px solid rgba(255, 255, 255, 0.2);
                        color: var(--text);
                    }

                    .btn-outline:hover {
                        background: rgba(255, 255, 255, 0.05);
                    }

                    .card {
                        background: var(--card-bg);
                        backdrop-filter: blur(12px);
                        border-radius: 1rem;
                        padding: 1.5rem;
                        border: 1px solid rgba(255, 255, 255, 0.1);
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 1rem;
                    }

                    th {
                        text-align: left;
                        color: var(--text-muted);
                        padding: 1rem;
                        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                    }

                    td {
                        padding: 1rem;
                        border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                    }

                    .badge {
                        padding: 0.3rem 0.6rem;
                        border-radius: 2rem;
                        font-size: 0.8rem;
                        font-weight: 600;
                    }

                    .badge-admin {
                        background: rgba(139, 92, 246, 0.2);
                        color: #a78bfa;
                    }

                    .badge-user {
                        background: rgba(148, 163, 184, 0.2);
                        color: #94a3b8;
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <header>
                        <div class="logo">ERP Gestion</div>
                        <nav style="display: flex; gap: 1rem; align-items: center;">
                            <a href="/api/" class="btn btn-outline">Dashboard</a>
                            <a href="/api/ui/clients" class="btn btn-outline">Clients</a>
                            <a href="/api/ui/produits" class="btn btn-outline">Produits</a>
                            <a href="/api/ui/commandes" class="btn btn-outline">Commandes</a>
                            <sec:authorize access="hasRole('ADMIN')">
                                <a href="/api/ui/utilisateurs" class="btn btn-outline"
                                    style="border-color: var(--primary); color: var(--primary);">Utilisateurs</a>
                            </sec:authorize>
                            <a href="/api/ui/logout" class="btn btn-outline">Déconnexion</a>
                        </nav>
                    </header>

                    <h1 style="margin-bottom: 1.5rem;">Gestion des Utilisateurs</h1>

                    <div class="card">
                        <table>
                            <thead>
                                <tr>
                                    <th>Username</th>
                                    <th>Email</th>
                                    <th>Rôle</th>
                                    <th>Statut</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="u" items="${utilisateurs}">
                                    <tr>
                                        <td><strong>${u.username}</strong></td>
                                        <td>${u.email}</td>
                                        <td>
                                            <span
                                                class="badge ${u.role == 'ROLE_ADMIN' ? 'badge-admin' : 'badge-user'}">
                                                ${u.role}
                                            </span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${u.enabled}">
                                                    <span style="color: #10b981;">● Actif</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #ef4444;">● Inactif</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="#"
                                                style="color: var(--text-muted); text-decoration: none; font-size: 0.9rem;">Désactiver</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </body>

            </html>