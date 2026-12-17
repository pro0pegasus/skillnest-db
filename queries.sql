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