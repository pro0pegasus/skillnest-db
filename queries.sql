USE skillnest;

SELECT * FROM courses;
SELECT titre, formateur, prix FROM courses;


SELECT titre, prix, niveau FROM courses
WHERE status = 'publié' AND prix = 0.00 AND niveau = 'debutant';


SELECT prix, titre, langue FROM courses
WHERE prix BETWEEN 100 AND 300 
    AND titre LIKE '%JavaScript%'
    AND langue IN ('ar', 'en');


SELECT * FROM courses
ORDER BY date_publication DESC LIMIT 5;


SELECT DISTINCT formateur FROM courses
    WHERE note IS NULL;


SELECT 
    COUNT(*) AS nombre_cours_publies,
    ROUND(AVG(CASE WHEN prix > 0 THEN prix END), 2) AS prix_moyen_payants,
    MIN(prix) AS prix_min,
    MAX(prix) AS prix_max,
    SUM(nb_inscrits) AS total_inscrits,
    SUM(prix * nb_inscrits) AS chiffre_affaires_theorique
FROM courses
WHERE status = 'publié';


SELECT niveau,
    count(*) AS nombre_cours
FROM courses
GROUP BY niveau
ORDER BY nombre_cours DESC;