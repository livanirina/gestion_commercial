<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard API - ERP</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary: #6366f1;
            --primary-dark: #4f46e5;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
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
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            color: var(--text);
            min-height: 100vh;
        }

        .header {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            padding: 1.5rem 2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .user-badge {
            background: var(--primary);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 2rem;
            font-size: 0.9rem;
            font-weight: 600;
        }

        .container {
            padding: 2rem;
            max-width: 1400px;
            margin: 0 auto;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            padding: 1.5rem;
            border-radius: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-2px);
        }

        .stat-icon {
            font-size: 2rem;
            margin-bottom: 1rem;
        }

        .stat-value {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .api-section {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            padding: 2rem;
            border-radius: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            color: var(--primary);
        }

        .api-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1rem;
        }

        .api-card {
            background: rgba(99, 102, 241, 0.1);
            padding: 1rem;
            border-radius: 0.5rem;
            border: 1px solid rgba(99, 102, 241, 0.2);
        }

        .api-method {
            display: inline-block;
            padding: 0.25rem 0.5rem;
            border-radius: 0.25rem;
            font-size: 0.8rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .method-get { background: var(--success); color: white; }
        .method-post { background: var(--primary); color: white; }
        .method-put { background: var(--warning); color: white; }
        .method-delete { background: var(--danger); color: white; }

        .api-endpoint {
            font-family: 'Courier New', monospace;
            font-size: 0.9rem;
            color: var(--text);
            margin-bottom: 0.5rem;
        }

        .api-description {
            color: var(--text-muted);
            font-size: 0.8rem;
        }

        .btn {
            background: var(--primary);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
        }

        .btn:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
        }

        .btn-danger {
            background: var(--danger);
        }

        .btn-danger:hover {
            background: #dc2626;
        }

        .actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .response-area {
            background: rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
            padding: 1rem;
            margin-top: 1rem;
            font-family: 'Courier New', monospace;
            font-size: 0.8rem;
            max-height: 200px;
            overflow-y: auto;
            display: none;
        }

        .loading {
            display: none;
            text-align: center;
            padding: 1rem;
        }

        .spinner {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s ease-in-out infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <header class="header">
        <div class="logo">
            <i class="fas fa-shield-alt"></i>
            ERP API Dashboard
        </div>
        <div class="user-info">
            <span class="user-badge">
                <i class="fas fa-user"></i>
                <span th:text="${stats.currentUser}">Admin</span>
            </span>
        </div>
    </header>

    <main class="container">
        <!-- Statistiques -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon" style="color: var(--primary);">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-value" th:text="${stats.totalClients}">0</div>
                <div class="stat-label">Clients</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="color: var(--success);">
                    <i class="fas fa-box"></i>
                </div>
                <div class="stat-value" th:text="${stats.totalProduits}">0</div>
                <div class="stat-label">Produits</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="color: var(--warning);">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <div class="stat-value" th:text="${stats.totalCommandes}">0</div>
                <div class="stat-label">Commandes</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon" style="color: var(--danger);">
                    <i class="fas fa-user-shield"></i>
                </div>
                <div class="stat-value" th:text="${stats.totalUsers}">0</div>
                <div class="stat-label">Utilisateurs</div>
            </div>
        </div>

        <!-- API Clients -->
        <div class="api-section">
            <h2 class="section-title">
                <i class="fas fa-users"></i>
                API Clients
            </h2>
            <div class="api-grid">
                <div class="api-card">
                    <div class="api-method method-get">GET</div>
                    <div class="api-endpoint">/api/clients</div>
                    <div class="api-description">Lister tous les clients (paginé)</div>
                </div>
                <div class="api-card">
                    <div class="api-method method-post">POST</div>
                    <div class="api-endpoint">/api/clients</div>
                    <div class="api-description">Créer un nouveau client</div>
                </div>
                <div class="api-card">
                    <div class="api-method method-get">GET</div>
                    <div class="api-endpoint">/api/clients/{id}</div>
                    <div class="api-description">Détails d'un client</div>
                </div>
                <div class="api-card">
                    <div class="api-method method-put">PUT</div>
                    <div class="api-endpoint">/api/clients/{id}</div>
                    <div class="api-description">Modifier un client</div>
                </div>
            </div>
            <div class="actions">
                <button class="btn" onclick="testClientsAPI()">
                    <i class="fas fa-play"></i>
                    Tester API Clients
                </button>
            </div>
            <div id="clients-response" class="response-area"></div>
            <div id="clients-loading" class="loading">
                <div class="spinner"></div>
                <p>Test en cours...</p>
            </div>
        </div>

        <!-- API Produits -->
        <div class="api-section">
            <h2 class="section-title">
                <i class="fas fa-box"></i>
                API Produits
            </h2>
            <div class="api-grid">
                <div class="api-card">
                    <div class="api-method method-get">GET</div>
                    <div class="api-endpoint">/api/produits</div>
                    <div class="api-description">Lister tous les produits (paginé)</div>
                </div>
                <div class="api-card">
                    <div class="api-method method-post">POST</div>
                    <div class="api-endpoint">/api/produits</div>
                    <div class="api-description">Créer un nouveau produit</div>
                </div>
                <div class="api-card">
                    <div class="api-method method-get">GET</div>
                    <div class="api-endpoint">/api/produits/search?q=...</div>
                    <div class="api-description">Rechercher des produits</div>
                </div>
                <div class="api-card">
                    <div class="api-method method-get">GET</div>
                    <div class="api-endpoint">/api/produits/alertes-stock</div>
                    <div class="api-description">Produits en stock critique</div>
                </div>
            </div>
            <div class="actions">
                <button class="btn" onclick="testProduitsAPI()">
                    <i class="fas fa-play"></i>
                    Tester API Produits
                </button>
            </div>
            <div id="produits-response" class="response-area"></div>
            <div id="produits-loading" class="loading">
                <div class="spinner"></div>
                <p>Test en cours...</p>
            </div>
        </div>

        <!-- Actions -->
        <div class="actions">
            <button class="btn btn-danger" onclick="logout()">
                <i class="fas fa-sign-out-alt"></i>
                Déconnexion
            </button>
        </div>
    </main>

    <script>
        const API_BASE = '/api';
        const token = localStorage.getItem('jwt_token');

        // Fonction pour tester l'API Clients
        async function testClientsAPI() {
            const responseDiv = document.getElementById('clients-response');
            const loadingDiv = document.getElementById('clients-loading');
            
            responseDiv.style.display = 'none';
            loadingDiv.style.display = 'block';
            
            try {
                const response = await fetch(`${API_BASE}/clients?page=0&size=5`, {
                    headers: {
                        'Authorization': `Bearer ${token}`,
                        'Content-Type': 'application/json'
                    }
                });
                
                const data = await response.json();
                
                if (response.ok) {
                    responseDiv.innerHTML = `<strong>✅ Succès (${response.status})</strong><br>` +
                        JSON.stringify(data, null, 2);
                } else {
                    responseDiv.innerHTML = `<strong>❌ Erreur (${response.status})</strong><br>` +
                        JSON.stringify(data, null, 2);
                }
                
            } catch (error) {
                responseDiv.innerHTML = `<strong>❌ Erreur réseau</strong><br>${error.message}`;
            } finally {
                loadingDiv.style.display = 'none';
                responseDiv.style.display = 'block';
            }
        }

        // Fonction pour tester l'API Produits
        async function testProduitsAPI() {
            const responseDiv = document.getElementById('produits-response');
            const loadingDiv = document.getElementById('produits-loading');
            
            responseDiv.style.display = 'none';
            loadingDiv.style.display = 'block';
            
            try {
                const response = await fetch(`${API_BASE}/produits?page=0&size=5`, {
                    headers: {
                        'Authorization': `Bearer ${token}`,
                        'Content-Type': 'application/json'
                    }
                });
                
                const data = await response.json();
                
                if (response.ok) {
                    responseDiv.innerHTML = `<strong>✅ Succès (${response.status})</strong><br>` +
                        JSON.stringify(data, null, 2);
                } else {
                    responseDiv.innerHTML = `<strong>❌ Erreur (${response.status})</strong><br>` +
                        JSON.stringify(data, null, 2);
                }
                
            } catch (error) {
                responseDiv.innerHTML = `<strong>❌ Erreur réseau</strong><br>${error.message}`;
            } finally {
                loadingDiv.style.display = 'none';
                responseDiv.style.display = 'block';
            }
        }

        // Déconnexion
        function logout() {
            localStorage.removeItem('jwt_token');
            localStorage.removeItem('user_info');
            window.location.href = `${API_BASE}/login`;
        }

        // Vérifier le token au chargement
        window.addEventListener('load', () => {
            if (!token) {
                window.location.href = `${API_BASE}/login`;
            }
        });
    </script>
</body>
</html>
