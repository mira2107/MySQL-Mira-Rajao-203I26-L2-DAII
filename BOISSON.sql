CREATE DATABASE gestion_boissons;
USE gestion_boissons;

CREATE TABLE boisson (
    n_bois INTEGER PRIMARY KEY,
    origine VARCHAR(30) NOT NULL,
    date_fab DATE NOT NULL,
    concentration DECIMAL(4,1) NOT NULL
);

CREATE TABLE buveur (
    n_buv INTEGER PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    adresse VARCHAR(80) NOT NULL
);

CREATE TABLE bus (
    n_buv INTEGER,
    n_bois INTEGER,
    quantite INTEGER NOT NULL,
    PRIMARY KEY (n_buv, n_bois),
    FOREIGN KEY (n_buv) REFERENCES buveur (n_buv),
    FOREIGN KEY (n_bois) REFERENCES boisson (n_bois)
);

DESCRIBE boisson;
DESCRIBE buveur;
DESCRIBE bus;

INSERT INTO boisson (n_bois, origine, date_fab, concentration)
VALUES
    (1, 'Madagascar', '2025-01-01', 4.0),
    (2, 'France', '2025-02-02', 5.5),
    (3, 'Italie', '2025-03-03', 7.0),
    (4, 'Espagne', '2025-04-04', 8.5),
    (5, 'Portugal', '2025-05-05', 10.0),
    (6, 'Allemagne', '2025-06-06', 11.5),
    (7, 'Belgique', '2025-07-07', 13.0),
    (8, 'Irlande', '2025-08-08', 14.5),
    (9, 'Ecosse', '2025-09-09', 16.0),
    (10, 'Mexique', '2025-10-10', 17.5),
    (11, 'Russie', '2025-11-11', 19.0),
    (12, 'Pologne', '2025-12-12', 20.5),
    (13, 'Japon', '2025-01-13', 22.0),
    (14, 'Perou', '2025-02-14', 23.5),
    (15, 'Chili', '2025-03-15', 25.0),
    (16, 'Argentine', '2025-04-16', 26.5),
    (17, 'Bresil', '2025-05-17', 28.0),
    (18, 'Afrique du Sud', '2025-06-18', 29.5),
    (19, 'Maurice', '2025-07-19', 31.0),
    (20, 'Reunion', '2025-08-20', 32.5),
    (21, 'Grece', '2025-09-21', 34.0),
    (22, 'Autriche', '2025-10-22', 35.5),
    (23, 'Suisse', '2025-11-23', 37.0),
    (24, 'Canada', '2025-12-24', 38.5),
    (25, 'Jamaique', '2025-01-25', 40.0);

INSERT INTO buveur (n_buv, nom, adresse)
VALUES
    (1, 'Rakoto Jean', 'Analakely, Antananarivo'),
    (2, 'Rabe Marie', 'Isoraka, Antananarivo'),
    (3, 'Rasoa Paul', 'Ambohijatovo, Antananarivo'),
    (4, 'Ranaivo Alice', 'Andravoahangy, Antananarivo'),
    (5, 'Randria Michael', 'Ankadifotsy, Antananarivo'),
    (6, 'Razafy Sarah', 'Tsaramasay, Fianarantsoa'),
    (7, 'Andriamihaja Tojo', 'Isaha, Fianarantsoa'),
    (8, 'Rasolofo Hery', 'Tanambao, Fianarantsoa'),
    (9, 'Ravelo Lalao', 'Ambalapaisa, Fianarantsoa'),
    (10, 'Rakotomalala Fanja', 'Andrainjato, Fianarantsoa'),
    (11, 'Razanakoto Ony', 'Ambohimena, Antsirabe'),
    (12, 'Rabary Mamy', 'Mahazoarivo, Antsirabe'),
    (13, 'Andrianaivo Naina', 'Ampasambazaha, Toamasina'),
    (14, 'Rakotondrabe Voahangy', 'Tanambao V, Toamasina'),
    (15, 'Raharison Tiana', 'Ambohimandroso, Toamasina'),
    (16, 'Ramanana Faly', 'Mahabibo, Mahajanga'),
    (17, 'Rajaonarison Haja', 'Amborovy, Mahajanga'),
    (18, 'Randrianarisoa Mialy', 'Tsararano, Mahajanga'),
    (19, 'Rakotoarisoa Solo', 'Betania, Toliara'),
    (20, 'Rasoanaivo Hanta', 'Mahavatse, Toliara'),
    (21, 'Ratsimbazafy Liva', 'Tsiribihina, Morondava'),
    (22, 'Andrianasolo Fidy', 'Ambanja Centre, Ambanja'),
    (23, 'Razafindrakoto Lova', 'Antsiranana Ville, Antsiranana'),
    (24, 'Rabemanana Aina', 'Manakara Centre, Manakara'),
    (25, 'Rakotovao Nirina', 'Ambositra Centre, Ambositra');

INSERT INTO bus (n_buv, n_bois, quantite)
VALUES
    (1, 8, 5),
    (2, 15, 9),
    (3, 22, 13),
    (4, 4, 17),
    (5, 11, 21),
    (6, 18, 25),
    (7, 25, 4),
    (8, 7, 8),
    (9, 14, 12),
    (10, 21, 16),
    (11, 3, 20),
    (12, 10, 24),
    (13, 17, 3),
    (14, 24, 7),
    (15, 6, 11),
    (16, 13, 15),
    (17, 20, 19),
    (18, 2, 23),
    (19, 9, 2),
    (20, 16, 6),
    (21, 23, 10),
    (22, 5, 14),
    (23, 12, 18),
    (24, 19, 22),
    (25, 1, 1);

SELECT * FROM boisson;
SELECT * FROM buveur;
SELECT * FROM bus;

SELECT origine, concentration FROM boisson;
SELECT nom, adresse FROM buveur;
SELECT n_buv, n_bois, quantite FROM bus;

ALTER TABLE boisson ADD COLUMN nom_bois VARCHAR(50);
ALTER TABLE buveur MODIFY COLUMN adresse VARCHAR(100);
ALTER TABLE bus ADD COLUMN date_conso DATE;

DESCRIBE boisson;
DESCRIBE buveur;
DESCRIBE bus;
