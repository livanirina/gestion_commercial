<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Utilisateurs - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
    <style>
        :root {
            --primary: #dc2626;
            --primary-dark: #b91c1c;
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
            background: var(--primary-dark);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }
        th, td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        th {
            color: var(--text-muted);
            font-weight: 400;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-users me-2"></i>
                Gestion des Utilisateurs
            </h1>
            
            <a href="/api/admin/users/new" class="btn" style="margin-bottom: 1rem;">
                <i class="fas fa-plus"></i>
                Nouvel Utilisateur
            </a>
            
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nom d'utilisateur</th>
                        <th>Email</th>
                        <th>Rôle</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="user" items="${users}">
                        <tr>
                            <td>${user.id}</td>
                            <td>${user.username}</td>
                            <td>${user.email}</td>
                            <td>
                                <span style="background: var(--primary); color: white; padding: 0.25rem 0.5rem; border-radius: 0.25rem; font-size: 0.8rem;">
                                    ${user.role.name().replace('ROLE_', '')}
                                </span>
                            </td>
                            <td>
                                <c:if test="${user.role.name() != 'ROLE_ADMIN'}">
                                    <form method="post" action="/api/admin/users/${user.id}/promote" style="display: inline;">
                                        <input type="hidden" name="newRole" value="ROLE_ADMIN"/>
                                        <button type="submit" class="btn" style="padding: 0.25rem 0.5rem; font-size: 0.8rem; background: #059669;" 
                                                onclick="return confirm('Promouvoir cet utilisateur en Administrateur ?')">
                                            <i class="fas fa-user-shield"></i> Promouvoir
                                        </button>
                                    </form>
                                </c:if>
                                <c:if test="${user.role.name() == 'ROLE_ADMIN'}">
                                    <span style="color: var(--text-muted); font-size: 0.8rem;">
                                        <i class="fas fa-user-shield"></i> Admin
                                    </span>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty users}">
                        <tr>
                            <td colspan="5" style="text-align: center; color: var(--text-muted); padding: 2rem;">
                                Aucun utilisateur trouvé
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
