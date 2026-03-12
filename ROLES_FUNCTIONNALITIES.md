# 📋 Documentation - Système de Gestion des Rôles ERP

## 🎯 Objectif

Transformer l'application ERP en un système avec gestion complète des rôles et permissions, offrant des expériences différenciées pour les administrateurs et les utilisateurs standards.

## 🔐 Architecture des Rôles

### ROLE_ADMIN
- **Accès complet** à toutes les fonctionnalités
- **Gestion des utilisateurs** (création, modification, suppression)
- **Gestion des clients** (CRUD complet)
- **Gestion des produits** (CRUD complet)
- **Gestion des commandes** (validation, annulation)
- **Accès aux statistiques globales**
- **Accès aux paramètres système**

### ROLE_USER
- **Accès limité** aux fonctionnalités autorisées
- **Consultation des produits** (lecture seule)
- **Création de commandes** personnelles
- **Consultation de ses propres commandes** uniquement
- **Gestion de son profil** personnel
- **Consultation des clients** (lecture seule)

## 🌐 Routes et Accès

### Routes Administrateur (`/admin/**`)
```
GET    /admin/dashboard     → Tableau de bord admin
GET    /admin/users         → Gestion des utilisateurs
GET    /admin/clients       → Gestion des clients
GET    /admin/products      → Gestion des produits
GET    /admin/orders        → Gestion des commandes
GET    /admin/statistics    → Statistiques globales
GET    /admin/settings      → Paramètres système
```

### Routes Utilisateur (`/user/**`)
```
GET    /user/dashboard      → Tableau de bord personnel
GET    /user/orders         → Mes commandes
GET    /user/products       → Catalogue produits
GET    /user/clients        → Annuaire clients (lecture seule)
GET    /user/profile        → Mon profil
```

### Routes Publiques
```
GET    /ui/login           → Page de connexion
GET    /ui/register        → Page d'inscription
POST   /ui/register        → Traitement inscription
```

## 🔄 Flux d'Authentification

### 1. Inscription
- **Page publique** : `/ui/register`
- **Sélection du rôle** : Utilisateur ou Administrateur
- **Validation** des champs (username 3-50 chars, password 6+ chars, email valide)
- **Redirection** vers la page de connexion après succès

### 2. Connexion
- **Page** : `/ui/login`
- **Redirection automatique** selon le rôle :
  - `ROLE_ADMIN` → `/admin/dashboard`
  - `ROLE_USER` → `/user/dashboard`

### 3. Sécurité
- **Sessions activées** pour l'interface web
- **JWT stateless** pour l'API REST
- **Contrôle d'accès** granulaire avec `@PreAuthorize`
- **Routes protégées** par rôle

## 📊 Tableaux de Bord Différenciés

### Dashboard Administrateur
- **Statistiques globales** : utilisateurs, clients, produits, commandes
- **Chiffre d'affaires total** de l'entreprise
- **Alertes stock** pour les produits en stock faible
- **Actions rapides** : créer client, produit, commande, utilisateur
- **Menu latéral** complet avec toutes les fonctionnalités

### Dashboard Utilisateur
- **Statistiques personnelles** : nombre de commandes, CA personnel
- **Actions rapides** : nouvelle commande, parcourir catalogue
- **Commandes récentes** personnelles uniquement
- **Produits disponibles** mis en avant
- **Menu simplifié** adapté aux permissions

## 🔒 Sécurité et Permissions

### Configuration Spring Security
```java
.requestMatchers("/admin/**").hasRole("ADMIN")
.requestMatchers("/user/**").hasAnyRole("ADMIN", "USER")
.requestMatchers("/", "/ui/login", "/ui/register").permitAll()
```

### Contrôle d'Accès
- **@PreAuthorize("hasRole('ADMIN')")** pour les routes admin
- **Vérification automatique** des permissions par route
- **Redirection** en cas d'accès non autorisé

## 💾 Base de Données

### Modifications des Entités
- **Commande** : Ajout du champ `createdByUser` pour lier les commandes aux utilisateurs
- **User** : Relations existantes maintenues
- **Nouveau repository** : `UserCommandeRepository` pour les requêtes utilisateur

### Requêtes Spécialisées
```java
List<Commande> findByCreatedByUser(User user);
Optional<Commande> findByIdAndCreatedByUser(Long id, User user);
Double calculateTotalRevenueByUserId(Long userId);
```

## 🎨 Interface Utilisateur

### Design Responsif
- **Sidebar** différent selon le rôle
- **Thème de couleurs** distinct (rouge pour admin, bleu pour user)
- **Animations** et transitions fluides
- **Compatibilité mobile**

### Composants
- **Cartes de statistiques** animées
- **Tableaux de données** avec actions contextuelles
- **Formulaires** de création/modification
- **Alertes** et messages de confirmation

## 📝 Fonctionnalités Implémentées

### ✅ Administration
- [x] Gestion complète des utilisateurs
- [x] Gestion CRUD des clients
- [x] Gestion CRUD des produits
- [x] Validation et annulation des commandes
- [x] Statistiques globales
- [x] Paramètres système (structure)

### ✅ Utilisateur Standard
- [x] Création de commandes personnelles
- [x] Consultation de ses commandes uniquement
- [x] Consultation du catalogue produits
- [x] Gestion du profil personnel
- [x] Consultation annuaire clients (lecture seule)

### ✅ Sécurité
- [x] Inscription publique avec sélection de rôle
- [x] Redirection selon le rôle après connexion
- [x] Protection des routes par rôle
- [x] Sessions web configurées
- [x] JWT pour API REST

## 🚀 Utilisation

### Démarrage
```bash
mvn spring-boot:run
```

### Accès
- **Application** : `http://localhost:8080/api/`
- **Inscription** : `http://localhost:8080/api/ui/register`
- **Connexion** : `http://localhost:8080/api/ui/login`

### Comptes de Test
- **Admin** : `admin` / `admin123`
- **User** : `user` / `user123`

## 🔄 Évolution Future

### Améliorations Possibles
- **Notifications** email pour les commandes
- **Historique des actions** utilisateur
- **Permissions plus granulaires** (par ressource)
- **API REST complète** pour le frontend
- **Tests automatisés** unitaires et d'intégration
- **Monitoring** et métriques

### Scalabilité
- **Microservices** pour séparer les fonctionnalités
- **Cache Redis** pour les performances
- **Load balancing** pour la haute disponibilité
- **CI/CD** pour le déploiement continu

---

## 📞 Support

Pour toute question ou problème concernant l'implémentation des rôles, consultez la documentation technique ou contactez l'équipe de développement.

**Version** : 1.0.0  
**Date** : 12 Mars 2026  
**Auteur** : System Integration Team
