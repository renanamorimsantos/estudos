-- primeira função
CREATE FUNCTION primeira_funcao() RETURNS INTEGER AS '
	SELECT (6-4) * 3
' LANGUAGE SQL;

SELECT primeira_funcao() AS numero;

-- uso de variáveis
CREATE FUNCTION soma_dois_numeros(numero_01 INTEGER, numero_02 INTEGER) RETURNS INTEGER AS '
	SELECT numero_01 + numero_02;
' LANGUAGE SQL;

SELECT soma_dois_numeros(20, 35);

-- variação com posições
CREATE FUNCTION soma_numeros_posicao(INTEGER, INTEGER) RETURNS INTEGER AS '
	SELECT $1 + $2;
' LANGUAGE SQL;

SELECT soma_numeros_posicao(17, 24);

-- inserindo nome em tabela com FUNCTION
CREATE TABLE a(nome VARCHAR(255) NOT NULL);

CREATE OR REPLACE FUNCTION cria_a(nome VARCHAR) RETURNS VARCHAR AS '
	INSERT INTO a(nome) VALUES (cria_a.nome);
	SELECT nome;
' LANGUAGE SQL;

SELECT cria_a('Renan Santos');

-- uso de tabela como tipo
CREATE TABLE instrutor(
	id SERIAL PRIMARY KEY,
	nome VARCHAR NOT NULL,
	salario DECIMAL(10, 2)
);

INSERT INTO instrutor(nome, salario) 
	VALUES ('Renan Santos', 2000), 
		   ('Rogério Pereira', 750), 
		   ('Amanda da Silva', 3000),
		   ('Francisco Xavier', 1000);

CREATE FUNCTION dobro_salario(instrutor) RETURNS DECIMAL AS $$
	SELECT $1.salario * 2 AS dobro
$$ LANGUAGE SQL;

SELECT nome, dobro_salario(instrutor) FROM instrutor;

-- saída de FUNCTION com tipo de dados instrutor
CREATE OR REPLACE FUNCTION cria_instrutor_falso() RETURNS instrutor AS $$
	SELECT 13, 'Roberto', 500.00
$$ LANGUAGE SQL;

SELECT * FROM cria_instrutor_falso();

-- uso de SETOF
CREATE OR REPLACE FUNCTION instrutures_bem_pagos(valor_salario DECIMAL) RETURNS SETOF instrutor AS $$
	SELECT * FROM instrutor WHERE salario > valor_salario;
$$ LANGUAGE SQL;

SELECT * FROM instrutures_bem_pagos(1000);

-- uso de OUT
CREATE OR REPLACE FUNCTION soma_produto(numero01 INTEGER, numero02 INTEGER, OUT soma INTEGER, OUT produto INTEGER) AS $$
	SELECT numero01 + numero02 AS soma,
		   numero01 * numero02 AS produto;
$$ LANGUAGE SQL;

SELECT * FROM soma_produto(7, 5);

-- variação com TYPE
CREATE TYPE dois_valores AS (soma INTEGER, produto INTEGER);

CREATE OR REPLACE FUNCTION soma_produto_type(IN numero01 INTEGER, IN numero02 INTEGER) RETURNS dois_valores AS $$
	SELECT numero01 + numero02 AS soma,
		   numero01 * numero02 AS produto;
$$ LANGUAGE SQL;

SELECT * FROM soma_produto_type(3, 9);

-- uso de record
DROP FUNCTION instrutures_bem_pagos;

CREATE OR REPLACE FUNCTION instrutures_bem_pagos(valor_salario DECIMAL, OUT nome VARCHAR, OUT salario DECIMAL) RETURNS SETOF record AS $$
	SELECT nome, salario FROM instrutor WHERE salario > valor_salario;
$$ LANGUAGE SQL;

SELECT * FROM instrutures_bem_pagos(1000);