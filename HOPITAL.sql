CREATE DATABASE HOPITAL;
USE HOPITAL;

CREATE TABLE MALADE (
    code_mal INTEGER PRIMARY KEY,
    nom      VARCHAR(30) NOT NULL,
    prenom   VARCHAR(30) NOT NULL,
    adresse  VARCHAR(30) NOT NULL,
    tel      VARCHAR(16) NOT NULL
);

CREATE TABLE CHIRUNG (
    code_ch    INTEGER PRIMARY KEY,
    nom        VARCHAR(20) NOT NULL,
    specialite VARCHAR(20) NOT NULL
);

CREATE TABLE OCCUPE (
    code_mal INTEGER NOT NULL,
    code_ch  INTEGER NOT NULL,
    date_deb DATE    NOT NULL,
    date_fin DATE,
    num_lit  INTEGER,
    PRIMARY KEY (code_mal, code_ch, date_deb),
    FOREIGN KEY (code_mal) REFERENCES MALADE(code_mal),
    FOREIGN KEY (code_ch)  REFERENCES CHIRUNG(code_ch)
);

CREATE TABLE OPERE (
    code_mal INTEGER NOT NULL,
    code_ch  INTEGER NOT NULL,
    date_op  DATE    NOT NULL,
    nature   VARCHAR(20) NOT NULL,
    heure    TIME,
    PRIMARY KEY (code_mal, code_ch, date_op),
    FOREIGN KEY (code_mal) REFERENCES MALADE(code_mal),
    FOREIGN KEY (code_ch)  REFERENCES CHIRUNG(code_ch)
);


DESCRIBE MALADE;
DESCRIBE CHIRUNG;
DESCRIBE OCCUPE;
DESCRIBE OPERE;


INSERT INTO MALADE (code_mal, nom, prenom, adresse, tel)
VALUES(1, 'RAKOTO', 'Jean', 'Tana', '0340000001'),
(2, 'RABE', 'Marie', 'Fianara', '0340000002'),
(3, 'RASOA', 'Paul', 'Antsira', '0340000003'),
(4, 'RANAIVO', 'Alice', 'Tamata', '0340000004'),
(5, 'RANDRIA', 'Michael', 'Majue', '0340000005'),
(6, 'RAZAFY', 'Sarah', 'Tulear', '0340000006'),
(7, 'RAKOTO', 'Jean', 'Tana', '0340000001'),
(8, 'RABE', 'Marie', 'Fianara', '0340000002'),
(9, 'RASOA', 'Paul', 'Antsira', '0340000003'),
(10, 'RANAIVO', 'Alice', 'Tamata', '0340000004'),
(11, 'RANDRIA', 'Michael', 'Majue', '0340000005'),
(12, 'RAZAFY', 'Sarah', 'Tulear', '0340000006'),
(13, 'RAKOTO', 'Jean', 'Tana', '0340000001'),
(14, 'RABE', 'Marie', 'Fianara', '0340000002'),
(15, 'RASOA', 'Paul', 'Antsira', '0340000003'),
(16, 'RANAIVO', 'Alice', 'Tamata', '0340000004'),
(17, 'RANDRIA', 'Michael', 'Majue', '0340000005'),
(18, 'RAZAFY', 'Sarah', 'Tulear', '0340000006'),
(19, 'RAKOTO', 'Jean', 'Tana', '0340000001'),
(20, 'RABE', 'Marie', 'Fianara', '0340000002'),
(21, 'RASOA', 'Paul', 'Antsira', '0340000003'),
(22, 'RANAIVO', 'Alice', 'Tamata', '0340000004'),
(23, 'RANDRIA', 'Michael', 'Majue', '0340000005'),
(24, 'RAZAFY', 'Sarah', 'Tulear', '0340000006'),
(25, 'RAKOTO', 'Jean', 'Tana', '0340000001');

INSERT INTO CHIRUNG (code_ch, nom, specialite)
VALUES(1, 'ANDRIAMBOLOLONA', 'Chirurgie generale'),
(2, 'RAKOTOARISOA', 'Cardiologie'),
(3, 'RABEMANANJARA', 'Neurochirurgie'),
(4, 'RASOLO', 'Orthopedie'),
(5, 'RAVELOSON', 'Chirurgie digestive'),
(6, 'RAZAFINDRAKOTO', 'Urologie'),
(7, 'RAKOTOVAO', 'Gynecologie'),
(8, 'RABARY', 'Ophtalmologie'),
(9, 'RANAIVO', 'ORL'),
(10, 'RAKOTOMALALA', 'Chirurgie generale'),
(11, 'RASOAMANANA', 'Cardiologie'),
(12, 'RANDRIAMBOLOLONA', 'Orthopedie'),
(13, 'RAZANAKOTO', 'Urologie'),
(14, 'RABENIRINA', 'Neurochirurgie'),
(15, 'RAKOTOBE', 'Gynecologie'),
(16, 'RABEZARA', 'Chirurgie digestive'),
(17, 'RASAMOELINA', 'Ophtalmologie'),
(18, 'RABEARISOA', 'ORL'),
(19, 'RAKOTONIAINA', 'Chirurgie generale'),
(20, 'RABEMANANJARA', 'Cardiologie'),
(21, 'RAZAFY', 'Orthopedie'),
(22, 'RAVELO', 'Urologie'),
(23, 'RAKOTO', 'Gynecologie'),
(24, 'RABERANTO', 'Neurochirurgie'),
(25, 'ANDRIANAIVO', 'Chirurgie digestive');

INSERT INTO OCCUPE (code_mal, code_ch, date_deb, date_fin, num_lit)
VALUES(1, 1, '2026-01-01', '2026-01-05', 101),
(2, 2, '2026-01-02', '2026-01-06', 102),
(3, 3, '2026-01-03', '2026-01-08', 103),
(4, 4, '2026-01-04', '2026-01-09', 104),
(5, 5, '2026-01-05', '2026-01-10', 105),
(6, 6, '2026-01-06', '2026-01-11', 106),
(7, 7, '2026-01-07', '2026-01-12', 107),
(8, 8, '2026-01-08', '2026-01-13', 108),
(9, 9, '2026-01-09', '2026-01-14', 109),
(10, 10, '2026-01-10', '2026-01-15', 110),
(11, 11, '2026-01-11', '2026-01-16', 111),
(12, 12, '2026-01-12', '2026-01-17', 112),
(13, 13, '2026-01-13', '2026-01-18', 113),
(14, 14, '2026-01-14', '2026-01-19', 114),
(15, 15, '2026-01-15', '2026-01-20', 115),
(16, 16, '2026-01-16', '2026-01-21', 116),
(17, 17, '2026-01-17', '2026-01-22', 117),
(18, 18, '2026-01-18', '2026-01-23', 118),
(19, 19, '2026-01-19', '2026-01-24', 119),
(20, 20, '2026-01-20', '2026-01-25', 120),
(21, 21, '2026-01-21', '2026-01-26', 121),
(22, 22, '2026-01-22', '2026-01-27', 122),
(23, 23, '2026-01-23', '2026-01-28', 123),
(24, 24, '2026-01-24', '2026-01-29', 124),
(25, 25, '2026-01-25', '2026-01-30', 125);

INSERT INTO OPERE (code_mal, code_ch, date_op, nature, heure)
VALUES(1, 1, '2026-01-02', 'Appendicectomie', '08:00'),
(2, 2, '2026-01-03', 'Chirurgie cardiaque', '09:00'),
(3, 3, '2026-01-04', 'Neurochirurgie', '10:00'),
(4, 4, '2026-01-05', 'Fracture', '11:00'),
(5, 5, '2026-01-06', 'Chirurgie digestive', '08:30'),
(6, 6, '2026-01-07', 'Urologie', '09:30'),
(7, 7, '2026-01-08', 'Cesarienne', '10:30'),
(8, 8, '2026-01-09', 'Cataracte', '11:30'),
(9, 9, '2026-01-10', 'Amygdalectomie', '08:00'),
(10, 10, '2026-01-11', 'Appendicectomie', '09:00'),
(11, 11, '2026-01-12', 'Chirurgie cardiaque', '10:00'),
(12, 12, '2026-01-13', 'Fracture', '11:00'),
(13, 13, '2026-01-14', 'Urologie', '08:30'),
(14, 14, '2026-01-15', 'Neurochirurgie', '09:30'),
(15, 15, '2026-01-16', 'Cesarienne', '10:30'),
(16, 16, '2026-01-17', 'Chirurgie digestive', '11:30'),
(17, 17, '2026-01-18', 'Cataracte', '08:00'),
(18, 18, '2026-01-19', 'Amygdalectomie', '09:00'),
(19, 19, '2026-01-20', 'Appendicectomie', '10:00'),
(20, 20, '2026-01-21', 'Chirurgie cardiaque', '11:00'),
(21, 21, '2026-01-22', 'Fracture', '08:30'),
(22, 22, '2026-01-23', 'Urologie', '09:30'),
(23, 23, '2026-01-24', 'Cesarienne', '10:30'),
(24, 24, '2026-01-25', 'Neurochirurgie', '11:30'),
(25, 25, '2026-01-26', 'Chirurgie digestive', '08:00');


SELECT * FROM MALADE;
SELECT * FROM CHIRUNG;
SELECT * FROM OCCUPE;
SELECT * FROM OPERE;


SELECT nom, prenom, tel FROM MALADE;
SELECT nom, specialite FROM CHIRUNG;
SELECT code_mal, num_lit FROM OCCUPE;
SELECT code_ch, code_mal, nature FROM OPERE;


ALTER TABLE MALADE  ADD COLUMN email      VARCHAR(30);
ALTER TABLE CHIRUNG ADD COLUMN telephone  VARCHAR(16);
ALTER TABLE OCCUPE  ADD COLUMN statut     VARCHAR(50);
ALTER TABLE OPERE   ADD COLUMN observation VARCHAR(100);


DESCRIBE MALADE;
DESCRIBE CHIRUNG;
DESCRIBE OCCUPE;
DESCRIBE OPERE;
