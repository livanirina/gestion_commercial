<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Paramètres - Admin</title>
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
            max-width: 1200px;
            margin: 0 auto;
        }
        .card {
            background: var(--card-bg);
            border-radius: 1rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 2rem;
        }
        .settings-grid {
            display: grid;
            grid-template-columns: 250px 1fr;
            gap: 2rem;
        }
        .settings-nav {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .nav-item {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.75rem 1rem;
            color: var(--text);
            text-decoration: none;
            border-radius: 0.5rem;
            margin-bottom: 0.25rem;
            transition: all 0.3s ease;
        }
        .nav-item:hover, .nav-item.active {
            background: var(--primary);
            color: white;
        }
        .settings-content {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            padding: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--text);
        }
        .form-control {
            width: 100%;
            padding: 0.75rem 1rem;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 0.5rem;
            color: var(--text);
            font-size: 1rem;
        }
        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            background: rgba(255, 255, 255, 0.08);
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }
        .btn {
            background: var(--primary);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 1rem;
        }
        .btn:hover {
            background: #b91c1c;
        }
        .btn-secondary {
            background: var(--text-muted);
        }
        .btn-secondary:hover {
            background: #64748b;
        }
        .btn-success {
            background: #10b981;
        }
        .btn-success:hover {
            background: #059669;
        }
        .btn-danger {
            background: #ef4444;
        }
        .btn-danger:hover {
            background: #dc2626;
        }
        .form-actions {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
        .alert {
            padding: 1rem;
            border-radius: 0.5rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }
        .alert-success {
            background: rgba(16, 185, 129, 0.1);
            border: 1px solid rgba(16, 185, 129, 0.2);
            color: #10b981;
        }
        .alert-danger {
            background: rgba(239, 68, 68, 0.1);
            border: 1px solid rgba(239, 68, 68, 0.2);
            color: #ef4444;
        }
        .switch {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 24px;
        }
        .switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }
        .slider {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: var(--text-muted);
            transition: .4s;
            border-radius: 34px;
        }
        .slider:before {
            position: absolute;
            content: "";
            height: 18px;
            width: 18px;
            left: 3px;
            bottom: 3px;
            background-color: white;
            transition: .4s;
            border-radius: 50%;
        }
        input:checked + .slider {
            background-color: var(--primary);
        }
        input:checked + .slider:before {
            transform: translateX(26px);
        }
        .info-box {
            background: rgba(59, 130, 246, 0.1);
            border: 1px solid rgba(59, 130, 246, 0.2);
            border-radius: 0.5rem;
            padding: 1rem;
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        .backup-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 0.5rem;
            margin-bottom: 1rem;
        }
        .backup-info {
            flex: 1;
        }
        .backup-name {
            font-weight: 600;
            margin-bottom: 0.25rem;
        }
        .backup-date {
            color: var(--text-muted);
            font-size: 0.875rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <h1 style="margin-bottom: 2rem;">
                <i class="fas fa-cog me-2"></i>
                Paramètres Système
            </h1>

            <div class="settings-grid">
                <!-- Navigation -->
                <div class="settings-nav">
                    <a href="#general" class="nav-item active" onclick="showSection('general', this)">
                        <i class="fas fa-cog"></i>
                        Général
                    </a>
                    <a href="#company" class="nav-item" onclick="showSection('company', this)">
                        <i class="fas fa-building"></i>
                        Entreprise
                    </a>
                    <a href="#notifications" class="nav-item" onclick="showSection('notifications', this)">
                        <i class="fas fa-bell"></i>
                        Notifications
                    </a>
                    <a href="#backup" class="nav-item" onclick="showSection('backup', this)">
                        <i class="fas fa-database"></i>
                        Sauvegardes
                    </a>
                    <a href="#security" class="nav-item" onclick="showSection('security', this)">
                        <i class="fas fa-shield-alt"></i>
                        Sécurité
                    </a>
                </div>

                <!-- Contenu -->
                <div class="settings-content">
                    <!-- Section Général -->
                    <div id="general-section" class="settings-section">
                        <h2 style="margin-bottom: 2rem;">Paramètres Généraux</h2>
                        
                        <div class="form-group">
                            <label class="form-label">Nom de l'application</label>
                            <input type="text" class="form-control" value="ERP Gestion Commerciale">
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Devise par défaut</label>
                                <select class="form-control">
                                    <option selected>EUR (€)</option>
                                    <option>USD ($)</option>
                                    <option>GBP (£)</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label class="form-label">Langue</label>
                                <select class="form-control">
                                    <option selected>Français</option>
                                    <option>English</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Fuseau horaire</label>
                            <select class="form-control">
                                <option selected>Europe/Paris</option>
                                <option>America/New_York</option>
                                <option>Asia/Tokyo</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label style="display: flex; align-items: center; gap: 1rem;">
                                <span>Mode maintenance</span>
                                <label class="switch">
                                    <input type="checkbox">
                                    <span class="slider"></span>
                                </label>
                            </label>
                            <small style="color: var(--text-muted); display: block; margin-top: 0.5rem;">
                                Active le mode maintenance pour les utilisateurs non-administrateurs
                            </small>
                        </div>

                        <div class="form-actions">
                            <button class="btn">
                                <i class="fas fa-save me-2"></i>
                                Enregistrer
                            </button>
                            <button class="btn btn-secondary">
                                <i class="fas fa-undo me-2"></i>
                                Réinitialiser
                            </button>
                        </div>
                    </div>

                    <!-- Section Entreprise -->
                    <div id="company-section" class="settings-section" style="display: none;">
                        <h2 style="margin-bottom: 2rem;">Informations Entreprise</h2>
                        
                        <div class="form-group">
                            <label class="form-label">Nom de l'entreprise</label>
                            <input type="text" class="form-control" value="Tech Solutions SARL">
                        </div>

                        <div class="form-group">
                            <label class="form-label">Adresse</label>
                            <input type="text" class="form-control" value="123 Rue de la Technologie">
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Code Postal</label>
                                <input type="text" class="form-control" value="75001">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Ville</label>
                                <input type="text" class="form-control" value="Paris">
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" value="contact@techsolutions.fr">
                        </div>

                        <div class="form-group">
                            <label class="form-label">Téléphone</label>
                            <input type="tel" class="form-control" value="+33 1 23 45 67 89">
                        </div>

                        <div class="form-group">
                            <label class="form-label">SIRET</label>
                            <input type="text" class="form-control" value="123 456 789 00012">
                        </div>

                        <div class="form-actions">
                            <button class="btn">
                                <i class="fas fa-save me-2"></i>
                                Enregistrer
                            </button>
                        </div>
                    </div>

                    <!-- Section Notifications -->
                    <div id="notifications-section" class="settings-section" style="display: none;">
                        <h2 style="margin-bottom: 2rem;">Paramètres de Notification</h2>
                        
                        <div class="info-box">
                            <i class="fas fa-info-circle"></i>
                            <span>Configurez les notifications envoyées par email aux utilisateurs et administrateurs</span>
                        </div>

                        <div style="display: grid; gap: 1rem;">
                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Nouvelles commandes</span>
                                <label class="switch">
                                    <input type="checkbox" checked>
                                    <span class="slider"></span>
                                </label>
                            </label>

                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Stock faible</span>
                                <label class="switch">
                                    <input type="checkbox" checked>
                                    <span class="slider"></span>
                                </label>
                            </label>

                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Nouveaux clients</span>
                                <label class="switch">
                                    <input type="checkbox">
                                    <span class="slider"></span>
                                </label>
                            </label>

                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Rapports hebdomadaires</span>
                                <label class="switch">
                                    <input type="checkbox">
                                    <span class="slider"></span>
                                </label>
                            </label>
                        </div>

                        <div class="form-actions">
                            <button class="btn">
                                <i class="fas fa-save me-2"></i>
                                Enregistrer
                            </button>
                        </div>
                    </div>

                    <!-- Section Sauvegardes -->
                    <div id="backup-section" class="settings-section" style="display: none;">
                        <h2 style="margin-bottom: 2rem;">Gestion des Sauvegardes</h2>
                        
                        <div class="info-box">
                            <i class="fas fa-info-circle"></i>
                            <span>Les sauvegardes automatiques sont effectuées quotidiennement à 02:00</span>
                        </div>

                        <div style="margin-bottom: 2rem;">
                            <button class="btn btn-success">
                                <i class="fas fa-download me-2"></i>
                                Sauvegarder maintenant
                            </button>
                        </div>

                        <h3 style="margin-bottom: 1rem;">Sauvegardes récentes</h3>
                        
                        <div class="backup-item">
                            <div class="backup-info">
                                <div class="backup-name">backup_2024_03_12_02_00.sql</div>
                                <div class="backup-date">12 Mars 2024 à 02:00 - 15.2 MB</div>
                            </div>
                            <div style="display: flex; gap: 0.5rem;">
                                <button class="btn" style="padding: 0.5rem 1rem; font-size: 0.875rem;">
                                    <i class="fas fa-download"></i>
                                </button>
                                <button class="btn btn-danger" style="padding: 0.5rem 1rem; font-size: 0.875rem;">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </div>
                        </div>

                        <div class="backup-item">
                            <div class="backup-info">
                                <div class="backup-name">backup_2024_03_11_02_00.sql</div>
                                <div class="backup-date">11 Mars 2024 à 02:00 - 15.1 MB</div>
                            </div>
                            <div style="display: flex; gap: 0.5rem;">
                                <button class="btn" style="padding: 0.5rem 1rem; font-size: 0.875rem;">
                                    <i class="fas fa-download"></i>
                                </button>
                                <button class="btn btn-danger" style="padding: 0.5rem 1rem; font-size: 0.875rem;">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </div>
                        </div>

                        <div class="backup-item">
                            <div class="backup-info">
                                <div class="backup-name">backup_2024_03_10_02_00.sql</div>
                                <div class="backup-date">10 Mars 2024 à 02:00 - 14.9 MB</div>
                            </div>
                            <div style="display: flex; gap: 0.5rem;">
                                <button class="btn" style="padding: 0.5rem 1rem; font-size: 0.875rem;">
                                    <i class="fas fa-download"></i>
                                </button>
                                <button class="btn btn-danger" style="padding: 0.5rem 1rem; font-size: 0.875rem;">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- Section Sécurité -->
                    <div id="security-section" class="settings-section" style="display: none;">
                        <h2 style="margin-bottom: 2rem;">Paramètres de Sécurité</h2>
                        
                        <div class="form-group">
                            <label class="form-label">Longueur minimale du mot de passe</label>
                            <input type="number" class="form-control" value="8" min="6" max="20">
                        </div>

                        <div style="display: grid; gap: 1rem; margin-bottom: 2rem;">
                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Exiger des majuscules</span>
                                <label class="switch">
                                    <input type="checkbox" checked>
                                    <span class="slider"></span>
                                </label>
                            </label>

                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Exiger des chiffres</span>
                                <label class="switch">
                                    <input type="checkbox" checked>
                                    <span class="slider"></span>
                                </label>
                            </label>

                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Exiger des caractères spéciaux</span>
                                <label class="switch">
                                    <input type="checkbox">
                                    <span class="slider"></span>
                                </label>
                            </label>

                            <label style="display: flex; align-items: center; justify-content: space-between; padding: 1rem; background: rgba(255, 255, 255, 0.05); border-radius: 0.5rem;">
                                <span>Double authentification</span>
                                <label class="switch">
                                    <input type="checkbox">
                                    <span class="slider"></span>
                                </label>
                            </label>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Session timeout (minutes)</label>
                            <input type="number" class="form-control" value="30" min="5" max="480">
                        </div>

                        <div class="form-actions">
                            <button class="btn">
                                <i class="fas fa-save me-2"></i>
                                Enregistrer
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function showSection(section, element) {
            // Masquer toutes les sections
            document.querySelectorAll('.settings-section').forEach(sec => {
                sec.style.display = 'none';
            });
            
            // Afficher la section sélectionnée
            document.getElementById(section + '-section').style.display = 'block';
            
            // Mettre à jour la navigation
            document.querySelectorAll('.nav-item').forEach(item => {
                item.classList.remove('active');
            });
            element.classList.add('active');
        }
    </script>
</body>
</html>
