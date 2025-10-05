CREATE DATABASE IF NOT EXISTS azienda_agricola_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE azienda_agricola_db;

CREATE TABLE Utente (
    id_utente INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    indirizzo VARCHAR(255),
    telefono VARCHAR(20)
);

CREATE TABLE Gestore (
    id_utente INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cognome VARCHAR(100) NOT NULL,
    codice_fiscale VARCHAR(16) NOT NULL UNIQUE,
    FOREIGN KEY (id_utente) REFERENCES Utente(id_utente) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Cliente (
    id_utente INT PRIMARY KEY,
    FOREIGN KEY (id_utente) REFERENCES Utente(id_utente) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Fornitore (
    id_utente INT PRIMARY KEY,
    nome_azienda VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_utente) REFERENCES Utente(id_utente) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE TipologiaDiProdotto (
    id_tipologia INT AUTO_INCREMENT PRIMARY KEY,
    nome_tipologia VARCHAR(100) NOT NULL UNIQUE,
    descrizione TEXT
);

CREATE TABLE Coltivazione (
    id_coltivazione INT AUTO_INCREMENT PRIMARY KEY,
    irrigazione BOOLEAN DEFAULT FALSE,
    stato ENUM('Verde', 'Giallo', 'Rosso') NOT NULL,
    id_gestore INT NOT NULL,
    id_tipologia INT NOT NULL,
    FOREIGN KEY (id_gestore) REFERENCES Gestore(id_utente),
    FOREIGN KEY (id_tipologia) REFERENCES TipologiaDiProdotto(id_tipologia)
);

CREATE TABLE ProdottoAgricolo (
    id_prodotto INT AUTO_INCREMENT PRIMARY KEY,
    quantita DECIMAL(10, 2) NOT NULL CHECK (quantita >= 0),
    data_raccolta DATE NOT NULL,
    id_coltivazione INT NOT NULL,
    FOREIGN KEY (id_coltivazione) REFERENCES Coltivazione(id_coltivazione)
);

CREATE TABLE Articolo (
    id_articolo INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descrizione TEXT,
    tipo_articolo VARCHAR(100)
);

CREATE TABLE Fornitura (
    id_fornitura INT AUTO_INCREMENT PRIMARY KEY,
    data_fornitura DATE NOT NULL,
    totale DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    id_fornitore INT NOT NULL,
    id_gestore INT NOT NULL,
    FOREIGN KEY (id_fornitore) REFERENCES Fornitore(id_utente),
    FOREIGN KEY (id_gestore) REFERENCES Gestore(id_utente)
);

CREATE TABLE DettaglioFornitura (
    id_fornitura INT,
    id_articolo INT,
    quantita_acquistata DECIMAL(10, 2) NOT NULL CHECK (quantita_acquistata > 0),
    costo_unitario DECIMAL(10, 2) NOT NULL CHECK (costo_unitario >= 0),
    PRIMARY KEY (id_fornitura, id_articolo),
    FOREIGN KEY (id_fornitura) REFERENCES Fornitura(id_fornitura) ON DELETE CASCADE,
    FOREIGN KEY (id_articolo) REFERENCES Articolo(id_articolo)
);

CREATE TABLE Vendita (
    id_vendita INT AUTO_INCREMENT PRIMARY KEY,
    `data` DATE NOT NULL,
    totale_vendita DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    id_cliente INT NOT NULL,
    id_gestore INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_utente),
    FOREIGN KEY (id_gestore) REFERENCES Gestore(id_utente)
);

CREATE TABLE DettaglioVendita (
    id_vendita INT,
    id_prodotto INT,
    quantita_venduta DECIMAL(10, 2) NOT NULL CHECK (quantita_venduta > 0),
    prezzo_unitario DECIMAL(10, 2) NOT NULL CHECK (prezzo_unitario >= 0),
    PRIMARY KEY (id_vendita, id_prodotto),
    FOREIGN KEY (id_vendita) REFERENCES Vendita(id_vendita) ON DELETE CASCADE,
    FOREIGN KEY (id_prodotto) REFERENCES ProdottoAgricolo(id_prodotto)
);