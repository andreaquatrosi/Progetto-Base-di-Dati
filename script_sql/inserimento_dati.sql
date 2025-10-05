CREATE DATABASE IF NOT EXISTS azienda_agricola_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE azienda_agricola_db;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE DettaglioVendita;
TRUNCATE TABLE DettaglioFornitura;
TRUNCATE TABLE Vendita;
TRUNCATE TABLE Fornitura;
TRUNCATE TABLE ProdottoAgricolo;
TRUNCATE TABLE Articolo;
TRUNCATE TABLE Coltivazione;
TRUNCATE TABLE TipologiaDiProdotto;
TRUNCATE TABLE Gestore;
TRUNCATE TABLE Cliente;
TRUNCATE TABLE Fornitore;
TRUNCATE TABLE Utente;

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO Utente (id_utente, email, indirizzo, telefono) VALUES
(1, 'mario.rossi@azienda.it', 'Via Roma 1, 00100 Roma', '3331112233'),
(2, 'anna.verdi@azienda.it', 'Via Milano 2, 20100 Milano', '3334445566'),
(3, 'luca.bianchi@azienda.it', 'Via Napoli 3, 80100 Napoli', '3337778899'),
(4, 'giulia.neri@azienda.it', 'Via Firenze 4, 50100 Firenze', '3351112233'),
(5, 'paolo.gialli@azienda.it', 'Via Torino 5, 10100 Torino', '3354445566'),
(6, 'agrisupply@email.com', 'Zona Industriale, 40100 Bologna', '0511234567'),
(7, 'ferramenta.tuttofare@email.com', 'Via Artigianale 8, 35100 Padova', '0498765432'),
(8, 'sementi.fertili@email.com', 'Strada Provinciale 12, 26100 Cremona', '0372112233'),
(9, 'macchine.agricole.spa@email.com', 'Via Emilia 1, 41100 Modena', '059112233'),
(10, 'bio.forniture@email.com', 'Via Verde 10, 20090 Assago', '029988776'),
(11, 'cliente1@email.com', 'Piazza Duomo 10, 20121 Milano', '0288460000'),
(12, 'ristorante.sole@email.com', 'Corso Umberto I 25, 80138 Napoli', '0815523328'),
(13, 'fruttivendolo.gino@email.com', 'Via del Corso 100, 00186 Roma', '066797561'),
(14, 'gruppo.acquisto.bio@email.com', 'Via dei Neri 30, 50122 Firenze', '055284643'),
(15, 'supermercato.fresco@email.com', 'Lungo Po Antonelli 50, 10153 Torino', '0118190351'),
(16, 'cliente6@email.com', 'Via Garibaldi 1, 16124 Genova', '0102465347'),
(17, 'cliente7@email.com', 'Via Indipendenza 8, 40121 Bologna', '051221133'),
(18, 'cliente8@email.com', 'Via Toledo 15, 80134 Napoli', '081418854'),
(19, 'cliente9@email.com', 'Via Lagrange 29, 10123 Torino', '0115629910'),
(20, 'cliente10@email.com', 'Via Sparano 100, 70121 Bari', '0805243322'),
(21, 'cliente11@email.com', 'Corso Vittorio Emanuele II 40, 09124 Cagliari', '070659291'),
(22, 'cliente12@email.com', 'Piazza San Marco 1, 30124 Venezia', '0415224964'),
(23, 'cliente13@email.com', 'Via Etnea 200, 95131 Catania', '095311224'),
(24, 'cliente14@email.com', 'Via Maqueda 150, 90133 Palermo', '0916118811'),
(25, 'cliente15@email.com', 'Via XX Settembre 50, 16121 Genova', '010542284'),
(26, 'cliente16@email.com', 'Via Rizzoli 7, 40125 Bologna', '051234567'),
(27, 'cliente17@email.com', 'Via Chiaia 140, 80121 Napoli', '081400123'),
(28, 'cliente18@email.com', 'Via Po 10, 10124 Torino', '0118123456'),
(29, 'cliente19@email.com', 'Corso Cavour 30, 70121 Bari', '0805212345'),
(30, 'cliente20@email.com', 'Largo Carlo Felice 10, 09124 Cagliari', '070661234');

INSERT INTO Gestore (id_utente, nome, cognome, codice_fiscale) VALUES
(1, 'Mario', 'Rossi', 'RSSMRA80A01H501A'),
(2, 'Anna', 'Verdi', 'VRDNNA85B02F205B'),
(3, 'Luca', 'Bianchi', 'BNCLCU78C03L219C'),
(4, 'Giulia', 'Neri', 'NREGGU90D04H501D'),
(5, 'Paolo', 'Gialli', 'GLLPLA75E05A662E');

INSERT INTO Cliente (id_utente) VALUES
(11), (12), (13), (14), (15), (16), (17), (18), (19), (20), (21), (22), (23), (24), (25), (26), (27), (28), (29), (30);

INSERT INTO Fornitore (id_utente, nome_azienda) VALUES
(6, 'AgriSupply S.R.L.'),
(7, 'Ferramenta Tuttofare & Co.'),
(8, 'Sementi Fertili S.P.A.'),
(9, 'Macchine Agricole SPA'),
(10, 'Bio Forniture Verdi');

INSERT INTO TipologiaDiProdotto (id_tipologia, nome_tipologia, descrizione) VALUES
(1, 'Arance Rosse di Sicilia', 'Arance a polpa rossa, succose e ricche di antiossidanti.'),(2, 'Olio Extra Vergine di Oliva', 'Olio ottenuto dalla spremitura a freddo di olive taggiasche.'),(3, 'Uva da Tavola', 'Uva bianca senza semi, dolce e croccante.'),(4, 'Grano Duro', 'Grano di alta qualità per la produzione di pasta.'),(5, 'Pomodoro San Marzano', 'Pomodoro ideale per conserve e sughi.'),(6, 'Limoni di Sorrento', 'Limoni con buccia spessa e succo molto aromatico.'),(7, 'Vino Chianti Classico', 'Vino rosso prodotto nelle colline toscane.'),(8, 'Mele Golden', 'Mele gialle, dolci e succose.'),(9, 'Patate Novelle', 'Patate di piccole dimensioni, ideali per la cottura al forno.'),(10, 'Basilico Genovese DOP', 'Basilico dalle foglie piccole e profumo intenso.');
INSERT INTO Coltivazione (id_coltivazione, irrigazione, stato, id_gestore, id_tipologia) VALUES
(1, 1, 'Verde', 1, 1),(2, 0, 'Verde', 2, 2),(3, 1, 'Giallo', 1, 3),(4, 0, 'Verde', 3, 4),(5, 1, 'Verde', 4, 5),(6, 1, 'Rosso', 5, 6),(7, 0, 'Verde', 2, 7),(8, 1, 'Giallo', 3, 8),(9, 1, 'Verde', 4, 9),(10, 1, 'Verde', 5, 10),(11, 1, 'Verde', 1, 1),(12, 0, 'Giallo', 2, 2),(13, 1, 'Verde', 3, 3),(14, 0, 'Verde', 4, 4),(15, 1, 'Rosso', 5, 5),(16, 1, 'Verde', 1, 6),(17, 0, 'Giallo', 2, 7),(18, 1, 'Verde', 3, 8),(19, 1, 'Verde', 4, 9),(20, 1, 'Giallo', 5, 10);
INSERT INTO ProdottoAgricolo (id_prodotto, quantita, data_raccolta, id_coltivazione) VALUES
(1, 1000, '2025-01-15', 1), (2, 1000, '2025-02-10', 11), (3, 1000, '2024-11-20', 2), (4, 1000, '2025-08-25', 3), (5, 1000, '2025-07-10', 4),(6, 1000, '2025-03-01', 5), (7, 1000, '2025-01-05', 6), (8, 1000, '2025-09-02', 7), (9, 1000, '2025-07-20', 8), (10, 1000, '2025-03-15', 9),(11, 1000, '2025-04-10', 10), (12, 1000, '2025-01-20', 1), (13, 1000, '2024-12-01', 12), (14, 1000, '2025-09-01', 13), (15, 1000, '2025-07-15', 14),(16, 1000, '2025-03-05', 15), (17, 1000, '2025-01-10', 16), (18, 1000, '2025-09-10', 17), (19, 1000, '2025-07-25', 18), (20, 1000, '2025-03-20', 19),(21, 1000, '2025-04-15', 20), (22, 1000, '2025-01-25', 1), (23, 1000, '2025-02-15', 11), (24, 1000, '2024-11-25', 2), (25, 1000, '2025-08-30', 3),(26, 1000, '2025-07-12', 4), (27, 1000, '2025-03-03', 5), (28, 1000, '2025-01-08', 6), (29, 1000, '2025-09-05', 7), (30, 1000, '2025-07-22', 8),(31, 1000, '2025-03-18', 9), (32, 1000, '2025-04-12', 10), (33, 1000, '2025-01-22', 1), (34, 1000, '2024-12-05', 12), (35, 1000, '2025-09-03', 13),(36, 1000, '2025-07-18', 14), (37, 1000, '2025-03-08', 15), (38, 1000, '2025-01-12', 16), (39, 1000, '2025-09-12', 17), (40, 1000, '2025-07-28', 18),(41, 1000, '2025-03-22', 19), (42, 1000, '2025-04-18', 20), (43, 1000, '2025-01-18', 1), (44, 1000, '2025-02-12', 11), (45, 1000, '2024-11-28', 2),(46, 1000, '2025-08-28', 3), (47, 1000, '2025-07-14', 4), (48, 1000, '2025-03-02', 5), (49, 1000, '2025-01-07', 6), (50, 1000, '2025-09-04', 7);
INSERT INTO Articolo (id_articolo, nome, descrizione, tipo_articolo) VALUES
(1, 'Fertilizzante NPK 12-12-17', 'Fertilizzante bilanciato per orticoltura', 'Materiale'),(2, 'Sementi di Pomodoro San Marzano', 'Sementi per pomodori da salsa', 'Materiale'),(3, 'Vanga in acciaio', 'Vanga robusta con manico in legno', 'Attrezzatura'),(4, 'Tubo per irrigazione 100mt', 'Tubo flessibile per irrigazione a goccia', 'Attrezzatura'),(5, 'Rete anti-grandine 10x20m', 'Rete di protezione per coltivazioni', 'Materiale'),(6, 'Olio per motore trattore 5L', 'Olio lubrificante 15W-40', 'Materiale'),(7, 'Forbici da potatura', 'Forbici professionali per vigneti', 'Attrezzatura'),(8, 'Zolfo in polvere 1kg', 'Trattamento antifungino per piante', 'Materiale'),(9, 'Guanti da lavoro in pelle', 'Guanti protettivi rinforzati', 'Attrezzatura'),(10, 'Terriccio universale 50L', 'Substrato per coltivazioni in vaso', 'Materiale'),(11, 'Insetticida piretro naturale 1L', 'Insetticida biologico ad ampio spettro', 'Materiale'),(12, 'Legacci per piante 200pz', 'Legacci in plastica per sostenere le piante', 'Materiale'),(13, 'Rastrello a 14 denti', 'Rastrello per la preparazione del terreno', 'Attrezzatura'),(14, 'Annaffiatoio 10L', 'Annaffiatoio in plastica resistente', 'Attrezzatura'),(15, 'Sementi di Basilico Genovese', 'Sementi per basilico DOP', 'Materiale'),(16, 'Concime organico stallatico 25kg', 'Concime naturale per arricchire il suolo', 'Materiale'),(17, 'Telo pacciamatura 10x1.5m', 'Telo per evitare la crescita di erbacce', 'Materiale'),(18, 'Carriola da 80L', 'Carriola per trasporto terra e materiali', 'Attrezzatura'),(19, 'Sementi di Lattuga Romana', 'Sementi per lattuga croccante', 'Materiale'),(20, 'Rame ossicloruro 500g', 'Fungicida a base di rame', 'Materiale');

-- N.B.: La colonna 'totale' è stata rimossa dall'INSERT poiché il valore verrà calcolato dal trigger.
INSERT INTO Fornitura (id_fornitura, data_fornitura, id_fornitore, id_gestore) VALUES
(1, '2024-10-05', 6, 2), (2, '2024-10-12', 8, 3), (3, '2024-10-20', 7, 1), (4, '2024-11-05', 9, 5), (5, '2024-11-15', 10, 4),
(6, '2024-11-25', 6, 2), (7, '2024-12-01', 7, 3), (8, '2024-12-10', 8, 1), (9, '2024-12-18', 9, 5), (10, '2025-01-05', 10, 4),
(11, '2025-01-15', 6, 1), (12, '2025-01-25', 7, 2), (13, '2025-02-02', 8, 3), (14, '2025-02-10', 9, 5), (15, '2025-02-20', 10, 4);

INSERT INTO DettaglioFornitura (id_fornitura, id_articolo, quantita_acquistata, costo_unitario) VALUES
(1, 1, 5, 20.00), (1, 6, 2, 17.50), (2, 2, 10, 15.50), (2, 12, 5, 3.19), (3, 3, 2, 44.95), (3, 9, 6, 9.99), (4, 18, 2, 85.00), (4, 13, 3, 28.34),
(5, 10, 10, 6.50), (5, 15, 6, 3.64), (6, 1, 6, 20.00), (6, 17, 1, 18.00), (7, 7, 5, 23.90), (8, 8, 10, 12.50), (8, 20, 5, 10.00),
(9, 4, 2, 75.00), (9, 14, 4, 15.38), (10, 19, 20, 3.70), (11, 16, 5, 30.00), (11, 11, 2, 15.00), (12, 3, 1, 44.95), (12, 9, 10, 9.99), (12, 7, 1, 15.01),
(13, 2, 5, 15.50), (13, 15, 10, 4.55), (14, 18, 1, 85.00), (14, 4, 2, 75.00), (14, 13, 1, 45.00), (15, 10, 8, 6.50), (15, 12, 12, 3.89);

-- N.B.: La colonna 'totale_vendita' è stata rimossa dall'INSERT poiché il valore verrà calcolato dal trigger.
INSERT INTO Vendita (id_vendita, `data`, id_cliente, id_gestore) VALUES
(1, '2025-10-20', 11, 1), (2, '2025-10-25', 12, 2), (3, '2025-11-15', 13, 1), (4, '2025-10-05', 11, 4), (5, '2025-10-15', 15, 3), (6, '2025-10-30', 14, 1), (7, '2025-11-03', 28, 5), (8, '2025-11-05', 29, 2), (9, '2025-10-20', 16, 3), (10, '2025-11-15', 17, 5),
(11, '2025-10-28', 18, 1), (12, '2025-12-05', 19, 2), (13, '2025-11-08', 20, 3), (14, '2025-10-25', 21, 4), (15, '2025-10-10', 22, 5), (16, '2025-10-15', 23, 1), (17, '2025-11-15', 24, 2), (18, '2025-10-01', 25, 3), (19, '2025-10-25', 26, 4), (20, '2025-11-20', 27, 5),
(21, '2025-11-01', 11, 1), (22, '2025-10-26', 12, 2), (23, '2025-11-18', 13, 1), (24, '2025-10-08', 11, 4), (25, '2025-10-18', 15, 3), (26, '2025-11-02', 14, 1), (27, '2025-11-04', 28, 5), (28, '2025-11-08', 29, 2), (29, '2025-10-22', 16, 3), (30, '2025-11-18', 17, 5),
(31, '2025-10-30', 18, 1), (32, '2025-11-08', 19, 2), (33, '2025-11-10', 20, 3), (34, '2025-10-28', 21, 4), (35, '2025-10-12', 22, 5), (36, '2025-10-18', 23, 1), (37, '2025-11-18', 24, 2), (38, '2025-10-05', 25, 3), (39, '2025-10-28', 26, 4), (40, '2025-11-22', 27, 5),
(41, '2025-11-03', 30, 1), (42, '2025-10-29', 30, 2), (43, '2025-11-20', 12, 1), (44, '2025-10-11', 14, 4), (45, '2025-10-20', 15, 3), (46, '2025-11-05', 16, 1), (47, '2025-11-07', 18, 5), (48, '2025-11-11', 19, 2), (49, '2025-10-24', 11, 3), (50, '2025-11-21', 12, 5),
(51, '2025-11-02', 13, 1), (52, '2025-12-11', 14, 2), (53, '2025-11-12', 15, 3), (54, '2025-10-31', 16, 4), (55, '2025-10-14', 17, 5), (56, '2025-10-21', 18, 1), (57, '2025-11-20', 19, 2), (58, '2025-10-08', 20, 3), (59, '2025-10-31', 21, 4), (60, '2025-11-25', 22, 5),
(61, '2025-11-05', 23, 1), (62, '2025-11-02', 24, 2), (63, '2025-11-22', 25, 1), (64, '2025-10-14', 26, 4), (65, '2025-10-22', 27, 3), (66, '2025-11-08', 28, 1), (67, '2025-11-10', 29, 5), (68, '2025-11-14', 11, 2), (69, '2025-10-27', 12, 3), (70, '2025-11-24', 13, 5),
(71, '2025-11-04', 14, 1), (72, '2025-11-14', 15, 2), (73, '2025-11-15', 16, 3), (74, '2025-10-03', 17, 4), (75, '2025-10-17', 18, 5);

INSERT INTO DettaglioVendita (id_vendita, id_prodotto, quantita_venduta, prezzo_unitario) VALUES
(1, 1, 30, 2.50), (2, 3, 10, 15.00), (3, 2, 20, 2.75), (4, 6, 50, 2.70), (5, 5, 200, 1.50), (5, 9, 10, 1.50), (6, 4, 30, 3.20), (7, 8, 15, 2.70), (7, 17, 50, 1.52), (8, 4, 25, 2.72), (9, 10, 40, 2.60), (10, 11, 20, 3.30),
(11, 12, 60, 2.20), (12, 13, 6, 18.00), (13, 14, 30, 3.90), (14, 15, 280, 1.10), (15, 16, 80, 2.00), (16, 17, 50, 1.70), (17, 18, 30, 3.70), (18, 19, 250, 1.19), (19, 20, 30, 3.64), (20, 21, 20, 3.90),
(21, 1, 30, 2.75), (22, 3, 10, 16.50), (23, 2, 20, 3.03), (24, 6, 50, 2.97), (25, 5, 210, 1.65), (26, 4, 30, 3.52), (27, 8, 15, 2.97), (27, 17, 50, 1.67), (28, 4, 25, 2.99), (29, 10, 40, 2.86), (30, 11, 20, 3.63),
(31, 12, 60, 2.42), (32, 13, 6, 19.80), (33, 14, 30, 4.29), (34, 15, 280, 1.21), (35, 16, 80, 2.20), (36, 17, 50, 1.87), (37, 18, 30, 4.07), (38, 19, 250, 1.31), (39, 20, 30, 4.00), (40, 21, 20, 4.29),
(41, 22, 30, 3.03), (42, 24, 10, 18.15), (43, 23, 20, 3.33), (44, 27, 50, 3.27), (45, 26, 210, 1.82), (46, 25, 30, 3.87), (47, 29, 15, 3.26), (47, 38, 50, 1.83), (48, 25, 25, 3.29), (49, 31, 40, 3.15), (50, 32, 20, 3.99),
(51, 33, 60, 2.66), (52, 34, 6, 21.78), (53, 35, 30, 4.72), (54, 36, 280, 1.33), (55, 37, 80, 2.42), (56, 28, 50, 2.06), (57, 39, 30, 4.48), (58, 40, 250, 1.44), (59, 41, 30, 4.40), (60, 42, 20, 4.72),
(61, 43, 30, 3.33), (62, 45, 10, 19.97), (63, 44, 20, 3.66), (64, 48, 50, 3.59), (65, 47, 210, 2.00), (66, 46, 30, 4.26), (67, 50, 15, 3.59), (67, 49, 50, 2.00), (68, 46, 25, 3.62), (69, 50, 40, 3.46), (70, 32, 20, 4.39),
(71, 33, 60, 2.93), (72, 34, 6, 23.96), (73, 35, 30, 5.19), (74, 36, 280, 1.47), (75, 37, 80, 2.66);