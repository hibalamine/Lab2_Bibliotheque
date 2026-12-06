-- Lab 2 : Gestion d'une bibliotheque

-- Creation de la base de donnees
CREATE DATABASE IF NOT EXISTS bibliotheque
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE bibliotheque;

-- Creation de la table auteur
CREATE TABLE IF NOT EXISTS auteur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    date_naissance DATE NULL,
    CONSTRAINT chk_auteur_nom
        CHECK (LENGTH(nom) > 0)
) ENGINE=InnoDB;

-- Creation de la table ouvrage
CREATE TABLE IF NOT EXISTS ouvrage (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    isbn CHAR(13) NOT NULL UNIQUE,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    auteur_id INT NOT NULL,
    CONSTRAINT fk_ouvrage_auteur
        FOREIGN KEY (auteur_id)
        REFERENCES auteur(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_isbn
        CHECK (isbn REGEXP '^[0-9]{13}$')
) ENGINE=InnoDB;

-- Creation de la table abonne
CREATE TABLE IF NOT EXISTS abonne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT chk_email_format
        CHECK (email LIKE '%@%._%')
) ENGINE=InnoDB;

-- Creation de la table emprunt
CREATE TABLE IF NOT EXISTS emprunt (
    ouvrage_id INT NOT NULL,
    abonne_id INT NOT NULL,
    date_debut DATE NOT NULL DEFAULT (CURRENT_DATE),
    date_fin DATE NULL,
    PRIMARY KEY (ouvrage_id, abonne_id, date_debut),
    CONSTRAINT fk_emprunt_ouvrage
        FOREIGN KEY (ouvrage_id)
        REFERENCES ouvrage(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_emprunt_abonne
        FOREIGN KEY (abonne_id)
        REFERENCES abonne(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_dates
        CHECK (date_fin IS NULL OR date_fin >= date_debut)
) ENGINE=InnoDB;

-- Verification des tables
SHOW TABLES;

-- Creation des index
ALTER TABLE ouvrage
ADD INDEX idx_ouvrage_disponible (disponible);

ALTER TABLE emprunt
ADD INDEX idx_emprunt_date_fin (date_fin);

-- Verification des index
SHOW INDEX FROM ouvrage;
SHOW INDEX FROM emprunt;

-- Trigger pour gerer un nouvel emprunt
DELIMITER $$

CREATE TRIGGER trg_emprunt_insert
BEFORE INSERT ON emprunt
FOR EACH ROW
BEGIN
    -- Verifier si le livre est disponible
    IF (SELECT disponible FROM ouvrage
        WHERE id = NEW.ouvrage_id) = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ce livre est deja emprunte.';
    END IF;

    -- Modifier la disponibilite du livre
    UPDATE ouvrage
    SET disponible = FALSE
    WHERE id = NEW.ouvrage_id;
END$$

DELIMITER ;

-- Trigger pour gerer le retour du livre
DELIMITER $$

CREATE TRIGGER trg_emprunt_update
AFTER UPDATE ON emprunt
FOR EACH ROW
BEGIN
    IF OLD.date_fin IS NULL
       AND NEW.date_fin IS NOT NULL THEN
        UPDATE ouvrage
        SET disponible = TRUE
        WHERE id = NEW.ouvrage_id;
    END IF;
END$$

DELIMITER ;

-- Verification des triggers
SHOW TRIGGERS;