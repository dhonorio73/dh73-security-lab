CREATE DATABASE IF NOT EXISTS lab_faculdade_loja;
USE lab_faculdade_loja;

CREATE TABLE IF NOT EXISTS estado (
    id INT PRIMARY KEY,
    uf CHAR(2) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS municipio (
    id INT PRIMARY KEY,
    estado_id INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    FOREIGN KEY (estado_id) REFERENCES estado(id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cliente (
    id INT PRIMARY KEY,
    municipio_id INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    FOREIGN KEY (municipio_id) REFERENCES municipio(id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS conta_receber (
    id INT PRIMARY KEY,
    cliente_id INT NOT NULL,
    vencimento DATE NOT NULL,
    valor DECIMAL(12,2) NOT NULL CHECK (valor > 0),
    pago BOOLEAN NOT NULL DEFAULT FALSE CHECK (pago IN (0,1)),
    FOREIGN KEY (cliente_id) REFERENCES cliente(id)
) ENGINE=InnoDB;

INSERT INTO estado VALUES (1,'SP') ON DUPLICATE KEY UPDATE id = estado.id;
INSERT INTO municipio VALUES (1,1,'Município exemplo') ON DUPLICATE KEY UPDATE id = municipio.id;
INSERT INTO cliente VALUES (1,1,'Cliente exemplo') ON DUPLICATE KEY UPDATE id = cliente.id;
INSERT INTO conta_receber VALUES (1,1,'2026-12-20',125.90,FALSE)
ON DUPLICATE KEY UPDATE id = conta_receber.id;

CREATE OR REPLACE SQL SECURITY INVOKER VIEW vw_contas_pendentes AS
SELECT id, cliente_id, vencimento, valor FROM conta_receber WHERE pago = FALSE;

SELECT id, cliente_id, vencimento, valor FROM vw_contas_pendentes;

