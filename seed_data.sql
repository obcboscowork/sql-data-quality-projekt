CREATE DATABASE IF NOT EXISTS gutcontact_datenqualitat;
USE gutcontact_datenqualitat;

CREATE TABLE kunden (
  kunde_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100),
  telefon VARCHAR(50) NOT NULL,
  adresse VARCHAR(100) NOT NULL,
  erstellt_am DATE NOT NULL
);

CREATE TABLE agenten (
  agent_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE faelle (
  fall_id INT PRIMARY KEY,
  kunde_id INT,
  agent_id INT,
  status VARCHAR(20),
  betrag DECIMAL(10,2),
  erstellt_am DATE NOT NULL,
  geschlossen_am DATE,
  FOREIGN KEY (kunde_id) REFERENCES kunden(kunde_id),
  FOREIGN KEY (agent_id) REFERENCES agenten(agent_id)
);

CREATE TABLE anrufe (
  anruf_id INT PRIMARY KEY,
  fall_id INT,
  agent_id INT,
  dauer_sekunden INT,
  datum DATE NOT NULL,
  FOREIGN KEY (fall_id) REFERENCES faelle(fall_id),
  FOREIGN KEY (agent_id) REFERENCES agenten(agent_id)
);