# 🏢 Mini ERP — Gestion Commerciale
**Spring Boot 3.2 · Spring Security (JWT) · Spring Data JPA · Maven · Tomcat intégré**

---

## 📁 Structure des packages

```
src/main/java/com/erp/gestion/
│
├── GestionCommercialeApplication.java       ← Point d'entrée + config WAR
│
├── config/
│   ├── SecurityConfig.java                  ← Spring Security + JWT + RBAC
│   └── DataInitializer.java                 ← Données initiales (admin/user)
│
├── model/
│   ├── enums/
│   │   ├── Role.java                        ← ROLE_ADMIN, ROLE_USER
│   │   ├── StatutCommande.java              ← EN_COURS, VALIDEE, ANNULEE
│   │   └── StatutFacture.java               ← NON_PAYEE, PAYEE
│   ├── User.java                            ← Entité utilisateur (UserDetails)
│   ├── Client.java                          ← Entité client
│   ├── Produit.java                         ← Entité produit + gestion stock
│   ├── Commande.java                        ← Entité commande
│   ├── LigneCommande.java                   ← Ligne de détail commande
│   └── Facture.java                         ← Entité facture
│
├── repository/
│   ├── UserRepository.java
│   ├── ClientRepository.java
│   ├── ProduitRepository.java
│   ├── CommandeRepository.java
│   └── FactureRepository.java
│
├── service/
│   ├── AuthService.java                     ← Interface
│   ├── ClientService.java
│   ├── ProduitService.java
│   ├── CommandeService.java
│   ├── FactureService.java
│   └── impl/
│       ├── UserDetailsServiceImpl.java      ← Spring Security UserDetails
│       ├── AuthServiceImpl.java
│       ├── ClientServiceImpl.java
│       ├── ProduitServiceImpl.java
│       ├── CommandeServiceImpl.java         ← Logique métier principale ⭐
│       └── FactureServiceImpl.java
│
├── controller/
│   ├── AuthController.java
│   ├── ClientController.java
│   ├── ProduitController.java
│   ├── CommandeController.java
│   └── FactureController.java
│
├── dto/
│   ├── request/
│   │   ├── LoginRequest.java
│   │   ├── RegisterRequest.java
│   │   ├── ClientRequest.java
│   │   ├── ProduitRequest.java
│   │   ├── CommandeRequest.java
│   │   └── LigneCommandeRequest.java
│   └── response/
│       ├── AuthResponse.java
│       ├── ClientResponse.java
│       ├── ProduitResponse.java
│       ├── CommandeResponse.java
│       ├── LigneCommandeResponse.java
│       └── FactureResponse.java
│
├── security/
│   ├── JwtUtils.java                        ← Génération/validation JWT
│   └── JwtAuthenticationFilter.java         ← Filtre Bearer token
│
└── exception/
    ├── ResourceNotFoundException.java       ← HTTP 404
    ├── BusinessException.java               ← HTTP 400
    └── GlobalExceptionHandler.java          ← @RestControllerAdvice
```

---

## 🔗 Relations JPA

```
Client (1) ──────────────── (N) Commande
                                    │
                                    ├── (N) LigneCommande ──── (N:1) Produit
                                    │
                                    └── (1:1) Facture
```

---

## 🚀 Démarrage rapide

### 1. Prérequis
- Java 17+
- Maven 3.8+

### 2. Lancer l'application
```bash
mvn spring-boot:run
```
Application disponible sur : `http://localhost:8080/api`

### 3. Comptes par défaut
| Utilisateur | Mot de passe | Rôle       |
|-------------|-------------|------------|
| `admin`     | `admin123`  | ROLE_ADMIN |
| `user`      | `user123`   | ROLE_USER  |

### 4. Console H2 (développement)
URL : `http://localhost:8080/api/h2-console`  
JDBC URL : `jdbc:h2:mem:erp_db`

---

## 📡 API REST — Endpoints

### 🔐 Authentification
```
POST /api/auth/login      → Connexion → { token, username, role }
POST /api/auth/register   → Créer un utilisateur [ADMIN]
```

**Utilisation du token :**
```
Authorization: Bearer <votre_token_jwt>
```

### 👥 Clients
```
GET    /api/clients             → Liste tous les clients
GET    /api/clients/{id}        → Détail
GET    /api/clients/search?q=   → Recherche nom/prénom
POST   /api/clients             → Créer [ADMIN]
PUT    /api/clients/{id}        → Modifier [ADMIN]
DELETE /api/clients/{id}        → Supprimer [ADMIN] ⚠️ Interdit si commandes
```

### 📦 Produits
```
GET    /api/produits                → Liste
GET    /api/produits/{id}           → Détail
GET    /api/produits/search?q=      → Recherche
GET    /api/produits/alertes-stock  → Produits sous seuil minimum
POST   /api/produits                → Créer [ADMIN]
PUT    /api/produits/{id}           → Modifier [ADMIN]
DELETE /api/produits/{id}           → Supprimer [ADMIN]
```

### 🛒 Commandes
```
POST   /api/commandes                    → Créer une commande
GET    /api/commandes                    → Lister
GET    /api/commandes/{id}               → Détail
GET    /api/commandes/client/{clientId}  → Commandes d'un client
POST   /api/commandes/{id}/valider       → Valider [ADMIN] ⭐
POST   /api/commandes/{id}/annuler       → Annuler
DELETE /api/commandes/{id}               → Supprimer [ADMIN]
```

### 🧾 Factures
```
GET    /api/factures                        → Lister
GET    /api/factures/{id}                   → Détail
GET    /api/factures/commande/{commandeId}  → Facture d'une commande
PATCH  /api/factures/{id}/payer             → Marquer payée [ADMIN]
```

---

## 📋 Exemples de requêtes

### Connexion
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username": "admin", "password": "admin123"}'
```

### Créer un client
```bash
curl -X POST http://localhost:8080/api/clients \
  -H "Authorization: Bearer <TOKEN>" \
  -H "Content-Type: application/json" \
  -d '{
    "nom": "Dupont",
    "prenom": "Jean",
    "email": "jean.dupont@email.com",
    "telephone": "0612345678",
    "adresse": "10 rue de la Paix",
    "ville": "Paris",
    "codePostal": "75001"
  }'
```

### Créer une commande
```bash
curl -X POST http://localhost:8080/api/commandes \
  -H "Authorization: Bearer <TOKEN>" \
  -H "Content-Type: application/json" \
  -d '{
    "clientId": 1,
    "commentaire": "Commande urgente",
    "lignes": [
      {"produitId": 1, "quantite": 3},
      {"produitId": 2, "quantite": 1}
    ]
  }'
```

### Valider une commande
```bash
curl -X POST http://localhost:8080/api/commandes/1/valider \
  -H "Authorization: Bearer <TOKEN>"
```

---

## ⚙️ Règles métier implémentées

| Règle | Implémentation |
|-------|----------------|
| Stock insuffisant → refus validation | `CommandeServiceImpl.valider()` |
| Validation → décrément stock atomique | `Produit.diminuerStock()` |
| Validation → facture automatique | `FactureService.genererFacture()` |
| Annulation VALIDEE → restitution stock | `CommandeServiceImpl.annuler()` |
| Suppression client avec commandes → interdit | `ClientServiceImpl.delete()` |
| Erreurs de validation Bean → HTTP 400 structuré | `GlobalExceptionHandler` |

---

## 🏗️ Bonnes pratiques appliquées

- **Architecture en couches** strictement respectée (Controller → Service → Repository)
- **@Transactional** sur toutes les méthodes de service (readOnly=true pour les lectures)
- **DTOs** séparés des entités (Request / Response) — pas d'exposition directe des entités
- **Interfaces de service** pour le découplage et la testabilité
- **Bean Validation** (@Valid + contraintes sur les entités et DTOs)
- **Gestion centralisée des erreurs** via @RestControllerAdvice
- **JWT stateless** — aucune session HTTP serveur
- **@PreAuthorize** pour le contrôle d'accès granulaire par endpoint
- **Fetch LAZY** sur toutes les relations + requête optimisée N+1 (findByIdWithLignes)
- **Snapshot du prix** dans LigneCommande (prix au moment de la commande)
- **Séparation config prod/dev** dans application.properties

---

## 🔄 Passage en production (MySQL)

Décommenter dans `application.properties` :
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/erp_gestion_commerciale
spring.datasource.username=root
spring.datasource.password=your_password
spring.jpa.database-platform=org.hibernate.dialect.MySQLDialect
spring.jpa.hibernate.ddl-auto=update
```

Et commenter les lignes H2.
