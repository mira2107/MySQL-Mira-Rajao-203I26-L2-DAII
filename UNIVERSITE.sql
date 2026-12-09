CREATE DATABASE universite;
USE universite;

CREATE TABLE faculte (
    nom_fac VARCHAR(30) PRIMARY KEY,
    localite VARCHAR(30) NOT NULL,
    recteur VARCHAR(50) NOT NULL
);

CREATE TABLE etudiant (
    nom_etud VARCHAR(50) PRIMARY KEY,
    age_etud INTEGER NOT NULL,
    ville VARCHAR(30) NOT NULL
);

CREATE TABLE enseignant (
    nom_ens VARCHAR(50) PRIMARY KEY,
    age_ens INTEGER NOT NULL,
    nom_fac VARCHAR(30) NOT NULL,
    grade VARCHAR(30) NOT NULL,
    salaire DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (nom_fac) REFERENCES faculte (nom_fac)
);

CREATE TABLE affectation (
    nom_et VARCHAR(50) PRIMARY KEY,
    groupe VARCHAR(10) NOT NULL,
    FOREIGN KEY (nom_et) REFERENCES etudiant (nom_etud)
);

CREATE TABLE emploi_temps (
    nom_ens VARCHAR(50),
    groupe VARCHAR(10),
    matiere VARCHAR(40) NOT NULL,
    salle VARCHAR(10) NOT NULL,
    jour VARCHAR(10),
    heure TIME,
    activite_pedag VARCHAR(20) NOT NULL,
    PRIMARY KEY (nom_ens, jour, heure),
    FOREIGN KEY (nom_ens) REFERENCES enseignant (nom_ens)
);

DESCRIBE faculte;
DESCRIBE etudiant;
DESCRIBE enseignant;
DESCRIBE affectation;
DESCRIBE emploi_temps;

INSERT INTO faculte (nom_fac, localite, recteur)
VALUES
    ('Droit', 'Mahajanga', 'Pr Rakotonirina'),
    ('Medecine', 'Toliara', 'Dr Razafimahefa'),
    ('Sciences', 'Antsiranana', 'Dr Andriambololona'),
    ('Lettres', 'Morondava', 'Pr Rabemananjara'),
    ('Economie', 'Manakara', 'Dr Ratsimandresy'),
    ('Gestion', 'Ambositra', 'Dr Rafanomezana'),
    ('Informatique', 'Ambatolampy', 'Pr Razanamparany'),
    ('Agronomie', 'Moramanga', 'Dr Rakotoniaina'),
    ('Pharmacie', 'Brickaville', 'Dr Ramanantsoa'),
    ('Odontologie', 'Vatomandry', 'Pr Rajoelina'),
    ('Architecture', 'Mahanoro', 'Dr Randriamanantena'),
    ('Geologie', 'Ambatondrazaka', 'Dr Rasolondraibe'),
    ('Biologie', 'Ihosy', 'Pr Rakotomanga'),
    ('Chimie', 'Sambava', 'Dr Andrianjafy'),
    ('Physique', 'Antalaha', 'Dr Ravaoarisoa'),
    ('Mathematiques', 'Maintirano', 'Pr Raharimanana'),
    ('Histoire', 'Farafangana', 'Dr Rasamoely'),
    ('Geographie', 'Tsiroanomandidy', 'Dr Razafindrabe'),
    ('Philosophie', 'Miandrivazo', 'Pr Andriantsoa'),
    ('Sociologie', 'Betafo', 'Pr Andriamampianina'),
    ('Psychologie', 'Ranomafana', 'Dr Rakotozafy'),
    ('Langues', 'Antananarivo', 'Dr Rasolonjatovo'),
    ('Theologie', 'Fianarantsoa', 'Pr Ramarosaona'),
    ('Veterinaire', 'Antsirabe', 'Dr Randrianasolo'),
    ('Tourisme', 'Toamasina', 'Dr Raveloson');

INSERT INTO etudiant (nom_etud, age_etud, ville)
VALUES
    ('Rakoto Jean', 19, 'Antananarivo'),
    ('Rabe Marie', 20, 'Fianarantsoa'),
    ('Rasoa Paul', 21, 'Antsirabe'),
    ('Ranaivo Alice', 22, 'Toamasina'),
    ('Randria Michael', 23, 'Mahajanga'),
    ('Razafy Sarah', 24, 'Toliara'),
    ('Andriamihaja Tojo', 25, 'Antsiranana'),
    ('Rasolofo Hery', 26, 'Morondava'),
    ('Ravelo Lalao', 18, 'Manakara'),
    ('Rakotomalala Fanja', 19, 'Ambositra'),
    ('Razanakoto Ony', 20, 'Ambatolampy'),
    ('Rabary Mamy', 21, 'Moramanga'),
    ('Andrianaivo Naina', 22, 'Brickaville'),
    ('Rakotondrabe Voahangy', 23, 'Vatomandry'),
    ('Raharison Tiana', 24, 'Mahanoro'),
    ('Ramanana Faly', 25, 'Ambatondrazaka'),
    ('Rajaonarison Haja', 26, 'Ihosy'),
    ('Randrianarisoa Mialy', 18, 'Sambava'),
    ('Rakotoarisoa Solo', 19, 'Antalaha'),
    ('Rasoanaivo Hanta', 20, 'Maintirano'),
    ('Ratsimbazafy Liva', 21, 'Farafangana'),
    ('Andrianasolo Fidy', 22, 'Tsiroanomandidy'),
    ('Razafindrakoto Lova', 23, 'Miandrivazo'),
    ('Rabemanana Aina', 24, 'Betafo'),
    ('Rakotovao Nirina', 25, 'Ranomafana');

INSERT INTO enseignant (nom_ens, age_ens, nom_fac, grade, salaire)
VALUES
    ('Pr Andriamampianina', 31, 'Droit', 'Assistant', 935000.00),
    ('Dr Rakotozafy', 32, 'Medecine', 'Maitre de conferences', 970000.00),
    ('Dr Rasolonjatovo', 33, 'Sciences', 'Professeur', 1005000.00),
    ('Pr Ramarosaona', 34, 'Lettres', 'Professeur titulaire', 1040000.00),
    ('Dr Randrianasolo', 35, 'Economie', 'Assistant', 1075000.00),
    ('Dr Raveloson', 36, 'Gestion', 'Maitre de conferences', 1110000.00),
    ('Pr Rakotonirina', 37, 'Informatique', 'Professeur', 1145000.00),
    ('Dr Razafimahefa', 38, 'Agronomie', 'Professeur titulaire', 1180000.00),
    ('Dr Andriambololona', 39, 'Pharmacie', 'Assistant', 1215000.00),
    ('Pr Rabemananjara', 40, 'Odontologie', 'Maitre de conferences', 1250000.00),
    ('Dr Ratsimandresy', 41, 'Architecture', 'Professeur', 1285000.00),
    ('Dr Rafanomezana', 42, 'Geologie', 'Professeur titulaire', 1320000.00),
    ('Pr Razanamparany', 43, 'Biologie', 'Assistant', 1355000.00),
    ('Dr Rakotoniaina', 44, 'Chimie', 'Maitre de conferences', 1390000.00),
    ('Dr Ramanantsoa', 45, 'Physique', 'Professeur', 1425000.00),
    ('Pr Rajoelina', 46, 'Mathematiques', 'Professeur titulaire', 1460000.00),
    ('Dr Randriamanantena', 47, 'Histoire', 'Assistant', 1495000.00),
    ('Dr Rasolondraibe', 48, 'Geographie', 'Maitre de conferences', 1530000.00),
    ('Pr Rakotomanga', 49, 'Philosophie', 'Professeur', 1565000.00),
    ('Dr Andrianjafy', 50, 'Sociologie', 'Professeur titulaire', 1600000.00),
    ('Dr Ravaoarisoa', 51, 'Psychologie', 'Assistant', 1635000.00),
    ('Pr Raharimanana', 52, 'Langues', 'Maitre de conferences', 1670000.00),
    ('Dr Rasamoely', 53, 'Theologie', 'Professeur', 1705000.00),
    ('Dr Razafindrabe', 54, 'Veterinaire', 'Professeur titulaire', 1740000.00),
    ('Pr Andriantsoa', 55, 'Tourisme', 'Assistant', 1775000.00);

INSERT INTO affectation (nom_et, groupe)
VALUES
    ('Rakoto Jean', 'G1'),
    ('Rabe Marie', 'G2'),
    ('Rasoa Paul', 'G3'),
    ('Ranaivo Alice', 'G4'),
    ('Randria Michael', 'G5'),
    ('Razafy Sarah', 'G1'),
    ('Andriamihaja Tojo', 'G2'),
    ('Rasolofo Hery', 'G3'),
    ('Ravelo Lalao', 'G4'),
    ('Rakotomalala Fanja', 'G5'),
    ('Razanakoto Ony', 'G1'),
    ('Rabary Mamy', 'G2'),
    ('Andrianaivo Naina', 'G3'),
    ('Rakotondrabe Voahangy', 'G4'),
    ('Raharison Tiana', 'G5'),
    ('Ramanana Faly', 'G1'),
    ('Rajaonarison Haja', 'G2'),
    ('Randrianarisoa Mialy', 'G3'),
    ('Rakotoarisoa Solo', 'G4'),
    ('Rasoanaivo Hanta', 'G5'),
    ('Ratsimbazafy Liva', 'G1'),
    ('Andrianasolo Fidy', 'G2'),
    ('Razafindrakoto Lova', 'G3'),
    ('Rabemanana Aina', 'G4'),
    ('Rakotovao Nirina', 'G5');

INSERT INTO emploi_temps (nom_ens, groupe, matiere, salle, jour, heure,
    activite_pedag)
VALUES
    ('Pr Andriamampianina', 'G1', 'Algebre', 'S101', 'Lundi', '08:00:00', 'Cours'),
    ('Dr Rakotozafy', 'G2', 'Analyse', 'S102', 'Mardi', '10:00:00', 'TD'),
    ('Dr Rasolonjatovo', 'G3', 'Algorithmique', 'S103', 'Mercredi', '14:00:00', 'TP'),
    ('Pr Ramarosaona', 'G4', 'Bases de donnees', 'S104', 'Jeudi', '16:00:00', 'Cours'),
    ('Dr Randrianasolo', 'G5', 'Reseaux', 'S105', 'Vendredi', '08:00:00', 'TD'),
    ('Dr Raveloson', 'G1', 'Anatomie', 'S106', 'Samedi', '10:00:00', 'TP'),
    ('Pr Rakotonirina', 'G2', 'Physiologie', 'S107', 'Lundi', '14:00:00', 'Cours'),
    ('Dr Razafimahefa', 'G3', 'Droit civil', 'S108', 'Mardi', '16:00:00', 'TD'),
    ('Dr Andriambololona', 'G4', 'Droit penal', 'S109', 'Mercredi', '08:00:00', 'TP'),
    ('Pr Rabemananjara', 'G5', 'Microeconomie', 'S110', 'Jeudi', '10:00:00', 'Cours'),
    ('Dr Ratsimandresy', 'G1', 'Macroeconomie', 'S111', 'Vendredi', '14:00:00', 'TD'),
    ('Dr Rafanomezana', 'G2', 'Comptabilite', 'S112', 'Samedi', '16:00:00', 'TP'),
    ('Pr Razanamparany', 'G3', 'Statistiques', 'S113', 'Lundi', '08:00:00', 'Cours'),
    ('Dr Rakotoniaina', 'G4', 'Chimie organique', 'S114', 'Mardi', '10:00:00', 'TD'),
    ('Dr Ramanantsoa', 'G5', 'Mecanique', 'S115', 'Mercredi', '14:00:00', 'TP'),
    ('Pr Rajoelina', 'G1', 'Optique', 'S116', 'Jeudi', '16:00:00', 'Cours'),
    ('Dr Randriamanantena', 'G2', 'Geologie generale', 'S117', 'Vendredi', '08:00:00', 'TD'),
    ('Dr Rasolondraibe', 'G3', 'Botanique', 'S118', 'Samedi', '10:00:00', 'TP'),
    ('Pr Rakotomanga', 'G4', 'Histoire de Madagascar', 'S119', 'Lundi', '14:00:00', 'Cours'),
    ('Dr Andrianjafy', 'G5', 'Geographie physique', 'S120', 'Mardi', '16:00:00', 'TD'),
    ('Dr Ravaoarisoa', 'G1', 'Philosophie morale', 'S121', 'Mercredi', '08:00:00', 'TP'),
    ('Pr Raharimanana', 'G2', 'Sociologie rurale', 'S122', 'Jeudi', '10:00:00', 'Cours'),
    ('Dr Rasamoely', 'G3', 'Psychologie sociale', 'S123', 'Vendredi', '14:00:00', 'TD'),
    ('Dr Razafindrabe', 'G4', 'Anglais', 'S124', 'Samedi', '16:00:00', 'TP'),
    ('Pr Andriantsoa', 'G5', 'Pedologie', 'S125', 'Lundi', '08:00:00', 'Cours');

SELECT * FROM faculte;
SELECT * FROM etudiant;
SELECT * FROM enseignant;
SELECT * FROM affectation;
SELECT * FROM emploi_temps;

SELECT nom_fac, localite FROM faculte;
SELECT nom_etud, age_etud FROM etudiant;
SELECT nom_ens, grade, salaire FROM enseignant;
SELECT nom_et, groupe FROM affectation;
SELECT nom_ens, matiere, salle FROM emploi_temps;

ALTER TABLE faculte MODIFY COLUMN localite VARCHAR(50);
ALTER TABLE etudiant ADD COLUMN email_etud VARCHAR(50);
ALTER TABLE enseignant ADD COLUMN telephone VARCHAR(16);
ALTER TABLE affectation ADD COLUMN annee_univ VARCHAR(9);
ALTER TABLE emploi_temps ADD COLUMN duree INTEGER;

DESCRIBE faculte;
DESCRIBE etudiant;
DESCRIBE enseignant;
DESCRIBE affectation;
DESCRIBE emploi_temps;
