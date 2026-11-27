-- Laboratori 8b · Base de dades biblioteca
-- S'executa automàticament el primer cop que el contenidor arrenca amb el volum buit.
-- Dues taules independents (sense claus foranes).

CREATE DATABASE IF NOT EXISTS biblioteca CHARACTER SET utf8mb4;
USE biblioteca;

CREATE TABLE IF NOT EXISTS llibres (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  titol          VARCHAR(150) NOT NULL,
  autor          VARCHAR(100) NOT NULL,
  any_publicacio SMALLINT,
  genere         VARCHAR(50),
  exemplars      TINYINT UNSIGNED DEFAULT 1
);

CREATE TABLE IF NOT EXISTS socis (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  nom        VARCHAR(60)  NOT NULL,
  cognoms    VARCHAR(100) NOT NULL,
  correu     VARCHAR(120) UNIQUE,
  data_alta  DATE DEFAULT (CURRENT_DATE)
);
