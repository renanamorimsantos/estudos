CREATE TEMPORARY TABLE pessoa (
	salario NUMERIC (10,2) NOT NULL,
	cpf CHAR (11) NOT NULL
);

ALTER TABLE pessoa ADD nome VARCHAR (128) NOT NULL;

ALTER TABLE pessoa DROP salario;

ALTER TABLE pessoa RENAME TO pessoas;

INSERT INTO pessoas (cpf, nome) VALUES ('12345678901', 'João'), ('23456789102', 'José');

SELECT * FROM pessoas;