--criação de um SCHEMA
CREATE SCHEMA academico;

CREATE TABLE academico.aluno (
	id SERIAL PRIMARY KEY,
	primeiro_nome VARCHAR (255) NOT NULL,
	ultimo_nome VARCHAR (255) NOT NULL,
	data_de_nascimento DATE NOT NULL
);

CREATE TABLE academico.categoria (
	id SERIAL PRIMARY KEY,
	nome VARCHAR (255) NOT NULL
);

CREATE TABLE academico.curso (
	id SERIAL PRIMARY KEY,
	nome VARCHAR (255) NOT NULL,
	categoria_id INTEGER NOT NULL REFERENCES academico.categoria(id)
);

CREATE TABLE academico.aluno_curso (
	aluno_id INTEGER NOT NULL REFERENCES aluno(id),
	curso_id INTEGER NOT NULL REFERENCES curso(id),
	PRIMARY KEY (aluno_id, curso_id)
);

INSERT INTO academico.aluno (primeiro_nome, ultimo_nome, data_de_nascimento) 
		VALUES
			('João', 'Pereira', '1967-05-18'),
			('José', 'Silva', '1988-07-23'),
			('Ronaldo', 'Silva', '1999-04-18'),
			('Maria', 'Aparecida', '2001-07-21'),
			('Abel', 'Nascimento', '2005-10-10'),
			('Maria', 'Joaquina', '2012-01-02'),
			('Francisco', 'Pereira', '2000-02-03');

SELECT * FROM academico.aluno;

INSERT INTO academico.categoria (nome) VALUES ('Front-end'), ('Programação'), ('Bancos de dados'), ('Data Science');

SELECT * FROM academico.categoria;

INSERT INTO academico.curso (nome, categoria_id) 
		VALUES 
			('HTML', 1),
			('CSS', 1),
			('JavaScript', 1),
			('TypeScript', 1),
			('Python', 2),
			('Java', 2),
			('C', 2),
			('PHP', 2),
			('SQL', 3),
			('PostgreSQL', 3),
			('MongoDB', 3),
			('MySQL', 3),
			('Pandas', 4),
			('NumPy', 4),
			('Power BI', 4),
			('Big Data', 4);

SELECT * FROM academico.curso;

INSERT INTO academico.aluno_curso 
		VALUES 
			(1, 3), (2, 7), (3, 12), (4, 6), (5, 11), 
			(6, 9), (7, 2), (1, 14), (2, 4), (3, 8), 
			(4, 13), (5, 6), (6, 11), (7, 15), (1, 5), 
			(2, 10), (3, 1), (4, 16), (5, 9), (6, 3), 
			(7, 8), (1, 12), (2, 15), (3, 6), (4, 5), 
			(5, 13), (6, 7), (7, 11), (1, 9), (2, 1);

SELECT * FROM academico.aluno_curso;

CREATE TEMPORARY TABLE cursos_programacao (
	id_curso INTEGER PRIMARY KEY,
	nome_curso VARCHAR(255) NOT NULL
);

--INSERT...SELECT
INSERT INTO cursos_programacao
SELECT academico.curso.id,
	   academico.curso.nome
  FROM academico.curso
 WHERE categoria_id = 2;

SELECT * FROM academico.curso;
SELECT * FROM cursos_programacao;

--teste de exportação/importação
--a tabela academico.categoria foi exportada como .csv e importada em importacao.categorias
CREATE SCHEMA importacao;

CREATE TABLE importacao.categorias (
	id_categoria INTEGER PRIMARY KEY,
	nome_categoria VARCHAR(255) NOT NULL
);

SELECT * FROM importacao.categorias;

--UPDATE...FROM
UPDATE importacao.categorias 
	SET nome_categoria = 'Programming'
	WHERE id_categoria = 2;

UPDATE importacao.categorias 
	SET nome_categoria = 'Database'
	WHERE id_categoria = 3;

UPDATE importacao.categorias
	SET nome_categoria = nome
	FROM academico.categoria
	WHERE importacao.categorias.id_categoria = academico.categoria.id

SELECT * FROM importacao.categorias ORDER BY id_categoria;