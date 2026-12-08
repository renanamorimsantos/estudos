CREATE TEMPORARY TABLE transacoes (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(255) NOT NULL
);

INSERT INTO transacoes (nome) VALUES ('nome01'), ('nome02'), ('nome03');

SELECT * FROM transacoes;

--teste de ROLLBACK
BEGIN;
DELETE FROM transacoes;
SELECT * FROM transacoes;
ROLLBACK;
SELECT * FROM transacoes;

--teste de COMMIT
BEGIN;
DELETE FROM transacoes WHERE id = 2;
SELECT * FROM transacoes;
COMMIT;
SELECT * FROM transacoes;

--criando uma SEQUENCE
CREATE SEQUENCE minha_sequencia;
SELECT NEXTVAL ('minha_sequencia');
SELECT CURRVAL ('minha_sequencia');
SELECT SETVAL ('minha_sequencia', 6);

--criando um TYPE
CREATE TYPE CLASSIFICACAO AS ENUM ('LIVRE', '12_ANOS', '14_ANOS', '16_ANOS', '18_ANOS');

CREATE TEMPORARY TABLE filme (
	id SERIAL PRIMARY KEY,
	nome VARCHAR(255) NOT NULL,
	classificacao CLASSIFICACAO
);

INSERT INTO filme (nome, classificacao) 
	VALUES 
	('Máquina Mortífera', '14_ANOS'), 
	('Jogos Mortais', '18_ANOS'), 
	('Frozen', 'LIVRE');

SELECT * FROM filme;