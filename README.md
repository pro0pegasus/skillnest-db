# SkillNest — Base de données du catalogue de cours

**SkillNest** est une plateforme d'apprentissage en ligne proposant des cours gratuits et payants dans plusieurs domaines (Développement Web, Data, Design, Marketing, Langues, etc.).

Ce dépôt contient la conception et l'implémentation de la base de données relationnelle du catalogue. L'objectif est de modéliser une relation `1:N` entre les **catégories** et les **cours**, de déployer l'environnement sous **MySQL via Docker** uniquement en ligne de commande (CLI), d'alimenter la base et d'exécuter les opérations CRUD et analytiques demandées par l'équipe produit.

---

## Fonctionnalités

* **Modélisation relationnelle (`1:N`) :** Structuration du catalogue autour de deux tables (`categories` et `courses`) avec intégrité référentielle stricte (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`).
* **Contraintes métier avancées :** Validation automatique des données via `CHECK`, `UNIQUE`, `NOT NULL`, `ENUM` et `DEFAULT` (prix positifs, notes entre 0 et 5, statuts de publication, langues).
* **Jeu de données réaliste (`seed.sql`) :** Peuplement initial comprenant au moins 6 catégories et 25 cours répartis sur plusieurs niveaux, langues, formateurs et états.
* **Manipulation sécurisée (`crud.sql`) :** Ajout, mise à jour (publication de brouillons, incrémentation des inscrits, promotions) et suppression de données précédées systématiquement d'un `SELECT` de vérification, ainsi que des tests d'erreurs sur les contraintes.
* **Consultation et statistiques (`queries.sql`) :** Filtres multicritères (`WHERE`, `BETWEEN`, `LIKE`, `IN`), tris, classements (`Top 5`) et calculs statistiques (`COUNT`, `AVG`, `ROUND`, `MIN`, `MAX`, `SUM`, `GROUP BY`, `HAVING`).

---

## Technologies utilisées

* **SGBD :** MySQL 8.4 (encodage `utf8mb4`)
* **Conteneurisation :** Docker (exécution 100 % en ligne de commande / CLI)
* **Conception (ERD) :** [dbdiagram.io](https://dbdiagram.io "dbdiagram.io ERD tool")
* **Versionnement :** Git & GitHub

---

## Structure du projet

Chaque fichier SQL possède un rôle unique et doit être exécuté dans l'ordre suivant :

```text
skillnest-db/
├── schema.sql        # 1. Création de la base de données, des tables et des contraintes (DDL)
├── seed.sql          # 2. Insertion des données initiales de test (6 catégories, 25+ cours)
├── crud.sql          # 3. Opérations INSERT, UPDATE, DELETE et tests des contraintes
├── queries.sql       # 4. Requêtes de consultation du catalogue et statistiques métier
├── screenshots/      # Captures d'écran (ERD, SHOW TABLES, DESCRIBE, exécutions)
└── README.md         # Documentation du projet
```

---

## Modèle de données (Schéma)

La base de données `skillnest` repose sur une relation **One-to-Many (`1:N`)** : une catégorie regroupe plusieurs cours, et chaque cours appartient à une seule catégorie.

### Table `categories`

| Colonne | Type SQL | Contraintes & Description |
| :--- | :--- | :--- |
| `id` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` — Identifiant unique |
| `nom` | `VARCHAR(...)` | `NOT NULL`, `UNIQUE` — Nom de la catégorie |
| `description` | `TEXT` | `NULL` — Description facultative du thème |
| `date_creation` | `DATE` / `TIMESTAMP` | `DEFAULT CURRENT_DATE` — Date de création |

### Table `courses`

| Colonne | Type SQL | Contraintes & Description |
| :--- | :--- | :--- |
| `id` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` — Identifiant unique |
| `titre` | `VARCHAR(...)` | `NOT NULL` — Titre du cours |
| `description` | `TEXT` | `NOT NULL` — Description courte du cours |
| `formateur` | `VARCHAR(...)` | `NOT NULL` — Nom du formateur |
| `niveau` | `ENUM('debutant', 'intermediaire', 'avance')` | `NOT NULL` — Niveau de difficulté |
| `langue` | `ENUM('fr', 'ar', 'en')` | `NOT NULL`, `DEFAULT 'fr'` — Langue du cours |
| `duree` | `INT` / `DECIMAL` | `NOT NULL`, `CHECK (duree > 0)` — Durée en heures |
| `prix` | `DECIMAL(10, 2)` | `NOT NULL`, `DEFAULT 0.00`, `CHECK (prix >= 0)` — Prix en DH |
| `note` | `DECIMAL(2, 1)` | `NULL`, `CHECK (note >= 0 AND note <= 5)` — Note sur 5 |
| `nb_inscrits` | `INT` | `NOT NULL`, `DEFAULT 0`, `CHECK (nb_inscrits >= 0)` — Nombre d'inscrits |
| `statut` | `ENUM('brouillon', 'publie')` | `NOT NULL`, `DEFAULT 'brouillon'` — État de publication |
| `date_publication` | `DATE` | `NULL` — Date de publication du cours |
| `category_id` | `INT` | `NOT NULL`, `FOREIGN KEY` vers `categories(id)` (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`) |

---

## Installation et lancement

### 1. Lancer le conteneur MySQL avec Docker
```bash
docker run --name skillnest-db \
  -e MYSQL_ROOT_PASSWORD=root \
  -p 3306:3306 \
  -d mysql:8.4
```

### 2. Exécuter les scripts SQL dans l'ordre
Exécute les fichiers directement depuis ton terminal local vers le conteneur `skillnest-db` :

```bash
# 1. Créer la base et les tables
docker exec -i skillnest-db mysql -uroot -proot < schema.sql

# 2. Remplir la base avec le jeu de données
docker exec -i skillnest-db mysql -uroot -proot skillnest < seed.sql

# 3. Exécuter les manipulations CRUD et tests d'erreurs
docker exec -i skillnest-db mysql -uroot -proot skillnest < crud.sql

# 4. Lancer les requêtes de consultation et statistiques
docker exec -i skillnest-db mysql -uroot -proot skillnest < queries.sql
```

### 3. Se connecter au terminal interactif MySQL
```bash
docker exec -it skillnest-db mysql -uroot -proot
```
Une fois connecté, sélectionne la base et vérifie la structure :
```sql
USE skillnest;
SHOW TABLES;
DESCRIBE categories;
DESCRIBE courses;
```

---

## Auteur

* **[Yassine Borak]** — Développeur Fullstack.
