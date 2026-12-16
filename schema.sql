SET NAMES utf8mb4;
DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci; 
USE skillnest;


CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(50) NOT NULL,
    description VARCHAR(150) NOT NULL,
    formateur VARCHAR(50) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree INT NOT NULL,
    prix DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (prix >= 0),
    note DECIMAL(2, 1) CHECK (note >= 0 AND note <= 5),
    nb_inscrits INT NOT NULL DEFAULT 0 CHECK (nb_inscrits >= 0),
    status ENUM('publié', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_publication DATETIME,
    categorie_id INT NOT NULL,
    
    CONSTRAINT fk_courses_categorie
    Foreign Key (categorie_id) 
    REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);
