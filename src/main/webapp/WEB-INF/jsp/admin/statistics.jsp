<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Statistiques - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="<c:url value='/static/css/styles.css'/>" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            margin-bottom: 2rem;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .stat-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1.5rem;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }
        .stat-card:hover {
            transform: translateY(-2px);
            border-color: var(--primary);
        }
        .stat-value {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.5rem;
        }
        .stat-label {
            color: var(--text-muted);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .charts-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
            gap: 2rem;
            margin-bottom: 2rem;
        }
        .chart-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .chart-title {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: var(--text);
        }
        .period-selector {
            display: flex;
            gap: 0.5rem;
            margin-bottom: 2rem;
        }
        .period-btn {
            padding: 0.5rem 1rem;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
            color: var(--text);
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .period-btn:hover, .period-btn.active {
            background: var(--primary);
            border-color: var(--primary);
        }
        .top-items {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .top-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }
        .top-item:last-child {
            border-bottom: none;
        }
        .top-rank {
            width: 30px;
            height: 30px;
            background: var(--primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 0.875rem;
        }
        .top-name {
            flex: 1;
            margin-left: 1rem;
        }
        .top-value {
            font-weight: 600;
            color: var(--primary);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-chart-bar me-2"></i>
                Statistiques Globales
            </h1>

            <!-- Période -->
            <div class="period-selector">
                <button class="period-btn active" onclick="changePeriod('month')">Ce mois</button>
                <button class="period-btn" onclick="changePeriod('quarter')">Ce trimestre</button>
                <button class="period-btn" onclick="changePeriod('year')">Cette année</button>
                <button class="period-btn" onclick="changePeriod('all')">Tout le temps</button>
            </div>

            <!-- Statistiques principales -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-value">1,234</div>
                    <div class="stat-label">Chiffre d'affaires</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value">56</div>
                    <div class="stat-label">Commandes</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value">23</div>
                    <div class="stat-label">Nouveaux clients</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value">89</div>
                    <div class="stat-label">Produits vendus</div>
                </div>
            </div>

            <!-- Graphiques -->
            <div class="charts-grid">
                <div class="chart-card">
                    <div class="chart-title">Évolution du chiffre d'affaires</div>
                    <canvas id="caChart" height="200"></canvas>
                </div>
                <div class="chart-card">
                    <div class="chart-title">Répartition des commandes par statut</div>
                    <canvas id="statusChart" height="200"></canvas>
                </div>
                <div class="chart-card">
                    <div class="chart-title">Ventes par catégorie</div>
                    <canvas id="categoryChart" height="200"></canvas>
                </div>
                <div class="chart-card">
                    <div class="chart-title">Évolution du stock</div>
                    <canvas id="stockChart" height="200"></canvas>
                </div>
            </div>

            <!-- Top items -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 2rem;">
                <div class="top-items">
                    <h3 style="margin-bottom: 1rem;">
                        <i class="fas fa-trophy me-2"></i>
                        Top 5 des produits
                    </h3>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">1</div>
                            <div class="top-name">Laptop Pro 15"</div>
                        </div>
                        <div class="top-value">45 ventes</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">2</div>
                            <div class="top-name">Mouse Wireless</div>
                        </div>
                        <div class="top-value">38 ventes</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">3</div>
                            <div class="top-name">Keyboard Pro</div>
                        </div>
                        <div class="top-value">32 ventes</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">4</div>
                            <div class="top-name">Monitor 27"</div>
                        </div>
                        <div class="top-value">28 ventes</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">5</div>
                            <div class="top-name">USB Hub</div>
                        </div>
                        <div class="top-value">24 ventes</div>
                    </div>
                </div>

                <div class="top-items">
                    <h3 style="margin-bottom: 1rem;">
                        <i class="fas fa-users me-2"></i>
                        Top 5 des clients
                    </h3>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">1</div>
                            <div class="top-name">Entreprise Tech</div>
                        </div>
                        <div class="top-value">12,450 €</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">2</div>
                            <div class="top-name">Société Info</div>
                        </div>
                        <div class="top-value">8,230 €</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">3</div>
                            <div class="top-name">Services Plus</div>
                        </div>
                        <div class="top-value">6,780 €</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">4</div>
                            <div class="top-name">Digital Corp</div>
                        </div>
                        <div class="top-value">5,420 €</div>
                    </div>
                    <div class="top-item">
                        <div style="display: flex; align-items: center;">
                            <div class="top-rank">5</div>
                            <div class="top-name">StartUp Inc</div>
                        </div>
                        <div class="top-value">4,890 €</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Configuration des graphiques
        const chartOptions = {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    labels: { color: '#f8fafc' }
                }
            },
            scales: {
                y: {
                    ticks: { color: '#94a3b8' },
                    grid: { color: 'rgba(255, 255, 255, 0.1)' }
                },
                x: {
                    ticks: { color: '#94a3b8' },
                    grid: { color: 'rgba(255, 255, 255, 0.1)' }
                }
            }
        };

        // Graphique CA
        const caCtx = document.getElementById('caChart').getContext('2d');
        new Chart(caCtx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin'],
                datasets: [{
                    label: 'Chiffre d\'affaires',
                    data: [12000, 15000, 13000, 18000, 22000, 25000],
                    borderColor: '#dc2626',
                    backgroundColor: 'rgba(220, 38, 38, 0.1)',
                    tension: 0.4
                }]
            },
            options: chartOptions
        });

        // Graphique statut commandes
        const statusCtx = document.getElementById('statusChart').getContext('2d');
        new Chart(statusCtx, {
            type: 'doughnut',
            data: {
                labels: ['Validées', 'En cours', 'Annulées'],
                datasets: [{
                    data: [45, 8, 3],
                    backgroundColor: ['#10b981', '#f59e0b', '#ef4444']
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        labels: { color: '#f8fafc' }
                    }
                }
            }
        });

        // Graphique catégories
        const categoryCtx = document.getElementById('categoryChart').getContext('2d');
        new Chart(categoryCtx, {
            type: 'bar',
            data: {
                labels: ['Informatique', 'Bureau', 'Accessoires', 'Réseau'],
                datasets: [{
                    label: 'Ventes',
                    data: [45, 32, 28, 15],
                    backgroundColor: '#dc2626'
                }]
            },
            options: chartOptions
        });

        // Graphique stock
        const stockCtx = document.getElementById('stockChart').getContext('2d');
        new Chart(stockCtx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin'],
                datasets: [{
                    label: 'Stock moyen',
                    data: [120, 115, 125, 110, 105, 98],
                    borderColor: '#3b82f6',
                    backgroundColor: 'rgba(59, 130, 246, 0.1)',
                    tension: 0.4
                }]
            },
            options: chartOptions
        });

        function changePeriod(period) {
            document.querySelectorAll('.period-btn').forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            // Ici vous pourriez recharger les données selon la période
            console.log('Période changée:', period);
        }
    </script>
</body>
</html>
