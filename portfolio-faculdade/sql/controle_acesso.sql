-- Execute depois de funcionarios.sql em um servidor de laboratório.
USE lab_faculdade_rh;

CREATE ROLE IF NOT EXISTS 'lab_faculdade_junior', 'lab_faculdade_senior';
GRANT SELECT (id, nome, departamento) ON lab_faculdade_rh.funcionarios
TO 'lab_faculdade_junior';
GRANT SELECT (id, nome, departamento, salario), UPDATE (salario)
ON lab_faculdade_rh.funcionarios TO 'lab_faculdade_senior';

CREATE TABLE IF NOT EXISTS log_transferencias (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    funcionario_id INT NOT NULL,
    anterior VARCHAR(50) NOT NULL,
    novo VARCHAR(50) NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (funcionario_id) REFERENCES funcionarios(id)
) ENGINE=InnoDB;

DROP PROCEDURE IF EXISTS transferir_funcionario;
DELIMITER //
CREATE PROCEDURE transferir_funcionario(IN pessoa INT, IN destino VARCHAR(50))
SQL SECURITY INVOKER
BEGIN
    DECLARE origem VARCHAR(50) DEFAULT NULL;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET origem = NULL;

    START TRANSACTION;
    SELECT departamento INTO origem FROM funcionarios WHERE id = pessoa FOR UPDATE;
    IF origem IS NULL OR destino IS NULL OR TRIM(destino) = '' OR origem = TRIM(destino) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Transferência inválida';
    END IF;
    UPDATE funcionarios SET departamento = TRIM(destino) WHERE id = pessoa;
    INSERT INTO log_transferencias (funcionario_id, anterior, novo)
    VALUES (pessoa, origem, TRIM(destino));
    COMMIT;
END//
DELIMITER ;

