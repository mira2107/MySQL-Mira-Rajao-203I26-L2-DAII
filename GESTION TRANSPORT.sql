CREATE DATABASE gestion_transport;
USE gestion_transport;

CREATE TABLE wagon (
    n_wagon INTEGER PRIMARY KEY,
    type_wagon VARCHAR(20) NOT NULL,
    poids_vide DECIMAL(8,2) NOT NULL,
    capacite DECIMAL(8,2) NOT NULL,
    etat VARCHAR(20) NOT NULL,
    gare VARCHAR(30) NOT NULL
);

CREATE TABLE transport (
    client VARCHAR(50) NOT NULL,
    gare_origine VARCHAR(30) NOT NULL,
    gare_destination VARCHAR(30) NOT NULL,
    n_wagon INTEGER PRIMARY KEY,
    type_marchandise VARCHAR(30) NOT NULL,
    poids_marchandise DECIMAL(8,2) NOT NULL,
    date_chargement DATE NOT NULL,
    FOREIGN KEY (n_wagon) REFERENCES wagon (n_wagon)
);

CREATE TABLE ligne (
    n_ligne INTEGER,
    rang INTEGER,
    gare VARCHAR(30) NOT NULL,
    PRIMARY KEY (n_ligne, rang)
);

CREATE TABLE reseau (
    gare_origine VARCHAR(30),
    gare_destination VARCHAR(30),
    gare_suivante VARCHAR(30) NOT NULL,
    n_ligne INTEGER NOT NULL,
    PRIMARY KEY (gare_origine, gare_destination)
);

CREATE TABLE train (
    n_train INTEGER NOT NULL,
    n_wagon INTEGER PRIMARY KEY,
    FOREIGN KEY (n_wagon) REFERENCES wagon (n_wagon)
);

CREATE TABLE trafic (
    n_train INTEGER,
    n_ligne INTEGER,
    jour VARCHAR(10),
    PRIMARY KEY (n_train, n_ligne, jour)
);

DESCRIBE wagon;
DESCRIBE transport;
DESCRIBE ligne;
DESCRIBE reseau;
DESCRIBE train;
DESCRIBE trafic;

INSERT INTO wagon (n_wagon, type_wagon, poids_vide, capacite, etat, gare)
VALUES
    (1, 'Plat', 9113.75, 20480.00, 'bon', 'Antananarivo'),
    (2, 'Couvert', 9227.50, 20960.00, 'moyen', 'Ambatolampy'),
    (3, 'Citerne', 9341.25, 21440.00, 'en reparation', 'Antsirabe'),
    (4, 'Tremie', 9455.00, 21920.00, 'neuf', 'Ambositra'),
    (5, 'Frigorifique', 9568.75, 22400.00, 'bon', 'Fianarantsoa'),
    (6, 'Plat', 9682.50, 22880.00, 'moyen', 'Moramanga'),
    (7, 'Couvert', 9796.25, 23360.00, 'en reparation', 'Brickaville'),
    (8, 'Citerne', 9910.00, 23840.00, 'neuf', 'Toamasina'),
    (9, 'Tremie', 10023.75, 24320.00, 'bon', 'Vatomandry'),
    (10, 'Frigorifique', 10137.50, 24800.00, 'moyen', 'Mahanoro'),
    (11, 'Plat', 10251.25, 25280.00, 'en reparation', 'Ambatondrazaka'),
    (12, 'Couvert', 10365.00, 25760.00, 'neuf', 'Imerintsiatosika'),
    (13, 'Citerne', 10478.75, 26240.00, 'bon', 'Anosibe'),
    (14, 'Tremie', 10592.50, 26720.00, 'moyen', 'Marolambo'),
    (15, 'Frigorifique', 10706.25, 27200.00, 'en reparation', 'Ikongo'),
    (16, 'Plat', 10820.00, 27680.00, 'neuf', 'Manakara'),
    (17, 'Couvert', 10933.75, 28160.00, 'bon', 'Sahambavy'),
    (18, 'Citerne', 11047.50, 28640.00, 'moyen', 'Vohiparara'),
    (19, 'Tremie', 11161.25, 29120.00, 'en reparation', 'Ranomafana'),
    (20, 'Frigorifique', 11275.00, 29600.00, 'neuf', 'Ihosy'),
    (21, 'Plat', 11388.75, 30080.00, 'bon', 'Toliara'),
    (22, 'Couvert', 11502.50, 30560.00, 'moyen', 'Morondava'),
    (23, 'Citerne', 11616.25, 31040.00, 'en reparation', 'Mahajanga'),
    (24, 'Tremie', 11730.00, 31520.00, 'neuf', 'Antsiranana'),
    (25, 'Frigorifique', 11843.75, 32000.00, 'bon', 'Sambava');

INSERT INTO transport (client, gare_origine, gare_destination, n_wagon,
    type_marchandise, poids_marchandise, date_chargement)
VALUES
    ('Rakoto Jean', 'Antananarivo', 'Vatomandry', 1, 'Riz', 937.50, '2026-03-01'),
    ('Rabe Marie', 'Ambatolampy', 'Mahanoro', 2, 'Cafe', 1075.00, '2026-03-02'),
    ('Rasoa Paul', 'Antsirabe', 'Ambatondrazaka', 3, 'Vanille', 1212.50, '2026-03-03'),
    ('Ranaivo Alice', 'Ambositra', 'Imerintsiatosika', 4, 'Girofle', 1350.00, '2026-03-04'),
    ('Randria Michael', 'Fianarantsoa', 'Anosibe', 5, 'Sucre', 1487.50, '2026-03-05'),
    ('Razafy Sarah', 'Moramanga', 'Marolambo', 6, 'Sel', 1625.00, '2026-03-06'),
    ('Andriamihaja Tojo', 'Brickaville', 'Ikongo', 7, 'Ciment', 1762.50, '2026-03-07'),
    ('Rasolofo Hery', 'Toamasina', 'Manakara', 8, 'Bois', 1900.00, '2026-03-08'),
    ('Ravelo Lalao', 'Vatomandry', 'Sahambavy', 9, 'Charbon', 2037.50, '2026-03-09'),
    ('Rakotomalala Fanja', 'Mahanoro', 'Vohiparara', 10, 'Carburant', 2175.00, '2026-03-10'),
    ('Razanakoto Ony', 'Ambatondrazaka', 'Ranomafana', 11, 'Engrais', 2312.50, '2026-03-11'),
    ('Rabary Mamy', 'Imerintsiatosika', 'Ihosy', 12, 'Mais', 2450.00, '2026-03-12'),
    ('Andrianaivo Naina', 'Anosibe', 'Toliara', 13, 'Manioc', 2587.50, '2026-03-13'),
    ('Rakotondrabe Voahangy', 'Marolambo', 'Morondava', 14, 'Haricots', 2725.00, '2026-03-14'),
    ('Raharison Tiana', 'Ikongo', 'Mahajanga', 15, 'Cacao', 2862.50, '2026-03-15'),
    ('Ramanana Faly', 'Manakara', 'Antsiranana', 16, 'Litchi', 3000.00, '2026-03-16'),
    ('Rajaonarison Haja', 'Sahambavy', 'Sambava', 17, 'Poivre', 3137.50, '2026-03-17'),
    ('Randrianarisoa Mialy', 'Vohiparara', 'Antananarivo', 18, 'Graphite', 3275.00, '2026-03-18'),
    ('Rakotoarisoa Solo', 'Ranomafana', 'Ambatolampy', 19, 'Nickel', 3412.50, '2026-03-19'),
    ('Rasoanaivo Hanta', 'Ihosy', 'Antsirabe', 20, 'Ilmenite', 3550.00, '2026-03-20'),
    ('Ratsimbazafy Liva', 'Toliara', 'Ambositra', 21, 'Chrome', 3687.50, '2026-03-21'),
    ('Andrianasolo Fidy', 'Morondava', 'Fianarantsoa', 22, 'Cuivre', 3825.00, '2026-03-22'),
    ('Razafindrakoto Lova', 'Mahajanga', 'Moramanga', 23, 'Briques', 3962.50, '2026-03-23'),
    ('Rabemanana Aina', 'Antsiranana', 'Brickaville', 24, 'Sable', 4100.00, '2026-03-24'),
    ('Rakotovao Nirina', 'Sambava', 'Toamasina', 25, 'Farine', 4237.50, '2026-03-25');

INSERT INTO ligne (n_ligne, rang, gare)
VALUES
    (1, 1, 'Antananarivo'),
    (1, 2, 'Ambatolampy'),
    (1, 3, 'Antsirabe'),
    (1, 4, 'Ambositra'),
    (1, 5, 'Fianarantsoa'),
    (2, 1, 'Moramanga'),
    (2, 2, 'Brickaville'),
    (2, 3, 'Toamasina'),
    (2, 4, 'Vatomandry'),
    (2, 5, 'Mahanoro'),
    (3, 1, 'Ambatondrazaka'),
    (3, 2, 'Imerintsiatosika'),
    (3, 3, 'Anosibe'),
    (3, 4, 'Marolambo'),
    (3, 5, 'Ikongo'),
    (4, 1, 'Manakara'),
    (4, 2, 'Sahambavy'),
    (4, 3, 'Vohiparara'),
    (4, 4, 'Ranomafana'),
    (4, 5, 'Ihosy'),
    (5, 1, 'Toliara'),
    (5, 2, 'Morondava'),
    (5, 3, 'Mahajanga'),
    (5, 4, 'Antsiranana'),
    (5, 5, 'Sambava');

INSERT INTO reseau (gare_origine, gare_destination, gare_suivante, n_ligne)
VALUES
    ('Antananarivo', 'Fianarantsoa', 'Ambatolampy', 1),
    ('Antananarivo', 'Ambositra', 'Ambatolampy', 1),
    ('Ambatolampy', 'Fianarantsoa', 'Antsirabe', 1),
    ('Antananarivo', 'Antsirabe', 'Ambatolampy', 1),
    ('Antsirabe', 'Fianarantsoa', 'Ambositra', 1),
    ('Moramanga', 'Mahanoro', 'Brickaville', 2),
    ('Moramanga', 'Vatomandry', 'Brickaville', 2),
    ('Brickaville', 'Mahanoro', 'Toamasina', 2),
    ('Moramanga', 'Toamasina', 'Brickaville', 2),
    ('Toamasina', 'Mahanoro', 'Vatomandry', 2),
    ('Ambatondrazaka', 'Ikongo', 'Imerintsiatosika', 3),
    ('Ambatondrazaka', 'Marolambo', 'Imerintsiatosika', 3),
    ('Imerintsiatosika', 'Ikongo', 'Anosibe', 3),
    ('Ambatondrazaka', 'Anosibe', 'Imerintsiatosika', 3),
    ('Anosibe', 'Ikongo', 'Marolambo', 3),
    ('Manakara', 'Ihosy', 'Sahambavy', 4),
    ('Manakara', 'Ranomafana', 'Sahambavy', 4),
    ('Sahambavy', 'Ihosy', 'Vohiparara', 4),
    ('Manakara', 'Vohiparara', 'Sahambavy', 4),
    ('Vohiparara', 'Ihosy', 'Ranomafana', 4),
    ('Toliara', 'Sambava', 'Morondava', 5),
    ('Toliara', 'Antsiranana', 'Morondava', 5),
    ('Morondava', 'Sambava', 'Mahajanga', 5),
    ('Toliara', 'Mahajanga', 'Morondava', 5),
    ('Mahajanga', 'Sambava', 'Antsiranana', 5);

INSERT INTO train (n_train, n_wagon)
VALUES
    (1, 1),
    (1, 2),
    (1, 3),
    (1, 4),
    (1, 5),
    (2, 6),
    (2, 7),
    (2, 8),
    (2, 9),
    (2, 10),
    (3, 11),
    (3, 12),
    (3, 13),
    (3, 14),
    (3, 15),
    (4, 16),
    (4, 17),
    (4, 18),
    (4, 19),
    (4, 20),
    (5, 21),
    (5, 22),
    (5, 23),
    (5, 24),
    (5, 25);

INSERT INTO trafic (n_train, n_ligne, jour)
VALUES
    (1, 1, 'Mercredi'),
    (1, 2, 'Jeudi'),
    (1, 3, 'Vendredi'),
    (1, 4, 'Samedi'),
    (1, 5, 'Dimanche'),
    (2, 1, 'Jeudi'),
    (2, 2, 'Vendredi'),
    (2, 3, 'Samedi'),
    (2, 4, 'Dimanche'),
    (2, 5, 'Lundi'),
    (3, 1, 'Vendredi'),
    (3, 2, 'Samedi'),
    (3, 3, 'Dimanche'),
    (3, 4, 'Lundi'),
    (3, 5, 'Mardi'),
    (4, 1, 'Samedi'),
    (4, 2, 'Dimanche'),
    (4, 3, 'Lundi'),
    (4, 4, 'Mardi'),
    (4, 5, 'Mercredi'),
    (5, 1, 'Dimanche'),
    (5, 2, 'Lundi'),
    (5, 3, 'Mardi'),
    (5, 4, 'Mercredi'),
    (5, 5, 'Jeudi');

SELECT * FROM wagon;
SELECT * FROM transport;
SELECT * FROM ligne;
SELECT * FROM reseau;
SELECT * FROM train;
SELECT * FROM trafic;

SELECT n_wagon, type_wagon, etat FROM wagon;
SELECT client, type_marchandise, poids_marchandise FROM transport;
SELECT n_ligne, rang, gare FROM ligne;
SELECT gare_origine, gare_destination, n_ligne FROM reseau;
SELECT n_train, n_wagon FROM train;
SELECT n_train, n_ligne, jour FROM trafic;

ALTER TABLE wagon MODIFY COLUMN etat VARCHAR(30);
ALTER TABLE transport ADD COLUMN observation VARCHAR(100);
ALTER TABLE ligne ADD COLUMN nom_ligne VARCHAR(50);
ALTER TABLE reseau ADD COLUMN distance_km INTEGER;
ALTER TABLE train ADD COLUMN nom_train VARCHAR(30);
ALTER TABLE trafic ADD COLUMN heure_depart TIME;

DESCRIBE wagon;
DESCRIBE transport;
DESCRIBE ligne;
DESCRIBE reseau;
DESCRIBE train;
DESCRIBE trafic;
