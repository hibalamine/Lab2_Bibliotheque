-- Insertion des donnees de test

USE bibliotheque;

-- Ajout des auteurs
INSERT INTO auteur (nom, prenom, date_naissance)
VALUES
('Hugo', 'Victor', '1802-02-26'),
('Camus', 'Albert', '1913-11-07');

-- Affichage des auteurs
SELECT * FROM auteur;

-- Ajout des ouvrages avec des ISBN fictifs
INSERT INTO ouvrage (titre, isbn, auteur_id)
VALUES
('Notre-Dame de Paris', '9780000000002', 1),
('L''Etranger', '9780000000003', 2);

-- Affichage des ouvrages
SELECT * FROM ouvrage;

-- Ajout des abonnes
INSERT INTO abonne (nom, prenom, email)
VALUES
('Amrani', 'Sara', 'sara.amrani@example.com'),
('Bennani', 'Youssef', 'youssef.bennani@example.com');

-- Affichage des abonnes
SELECT * FROM abonne;