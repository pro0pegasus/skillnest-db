USE skillnest;

INSERT INTO categories(nom, description)
VALUES
('Dévloppment Front End', 'Cours HTML, CSS, JavaScript et frameworks'),
('Dévloppment AI', 'Cours Python, nmpy, bases de donnees SQL'),
('Dévloppment JAVA', 'Cours OOP, Management de memoire, bases de donnees & API'),
('Dévloppment JS', 'Cours React, NODEJS, Asynchronous JS'),
('Dévloppment Back End', 'Cours OOP, APIs, SQL PHP & Laravel'),
('Dévloppment DevOps', 'Cours Linux & Scripting, Cloud Computing, Programmation et Automation');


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
('HTML5 et CSS3 : Les fondamentaux', 'Structurez et mettez en page des sites responsives modernes.', 'Youssef Alami', 'debutant', 'fr', 12, 0.00, 4.7, 360, 'publié', '2026-06-10 09:00:00', 1),
('Tailwind CSS et Design Systems', 'Créez des interfaces rapides et modulaires avec Tailwind CSS.', 'Youssef Alami', 'debutant', 'ar', 10, 149.00, 4.6, 210, 'publié', '2026-07-15 10:30:00', 1),
('Accessibilité et Performance Front End', 'Optimisez le chargement, le SEO technique et l''accessibilité WCAG.', 'Salma Bennani', 'intermediaire', 'fr', 16, 220.00, 4.8, 145, 'publié', '2026-09-02 14:00:00', 1),
('Architecture Vue.js et TypeScript', 'Développez des applications SPA maintenables et typées.', 'Salma Bennani', 'avance', 'en', 28, 399.00, 4.9, 110, 'publié', '2026-10-20 11:00:00', 1),
('Animations CSS Avancées', 'Maîtrisez CSS Grid, Flexbox, transitions et animations fluides.', 'Youssef Alami', 'intermediaire', 'fr', 14, 180.00, NULL, 0, 'brouillon', NULL, 1),

('Python et NumPy pour l''IA', 'Manipulez les tableaux multidimensionnels et calculs scientifiques.', 'Zineb Fassi', 'debutant', 'fr', 18, 0.00, 4.7, 420, 'publié', '2026-06-22 09:30:00', 2),
('SQL pour l''Analyse de Données', 'Requêtes analytiques, jointures et préparation de jeux de données.', 'Nadia El Idrissi', 'intermediaire', 'ar', 16, 210.00, 4.6, 195, 'publié', '2026-08-11 15:00:00', 2),
('Machine Learning avec Scikit-Learn', 'Algorithmes supervisés, non supervisés et évaluation de modèles.', 'Zineb Fassi', 'avance', 'en', 32, 450.00, 4.9, 150, 'publié', '2026-11-05 10:00:00', 2),
('APIs LLM et IA Générative en Python', 'Construisez des assistants intelligents connectés à vos données.', 'Nadia El Idrissi', 'avance', 'fr', 22, 360.00, NULL, 0, 'brouillon', NULL, 2),

('Java et Programmation Orientée Objet', 'Classes, héritage, polymorphisme, interfaces et bonnes pratiques.', 'Karim Tazi', 'debutant', 'fr', 24, 250.00, 4.7, 280, 'publié', '2026-07-04 08:30:00', 3),
('Gestion de la Mémoire JVM', 'Comprenez le Stack, le Heap, les fuites mémoire et le tuning JVM.', 'Karim Tazi', 'avance', 'en', 20, 380.00, 4.8, 92, 'publié', '2026-09-18 16:00:00', 3),
('JDBC et Bases de Données en Java', 'Connectez vos applications Java à MySQL et gérez les transactions.', 'Omar Chraibi', 'intermediaire', 'ar', 15, 0.00, 4.5, 240, 'publié', '2026-08-25 11:15:00', 3),
('APIs REST avec Spring Boot', 'Créez des microservices sécurisés et connectés à une base SQL.', 'Karim Tazi', 'avance', 'fr', 34, 490.00, 4.9, 175, 'publié', '2026-12-03 13:00:00', 3),

('JavaScript Asynchrone et Promises', 'Maîtrisez l''Event Loop, Fetch API et la gestion des erreurs.', 'Salma Bennani', 'intermediaire', 'fr', 16, 0.00, 4.8, 390, 'publié', '2026-06-28 10:00:00', 4),
('React.js de Zéro à la Production', 'Composants, Hooks, gestion d''état et consommation d''APIs REST.', 'Hind Mansouri', 'debutant', 'fr', 26, 320.00, 4.7, 310, 'publié', '2026-08-14 09:45:00', 4),
('Node.js et Express : Serveurs Rapides', 'Architecture événementielle, middlewares et APIs REST en JS.', 'Hind Mansouri', 'intermediaire', 'en', 24, 290.00, 4.6, 185, 'publié', '2026-10-09 14:30:00', 4),
('Fullstack JS : React, Node et JWT', 'Développez une application complète avec authentification sécurisée.', 'Salma Bennani', 'avance', 'ar', 30, 410.00, NULL, 0, 'brouillon', NULL, 4),

('PHP 8 Moderne et OOP', 'Typage strict, classes, namespaces, Composer et architecture MVC.', 'Omar Chraibi', 'debutant', 'fr', 20, 230.00, 4.6, 220, 'publié', '2026-07-21 11:00:00', 5),
('Conception SQL et MySQL', 'Modélisation ERD, contraintes d''intégrité, index et requêtes.', 'Nadia El Idrissi', 'debutant', 'ar', 18, 0.00, 4.8, 450, 'publié', '2026-07-09 09:00:00', 5),
('Laravel : Applications Web Complètes', 'Eloquent ORM, migrations, blade, validation et sécurité.', 'Omar Chraibi', 'intermediaire', 'fr', 30, 350.00, 4.9, 265, 'publié', '2026-09-29 15:30:00', 5),
('APIs REST Sécurisées avec Laravel', 'Sanctum, ressources API, pagination, tests et documentation.', 'Hind Mansouri', 'avance', 'en', 22, 370.00, 4.7, 130, 'publié', '2026-11-19 10:15:00', 5),

('Linux et Scripting Bash', 'Ligne de commande, gestion des processus, permissions et scripts.', 'Mehdi Berrada', 'debutant', 'fr', 15, 190.00, 4.7, 275, 'publié', '2026-06-15 08:45:00', 6),
('Docker et Conteneurisation', 'Images, conteneurs, volumes, réseaux et Docker Compose.', 'Mehdi Berrada', 'intermediaire', 'en', 20, 310.00, 4.9, 330, 'publié', '2026-09-10 12:00:00', 6),
('Cloud Computing et Déploiement', 'Serveurs cloud, DNS, reverse proxy Nginx et certificats SSL.', 'Zineb Fassi', 'intermediaire', 'ar', 18, 280.00, 4.5, 140, 'publié', '2026-11-02 14:15:00', 6),
('Automation et CI/CD GitHub Actions', 'Automatisez les tests, le build et le déploiement continu.', 'Mehdi Berrada', 'avance', 'fr', 16, 340.00, NULL, 0, 'brouillon', NULL, 6);