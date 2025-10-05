-- Vincolo 1
DELIMITER //

CREATE TRIGGER trg_check_disponibilita_prodotto
BEFORE INSERT ON DettaglioVendita FOR EACH ROW
BEGIN
    DECLARE quantita_attuale INT;

    SELECT quantita INTO quantita_attuale FROM ProdottoAgricolo WHERE id_prodotto = NEW.id_prodotto;
    IF quantita_attuale < NEW.quantita_venduta THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Errore: Quantità non disponibile in magazzino.';
    END IF;
END//

-- Vincolo 2
CREATE TRIGGER trg_dettagliovendita_after_insert
AFTER INSERT ON DettaglioVendita FOR EACH ROW
BEGIN
    UPDATE ProdottoAgricolo
    SET quantita = quantita - NEW.quantita_venduta
    WHERE id_prodotto = NEW.id_prodotto;
    
    UPDATE Vendita
    SET totale_vendita = totale_vendita + (NEW.quantita_venduta * NEW.prezzo_unitario)
    WHERE id_vendita = NEW.id_vendita;
END//

-- Vincolo 3
CREATE TRIGGER trg_check_data_vendita
BEFORE INSERT ON DettaglioVendita FOR EACH ROW
BEGIN
    DECLARE data_vendita_effettiva DATE;
    DECLARE data_raccolta_prodotto DATE;

    SELECT `data` INTO data_vendita_effettiva FROM Vendita WHERE id_vendita = NEW.id_vendita;
    SELECT data_raccolta INTO data_raccolta_prodotto FROM ProdottoAgricolo WHERE id_prodotto = NEW.id_prodotto;
    IF data_vendita_effettiva < data_raccolta_prodotto THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Errore: La data di vendita non può essere precedente alla data di raccolta del prodotto.';
    END IF;
END//

-- Vincoli ulteriori
CREATE TRIGGER trg_dettagliovendita_before_update
BEFORE UPDATE ON DettaglioVendita FOR EACH ROW
BEGIN
    DECLARE quantita_attuale INT;

    IF NEW.quantita_venduta > OLD.quantita_venduta THEN
        SELECT quantita INTO quantita_attuale FROM ProdottoAgricolo WHERE id_prodotto = NEW.id_prodotto;
        IF quantita_attuale < (NEW.quantita_venduta - OLD.quantita_venduta) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Errore: Quantità non disponibile per l''aumento richiesto.';
        END IF;
    END IF;
END//

CREATE TRIGGER trg_dettagliovendita_after_update
AFTER UPDATE ON DettaglioVendita FOR EACH ROW
BEGIN
    UPDATE ProdottoAgricolo
    SET quantita = quantita + (OLD.quantita_venduta - NEW.quantita_venduta)
    WHERE id_prodotto = NEW.id_prodotto;

    UPDATE Vendita
    SET totale_vendita = totale_vendita - (OLD.quantita_venduta * OLD.prezzo_unitario) + (NEW.quantita_venduta * NEW.prezzo_unitario)
    WHERE id_vendita = NEW.id_vendita;
END//

CREATE TRIGGER trg_dettagliovendita_after_delete
AFTER DELETE ON DettaglioVendita FOR EACH ROW
BEGIN
    UPDATE ProdottoAgricolo
    SET quantita = quantita + OLD.quantita_venduta
    WHERE id_prodotto = OLD.id_prodotto;

    UPDATE Vendita
    SET totale_vendita = totale_vendita - (OLD.quantita_venduta * OLD.prezzo_unitario)
    WHERE id_vendita = OLD.id_vendita;
END//

CREATE TRIGGER trg_fornitura_totale_after_insert
AFTER INSERT ON DettaglioFornitura FOR EACH ROW
BEGIN
    UPDATE Fornitura
    SET totale = totale + (NEW.quantita_acquistata * NEW.costo_unitario)
    WHERE id_fornitura = NEW.id_fornitura;
END//

CREATE TRIGGER trg_fornitura_totale_after_update
AFTER UPDATE ON DettaglioFornitura FOR EACH ROW
BEGIN
    UPDATE Fornitura
    SET totale = totale - (OLD.quantita_acquistata * OLD.costo_unitario) + (NEW.quantita_acquistata * NEW.costo_unitario)
    WHERE id_fornitura = NEW.id_fornitura;
END//

CREATE TRIGGER trg_fornitura_totale_after_delete
AFTER DELETE ON DettaglioFornitura FOR EACH ROW
BEGIN
    UPDATE Fornitura
    SET totale = totale - (OLD.quantita_acquistata * OLD.costo_unitario)
    WHERE id_fornitura = OLD.id_fornitura;
END//

DELIMITER ;