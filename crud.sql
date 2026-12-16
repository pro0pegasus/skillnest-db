USE skillnest;

INSERT INTO courses(
    titre, 
    description, 
    formateur, 
    niveau, 
    langue, 
    duree, 
    prix, 
    note, 
    nb_inscrits, 
    status,
    date_publication,
    categorie_id
    )
VALUES
('ASYNC & AWAIT', 'Fetch data avec la methode async et await, vérification résponse', 'Youssef Alami', 'debutant', 'fr', 25, 0.00, 3.5, 100, 'publié', '2026-12-20 09:00:00', 1);

UPDATE courses
SET status = 'publié', date_publication = NOW()
WHERE id = 5;

UPDATE courses
SET prix = prix * 0.80
WHERE categorie_id = 1;

DELETE FROM courses
WHERE id = 9 AND status = 'brouillon';
