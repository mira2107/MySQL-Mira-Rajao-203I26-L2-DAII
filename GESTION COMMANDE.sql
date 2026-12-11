CREATE DATABASE gestion_commande
USE gestion_commandes;

CREATE TABLE fournisseur (
    n_four INTEGER PRIMARY KEY,
    nom_four VARCHAR(30) NOT NULL,
    adresse_four VARCHAR(50) NOT NULL
);

CREATE TABLE client (
    n_cl INTEGER PRIMARY KEY,
    nom_cl VARCHAR(30) NOT NULL,
    adresse_cl VARCHAR(50) NOT NULL
);

CREATE TABLE article (
    n_art INTEGER PRIMARY KEY,
    nom_art VARCHAR(30) NOT NULL,
    prix_achat_art DECIMAL(10,2) NOT NULL,
    prix_vente_art DECIMAL(10,2) NOT NULL,
    poids_art DECIMAL(6,2),
    coul_art VARCHAR(20)
);

CREATE TABLE commande (
    n_cde INTEGER PRIMARY KEY,
    date_cde DATE NOT NULL,
    n_cli INTEGER,
    n_four INTEGER,
    FOREIGN KEY (n_cl) REFERENCES client (n_cl)
    FOREIGN KEY (n_four) REFERENCES fournisseur (n_four)
);

CREATE TABLE ligne_cde (
    n_ligne INTEGER PRIMARY KEY,
    n_cde INTEGER PRIMARY KEY,
    n_art INTEGER,
    qte_cde INTEGER NOT NULL,
    FOREIGN KEY (n_cde) REFERENCES commande (n_cde),
    FOREIGN KEY (n_art) REFERENCES article (n_art)
);

PRAGMA table_info(fournisseur);
PRAGMA table_info(client);
PRAGMA table_info(article);
PRAGMA table_info(commande);
PRAGMA table_info(ligne_cde);

INSERT INTO fournisseur (n_four, nom_four, adresse_four)
VALUES(301, 'Madagascar Fournitures', 'Lot II A 12 Antananarivo'),
    (302, 'Tana Distribution', 'Rue Rainandriamampandry Antananarivo'),
    (303, 'Fianara Import', 'Zone Tanambao Fianarantsoa'),
    (304, 'Antsirabe Commerce', 'Avenue Independance Antsirabe'),
    (305, 'Toamasina Logistique', 'Boulevard Joffre Toamasina'),
    (306, 'Mahajanga Negoce', 'Rue Philibert Tsiranana Mahajanga'),
    (307, 'Toliara Services', 'Route Nationale 7 Toliara'),
    (308, 'Antsiranana Trading', 'Rue Colbert Antsiranana'),
    (309, 'Morondava Supply', 'Rue du Port Morondava'),
    (310, 'Ambositra Materiel', 'Quartier Mahamanina Ambositra'),
    (311, 'Manakara Equipement', 'Rue Principale Manakara'),
    (312, 'Ambanja Grossiste', 'Route Ambilobe Ambanja'),
    (313, 'Sambava Papeterie', 'Avenue Centrale Sambava'),
    (314, 'Farafangana Tech', 'Quartier Gare Farafangana'),
    (315, 'Moramanga Bureau', 'Route Nationale 2 Moramanga'),
    (316, 'Ihosy Depot', 'Marche Central Ihosy'),
    (317, 'Maintirano Stock', 'Rue du Marche Maintirano'),
    (318, 'Antalaha Import', 'Boulevard du Littoral Antalaha'),
    (319, 'Tsiroanomandidy Pro', 'Route Nationale 4 Tsiroanomandidy'),
    (320, 'Vohemar Global', 'Rue de la Mairie Vohemar'),
    (321, 'Fort-Dauphin Negoce', 'Rue des Colons Fort-Dauphin'),
    (322, 'Miandrivazo Fournitures', 'Route Nationale 1 Miandrivazo'),
    (323, 'Ambatolampy Distribution', 'Place du Marche Ambatolampy'),
    (324, 'Betafo Commerce', 'Rue du Centre Betafo'),
    (325, 'Ranomafana Services', 'Route Ifanadiana Ranomafana');

INSERT INTO client (n_cl, nom_cl, adresse_cl)
VALUES(1, 'Rakoto Jean', 'Analakely, Antananarivo'),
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

INSERT INTO article (n_art, nom_art, prix_achat_art, prix_vente_art, poids_art, coul_art)
VALUES(1, 'Stylo', 3387.00, 4401.00, 0.22, 'rouge'),
    (2, 'Cahier', 5274.00, 6852.00, 0.39, 'bleu'),
    (3, 'Classeur', 7071.00, 9203.00, 0.56, 'vert'),
    (4, 'Agrafeuse', 8958.00, 11654.00, 0.73, 'jaune'),
    (5, 'Calculatrice', 10755.00, 14005.00, 0.90, 'noir'),
    (6, 'Clavier', 12642.00, 16456.00, 1.07, 'blanc'),
    (7, 'Souris', 14529.00, 18907.00, 1.24, 'gris'),
    (8, 'Ecran', 16326.00, 21208.00, 1.41, 'orange'),
    (9, 'Casque audio', 18213.00, 23709.00, 1.58, 'violet'),
    (10, 'Cable USB', 20010.00, 26010.00, 1.75, 'rose'),
    (11, 'Cle USB', 21897.00, 28461.00, 1.92, 'marron'),
    (12, 'Disque dur', 23784.00, 30912.00, 2.09, 'beige'),
    (13, 'Imprimante', 25581.00, 33263.00, 2.26, 'turquoise'),
    (14, 'Cartouche encre', 27468.00, 35714.00, 2.43, 'bordeaux'),
    (15, 'Rame papier', 29265.00, 38065.00, 2.60, 'argent'),
    (16, 'Chaise', 31152.00, 40516.00, 2.77, 'dore'),
    (17, 'Bureau', 33039.00, 42967.00, 2.94, 'ivoire'),
    (18, 'Lampe', 34836.00, 45318.00, 3.11, 'cyan'),
    (19, 'Ventilateur', 36723.00, 47769.00, 3.28, 'magenta'),
    (20, 'Batterie', 38520.00, 50120.00, 3.45, 'indigo'),
    (21, 'Chargeur', 40407.00, 52571.00, 3.62, 'kaki'),
    (22, 'Routeur', 42204.00, 54872.00, 3.79, 'saumon'),
    (23, 'Webcam', 44091.00, 57323.00, 3.96, 'lavande'),
    (24, 'Haut-parleur', 45978.00, 59774.00, 4.13, 'corail'),
    (25, 'Sac a dos', 47775.00, 62125.00, 4.30, 'olive');

INSERT INTO commande (n_cde, n_cl, date_cde, n_four)
VALUES(1, 4, '2026-02-01', 301),
    (2, 7, '2026-02-02', 302),
    (3, 10, '2026-02-03', 303),
    (4, 13, '2026-02-04', 304),
    (5, 16, '2026-02-05', 305),
    (6, 19, '2026-02-06', 306),
    (7, 22, '2026-02-07', 307),
    (8, 25, '2026-02-08', 308),
    (9, 3, '2026-02-09', 309),
    (10, 6, '2026-02-10', 310),
    (11, 9, '2026-02-11', 311),
    (12, 12, '2026-02-12', 312),
    (13, 15, '2026-02-13', 313),
    (14, 18, '2026-02-14', 314),
    (15, 21, '2026-02-15', 315),
    (16, 24, '2026-02-16', 316),
    (17, 2, '2026-02-17', 317),
    (18, 5, '2026-02-18', 318),
    (19, 8, '2026-02-19', 319),
    (20, 11, '2026-02-20', 320),
    (21, 14, '2026-02-21', 321),
    (22, 17, '2026-02-22', 322),
    (23, 20, '2026-02-23', 323),
    (24, 23, '2026-02-24', 324),
    (25, 1, '2026-02-25', 325);

INSERT INTO ligne_cde (n_cde, n_ligne, n_art, qte_cde)
VALUES(1, 1, 8, 5),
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

SELECT * FROM fournisseur;
SELECT * FROM client;
SELECT * FROM article;
SELECT * FROM commande;
SELECT * FROM ligne_cde;

SELECT nom_four, adresse_four FROM fournisseur;
SELECT nom_cl, adresse_cl FROM client;
SELECT nom_art, prix_vente_art, coul_art FROM article;
SELECT n_cde, date_cde, n_four FROM commande;
SELECT n_cde, n_art, qte_cde FROM ligne_cde;

ALTER TABLE fournisseur ADD COLUMN email_four VARCHAR(50);
ALTER TABLE client ADD COLUMN email_cl VARCHAR(50);
ALTER TABLE article MODIFY COLUMN coul_art VARCHAR(30);
ALTER TABLE commande ADD COLUMN statut_cde VARCHAR(20);
ALTER TABLE ligne_cde ADD COLUMN remise_ligne DECIMAL(5,2);

PRAGMA table_info(fournisseur);
PRAGMA table_info(client);
PRAGMA table_info(article);
PRAGMA table_info(commande);
PRAGMA table_info(ligne_cde);