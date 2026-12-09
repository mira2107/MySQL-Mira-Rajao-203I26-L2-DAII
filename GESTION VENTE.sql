CREATE DATABASE gestion_ventes;
USE gestion_ventes;

CREATE TABLE client (
    id_cl INTEGER PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    adresse VARCHAR(80) NOT NULL,
    code_post VARCHAR(10) NOT NULL,
    ville VARCHAR(30) NOT NULL,
    tel VARCHAR(16) NOT NULL
);

CREATE TABLE article (
    id_art INTEGER PRIMARY KEY,
    designation VARCHAR(50) NOT NULL,
    prix_unit DECIMAL(10,2) NOT NULL,
    qte_stock INTEGER NOT NULL
);

CREATE TABLE vendeur (
    id_vend INTEGER PRIMARY KEY,
    nom_vend VARCHAR(50) NOT NULL,
    quantite INTEGER NOT NULL,
    salaire DECIMAL(10,2) NOT NULL
);

CREATE TABLE commande (
    n_cde INTEGER PRIMARY KEY,
    id_cl INTEGER NOT NULL,
    id_vend INTEGER NOT NULL,
    date_cde DATE NOT NULL,
    FOREIGN KEY (id_cl) REFERENCES client (id_cl),
    FOREIGN KEY (id_vend) REFERENCES vendeur (id_vend)
);

CREATE TABLE ligne_cde (
    n_cde INTEGER,
    n_ligne INTEGER,
    id_art INTEGER NOT NULL,
    qte_cde INTEGER NOT NULL,
    PRIMARY KEY (n_cde, n_ligne),
    FOREIGN KEY (n_cde) REFERENCES commande (n_cde),
    FOREIGN KEY (id_art) REFERENCES article (id_art)
);

DESCRIBE client;
DESCRIBE article;
DESCRIBE vendeur;
DESCRIBE commande;
DESCRIBE ligne_cde;

INSERT INTO client (id_cl, nom, adresse, code_post, ville, tel)
VALUES
    (1, 'Rakoto Jean', 'Lot IVG 12 Analakely', '101', 'Antananarivo', '0340000001'),
    (2, 'Rabe Marie', 'Rue Rainandriamampandry 5', '102', 'Fianarantsoa', '0340000002'),
    (3, 'Rasoa Paul', 'Avenue de la Liberation 8', '103', 'Antsirabe', '0340000003'),
    (4, 'Ranaivo Alice', 'Lot II M 45 Andravoahangy', '104', 'Toamasina', '0340000004'),
    (5, 'Randria Michael', 'Rue Ravelojaona 23', '105', 'Mahajanga', '0340000005'),
    (6, 'Razafy Sarah', 'Quartier Tsaramasay', '106', 'Toliara', '0340000006'),
    (7, 'Andriamihaja Tojo', 'Rue Isaha 17', '107', 'Antsiranana', '0340000007'),
    (8, 'Rasolofo Hery', 'Rue Tanambao 9', '108', 'Morondava', '0340000008'),
    (9, 'Ravelo Lalao', 'Lot 301 Ambalapaisa', '109', 'Manakara', '0340000009'),
    (10, 'Rakotomalala Fanja', 'Rue Andrainjato 4', '110', 'Ambositra', '0340000010'),
    (11, 'Razanakoto Ony', 'Avenue Ambohimena 11', '111', 'Ambatolampy', '0340000011'),
    (12, 'Rabary Mamy', 'Rue Mahazoarivo 30', '112', 'Moramanga', '0340000012'),
    (13, 'Andrianaivo Naina', 'Boulevard Joffre 2', '113', 'Brickaville', '0340000013'),
    (14, 'Rakotondrabe Voahangy', 'Rue Tanambao V 14', '114', 'Vatomandry', '0340000014'),
    (15, 'Raharison Tiana', 'Rue Ambohimandroso 6', '115', 'Mahanoro', '0340000015'),
    (16, 'Ramanana Faly', 'Rue Mahabibo 21', '116', 'Ambatondrazaka', '0340000016'),
    (17, 'Rajaonarison Haja', 'Route Amborovy 3', '117', 'Ihosy', '0340000017'),
    (18, 'Randrianarisoa Mialy', 'Rue Tsararano 18', '118', 'Sambava', '0340000018'),
    (19, 'Rakotoarisoa Solo', 'Rue Betania 7', '119', 'Antalaha', '0340000019'),
    (20, 'Rasoanaivo Hanta', 'Avenue Mahavatse 26', '120', 'Maintirano', '0340000020'),
    (21, 'Ratsimbazafy Liva', 'Rue Tsiribihina 10', '121', 'Farafangana', '0340000021'),
    (22, 'Andrianasolo Fidy', 'Rue Centrale Ambanja 1', '122', 'Tsiroanomandidy', '0340000022'),
    (23, 'Razafindrakoto Lova', 'Rue Antsiranana Ville 15', '123', 'Miandrivazo', '0340000023'),
    (24, 'Rabemanana Aina', 'Rue Manakara Centre 22', '124', 'Betafo', '0340000024'),
    (25, 'Rakotovao Nirina', 'Rue Ambositra Centre 13', '125', 'Ranomafana', '0340000025');

INSERT INTO article (id_art, designation, prix_unit, qte_stock)
VALUES
    (1, 'Stylo', 3388.00, 17),
    (2, 'Cahier', 5276.00, 24),
    (3, 'Classeur', 7074.00, 31),
    (4, 'Agrafeuse', 8962.00, 38),
    (5, 'Calculatrice', 10760.00, 45),
    (6, 'Clavier', 12648.00, 52),
    (7, 'Souris', 14536.00, 59),
    (8, 'Ecran', 16334.00, 66),
    (9, 'Casque audio', 18222.00, 73),
    (10, 'Cable USB', 20020.00, 80),
    (11, 'Cle USB', 21908.00, 87),
    (12, 'Disque dur', 23796.00, 94),
    (13, 'Imprimante', 25594.00, 101),
    (14, 'Cartouche encre', 27482.00, 108),
    (15, 'Rame papier', 29280.00, 115),
    (16, 'Chaise', 31168.00, 122),
    (17, 'Bureau', 33056.00, 129),
    (18, 'Lampe', 34854.00, 136),
    (19, 'Ventilateur', 36742.00, 143),
    (20, 'Batterie', 38540.00, 150),
    (21, 'Chargeur', 40428.00, 157),
    (22, 'Routeur', 42226.00, 164),
    (23, 'Webcam', 44114.00, 171),
    (24, 'Haut-parleur', 46002.00, 178),
    (25, 'Sac a dos', 47800.00, 185);

INSERT INTO vendeur (id_vend, nom_vend, quantite, salaire)
VALUES
    (1, 'Andriamihaja Dina', 8, 422500.00),
    (2, 'Rasolomanana Toky', 16, 445000.00),
    (3, 'Ravaka Soa', 13, 467500.00),
    (4, 'Rakotonirina Elie', 21, 490000.00),
    (5, 'Rafalimanana Zo', 18, 512500.00),
    (6, 'Randriamampionona Tina', 26, 535000.00),
    (7, 'Razaiarimanana Koto', 23, 557500.00),
    (8, 'Rakotomahefa Lanto', 31, 580000.00),
    (9, 'Raveloarimanana Faniry', 28, 602500.00),
    (10, 'Rasamimanana Bema', 36, 625000.00),
    (11, 'Ratsimiala Hasina', 33, 647500.00),
    (12, 'Randrianjafy Mino', 41, 670000.00),
    (13, 'Rabenandrasana Feno', 49, 692500.00),
    (14, 'Ramaroson Dera', 46, 715000.00),
    (15, 'Rakotobe Lalaina', 54, 737500.00),
    (16, 'Razafindralambo Ando', 51, 760000.00),
    (17, 'Andrianantoandro Mbola', 59, 782500.00),
    (18, 'Rasoarimanana Vola', 56, 805000.00),
    (19, 'Rahariniaina Njaka', 64, 827500.00),
    (20, 'Rakotomavo Tsiky', 61, 850000.00),
    (21, 'Rajaonah Henintsoa', 69, 872500.00),
    (22, 'Ramiandrisoa Fitia', 66, 895000.00),
    (23, 'Randrianasolo Santatra', 74, 917500.00),
    (24, 'Rabeharisoa Nofy', 82, 940000.00),
    (25, 'Razanadrakoto Kanto', 79, 962500.00);

INSERT INTO commande (n_cde, id_cl, id_vend, date_cde)
VALUES
    (1, 4, 8, '2026-04-01'),
    (2, 7, 15, '2026-04-02'),
    (3, 10, 22, '2026-04-03'),
    (4, 13, 4, '2026-04-04'),
    (5, 16, 11, '2026-04-05'),
    (6, 19, 18, '2026-04-06'),
    (7, 22, 25, '2026-04-07'),
    (8, 25, 7, '2026-04-08'),
    (9, 3, 14, '2026-04-09'),
    (10, 6, 21, '2026-04-10'),
    (11, 9, 3, '2026-04-11'),
    (12, 12, 10, '2026-04-12'),
    (13, 15, 17, '2026-04-13'),
    (14, 18, 24, '2026-04-14'),
    (15, 21, 6, '2026-04-15'),
    (16, 24, 13, '2026-04-16'),
    (17, 2, 20, '2026-04-17'),
    (18, 5, 2, '2026-04-18'),
    (19, 8, 9, '2026-04-19'),
    (20, 11, 16, '2026-04-20'),
    (21, 14, 23, '2026-04-21'),
    (22, 17, 5, '2026-04-22'),
    (23, 20, 12, '2026-04-23'),
    (24, 23, 19, '2026-04-24'),
    (25, 1, 1, '2026-04-25');

INSERT INTO ligne_cde (n_cde, n_ligne, id_art, qte_cde)
VALUES
    (1, 1, 8, 5),
    (2, 1, 15, 9),
    (3, 1, 22, 13),
    (4, 1, 4, 17),
    (5, 1, 11, 21),
    (6, 1, 18, 25),
    (7, 1, 25, 4),
    (8, 1, 7, 8),
    (9, 1, 14, 12),
    (10, 1, 21, 16),
    (11, 1, 3, 20),
    (12, 1, 10, 24),
    (13, 1, 17, 3),
    (14, 1, 24, 7),
    (15, 1, 6, 11),
    (16, 1, 13, 15),
    (17, 1, 20, 19),
    (18, 1, 2, 23),
    (19, 1, 9, 2),
    (20, 1, 16, 6),
    (21, 1, 23, 10),
    (22, 1, 5, 14),
    (23, 1, 12, 18),
    (24, 1, 19, 22),
    (25, 1, 1, 1);

SELECT * FROM client;
SELECT * FROM article;
SELECT * FROM vendeur;
SELECT * FROM commande;
SELECT * FROM ligne_cde;

SELECT nom, ville, tel FROM client;
SELECT designation, prix_unit FROM article;
SELECT nom_vend, salaire FROM vendeur;
SELECT n_cde, id_cl, date_cde FROM commande;
SELECT n_cde, id_art, qte_cde FROM ligne_cde;

ALTER TABLE client ADD COLUMN email VARCHAR(50);
ALTER TABLE article MODIFY COLUMN designation VARCHAR(80);
ALTER TABLE vendeur ADD COLUMN date_embauche DATE;
ALTER TABLE commande ADD COLUMN statut_cde VARCHAR(20);
ALTER TABLE ligne_cde ADD COLUMN remise DECIMAL(5,2);

DESCRIBE client;
DESCRIBE article;
DESCRIBE vendeur;
DESCRIBE commande;
DESCRIBE ligne_cde;
