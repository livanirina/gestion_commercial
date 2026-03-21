<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="fr">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Connexion - ERP Gestion</title>
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #6366f1;
                --bg: #0f172a;
                --card-bg: rgba(30, 41, 59, 0.8);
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
                height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
                background-image: radial-gradient(circle at center, rgba(99, 102, 241, 0.15) 0, transparent 70%);
            }

            .login-card {
                background: var(--card-bg);
                backdrop-filter: blur(20px);
                padding: 3rem;
                border-radius: 1.5rem;
                border: 1px solid rgba(255, 255, 255, 0.1);
                width: 100%;
                max-width: 400px;
                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
                animation: slideUp 0.6s ease-out;
            }

            @keyframes slideUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .header {
                text-align: center;
                margin-bottom: 2.5rem;
            }

            .logo {
                font-size: 2rem;
                font-weight: 700;
                color: var(--primary);
                margin-bottom: 0.5rem;
            }

            .subtitle {
                color: var(--text-muted);
                font-size: 0.9rem;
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

            input {
                width: 100%;
                padding: 0.75rem 1rem;
                background: rgba(15, 23, 42, 0.5);
                border: 1px solid rgba(255, 255, 255, 0.1);
                border-radius: 0.5rem;
                color: white;
                outline: none;
                transition: border-color 0.3s;
            }

            input:focus {
                border-color: var(--primary);
            }

            .btn-login {
                width: 100%;
                padding: 0.8rem;
                background: var(--primary);
                color: white;
                border: none;
                border-radius: 0.5rem;
                font-weight: 600;
                cursor: pointer;
                transition: background 0.3s;
                margin-top: 1rem;
            }

            .btn-login:hover {
                background: #4f46e5;
            }

            .error-msg {
                background: rgba(239, 68, 68, 0.1);
                color: #ef4444;
                padding: 0.75rem;
                border-radius: 0.5rem;
                font-size: 0.85rem;
                margin-bottom: 1.5rem;
                border: 1px solid rgba(239, 68, 68, 0.2);
                text-align: center;
            }
        </style>
    </head>

    <body>
        <div class="login-card">
            <div class="header">
                <div class="logo">ERP Gestion</div>
                <p class="subtitle">Connectez-vous pour accéder au dashboard</p>
            </div>

            <c:if test="${param.error != null}">
                <div class="error-msg">Identifiants incorrects. Veuillez réessayer.</div>
            </c:if>

            <form action="/api/ui/login-process" method="post">
                <div class="form-group">
                    <label for="username">Nom d'utilisateur</label>
                    <input type="text" id="username" name="username" required placeholder="Ex: admin">
                </div>
                <div class="form-group">
                    <label for="password">Mot de passe</label>
                    <input type="password" id="password" name="password" required placeholder="••••••••">
                </div>
                <button type="submit" class="btn-login">Se connecter</button>
            </form>

            <div
                style="text-align: center; margin-top: 1.5rem; padding-top: 1.5rem; border-top: 1px solid rgba(255, 255, 255, 0.1);">
                <p style="color: var(--text-muted); margin-bottom: 0.5rem;">Pas encore de compte ?</p>
                <a href="/api/ui/register" style="color: var(--primary); text-decoration: none; font-weight: 600;">
                    Créer un compte
                </a>
            </div>
        </div>
    </body>

    </html>