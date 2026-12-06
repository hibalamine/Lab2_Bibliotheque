-- Tests des contraintes et des triggers

USE bibliotheque;

-- Test 1 : Emprunt d'un livre disponible
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut)
VALUES (1, 1, CURRENT_DATE);

SELECT * FROM emprunt;
SELECT id, titre, disponible FROM ouvrage;

-- Test 2 : Insertion d'un email deja utilise
-- Erreur 1062 attendue
INSERT INTO abonne (nom, prenom, email)
VALUES ('Alami', 'Imane', 'sara.amrani@example.com');

-- Test 3 : Verification des dates
-- Erreur 3819 attendue
INSERT INTO emprunt
(ouvrage_id, abonne_id, date_debut, date_fin)
VALUES (2, 2, '2026-12-04', '2026-12-01');

-- Test 4 : Emprunt d'un livre indisponible
-- Erreur 1644 attendue
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut)
VALUES (1, 2, CURRENT_DATE);

-- Test 5 : Retour du livre
UPDATE emprunt
SET date_fin = CURRENT_DATE
WHERE ouvrage_id = 1
AND abonne_id = 1
AND date_fin IS NULL;

-- Verification finale
SELECT * FROM emprunt;
SELECT id, titre, disponible FROM ouvrage;