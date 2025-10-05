-- Operazione 1
-- N.B.: Non inseriamo la chiave primaria poiché nel file di creazione l'abbiamo definita auto incrementante

INSERT INTO Coltivazione (irrigazione, stato, id_gestore, id_tipologia)
VALUES (TRUE, 'Verde', 4, 2);

-- Operazione 2

SELECT C.id_coltivazione, TP.nome_tipologia, C.stato, G.nome, G.cognome
FROM Coltivazione C JOIN TipologiaDiProdotto TP ON C.id_tipologia = TP.id_tipologia JOIN Gestore G ON C.id_gestore = G.id_utente
WHERE C.id_gestore = 4;

-- Operazione 3

SELECT TP.nome_tipologia, SUM(PA.quantita) AS quantita_totale_disponibile
FROM ProdottoAgricolo PA JOIN Coltivazione C ON PA.id_coltivazione = C.id_coltivazione JOIN TipologiaDiProdotto TP ON C.id_tipologia = TP.id_tipologia
WHERE TP.id_tipologia = 2
GROUP BY TP.nome_tipologia;

-- Operazione 4
-- N.B.: Non inseriamo la chiave primaria poiché nel file di creazione l'abbiamo definita auto incrementante

START TRANSACTION;

INSERT INTO Utente (email, indirizzo, telefono)
VALUES ('cliente21@email.com', 'Via Dandolo 12, Riposto', '018230123');

INSERT INTO Cliente (id_utente)
VALUES ( LAST_INSERT_ID() );

COMMIT;

-- Operazione 5
-- N.B.: Non inseriamo la chiave primaria poiché nel file di creazione l'abbiamo definita auto incrementante
-- N.B.: Inseriamo 0.00 in totale_vendita poiché tale valore verrà appositamente calcolato dal trigger

START TRANSACTION;

INSERT INTO Vendita (data, totale_vendita, id_cliente, id_gestore)
VALUES ('2025-12-10', 0.00, 12, 2);

INSERT INTO DettaglioVendita (id_vendita, id_prodotto, quantita_venduta, prezzo_unitario)
VALUES (LAST_INSERT_ID(), 4, 50, 3.50);

COMMIT;

-- Operazione 6

CREATE VIEW VistaStoricoCliente AS
SELECT V.id_cliente, V.id_vendita, V.data, TP.nome_tipologia AS prodotto_acquistato, DV.quantita_venduta, DV.prezzo_unitario
FROM Vendita V JOIN DettaglioVendita DV ON V.id_vendita = DV.id_vendita
	       JOIN ProdottoAgricolo PA ON DV.id_prodotto = PA.id_prodotto
               JOIN Coltivazione C ON PA.id_coltivazione = C.id_coltivazione
	       JOIN TipologiaDiProdotto TP ON C.id_tipologia = TP.id_tipologia;

SELECT * 
FROM VistaStoricoCliente
WHERE id_cliente = 11;

-- Operazione 7
-- N.B.: Non inseriamo la chiave primaria poiché nel file di creazione l'abbiamo definita auto incrementante

START TRANSACTION;

INSERT INTO Utente (email, indirizzo, telefono)
VALUES ('info@attrezziagricoli.it', 'Via dei Fabbri 50, 41100 Modena', '059556677');

INSERT INTO Fornitore (id_utente, nome_azienda)
VALUES ( LAST_INSERT_ID(), 'Attrezzi Agricoli S.N.C.');

COMMIT;

-- Operazione 8
-- N.B.: Non inseriamo la chiave primaria poiché nel file di creazione l'abbiamo definita auto incrementante
-- N.B.: Inseriamo 0.00 in totale poiché tale valore verrà appositamente calcolato dal trigger

START TRANSACTION;

INSERT INTO Fornitura (data_fornitura, totale, id_fornitore, id_gestore)
VALUES ('2025-03-01', 0.00, 6, 1);

INSERT INTO DettaglioFornitura (id_fornitura, id_articolo, quantita_acquistata, costo_unitario)
VALUES (LAST_INSERT_ID(), 1, 10, 20.00);

COMMIT;

-- Operazione 9
CREATE VIEW VistaFinanze AS
SELECT IFNULL((SELECT SUM(totale_vendita) 
	       FROM Vendita), 0) AS entrate_totali, IFNULL((SELECT SUM(totale) 
							    FROM Fornitura), 0) AS uscite_totali;

SELECT entrate_totali, uscite_totali, (entrate_totali - uscite_totali) AS finanza
FROM VistaFinanze;

-- Oppure in alternativa con le entità di Dettaglio
CREATE VIEW VistaFinanze AS
SELECT COALESCE((SELECT SUM(quantita_venduta * prezzo_unitario)
                 FROM DettaglioVendita), 0) AS entrate_totali, COALESCE((SELECT SUM(quantita_acquistata * costo_unitario)
            							         FROM DettaglioFornitura), 0) AS uscite_totali;

SELECT entrate_totali, uscite_totali, (entrate_totali - uscite_totali) AS finanza
FROM VistaFinanze;