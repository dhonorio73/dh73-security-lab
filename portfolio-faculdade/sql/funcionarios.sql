CREATE DATABASE IF NOT EXISTS lab_faculdade_rh;
USE lab_faculdade_rh;

CREATE TABLE IF NOT EXISTS funcionarios (
    id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    salario DECIMAL(12,2) NOT NULL CHECK (salario >= 0),
    data_admissao DATE NOT NULL
) ENGINE=InnoDB;

INSERT INTO funcionarios VALUES
(1,'Ana Exemplo','TI',5000.00,'2022-01-10'),
(2,'Bruno Exemplo','Financeiro',4500.00,'2023-04-03'),
(3,'Carla Exemplo','TI',5300.00,'2024-02-05')
ON DUPLICATE KEY UPDATE id = funcionarios.id;

SELECT id, nome FROM funcionarios WHERE departamento = 'TI' ORDER BY id;
SELECT UPPER(nome) AS nome, UPPER(departamento) AS departamento FROM funcionarios;
SELECT departamento, SUM(salario) AS total FROM funcionarios
GROUP BY departamento ORDER BY total DESC;
SELECT id, nome FROM funcionarios WHERE nome LIKE 'A%' ORDER BY id;

