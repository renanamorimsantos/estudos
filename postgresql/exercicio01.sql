CREATE TABLE aluno (
	id SERIAL PRIMARY KEY,
	primeiro_nome VARCHAR (255) NOT NULL,
	ultimo_nome VARCHAR (255) NOT NULL,
	data_de_nascimento DATE NOT NULL
);

CREATE TABLE categoria (
	id SERIAL PRIMARY KEY,
	nome VARCHAR (255) NOT NULL
);

CREATE TABLE curso (
	id SERIAL PRIMARY KEY,
	nome VARCHAR (255) NOT NULL,
	categoria_id INTEGER NOT NULL REFERENCES categoria(id)
);

CREATE TABLE aluno_curso (
	aluno_id INTEGER NOT NULL REFERENCES aluno(id),
	curso_id INTEGER NOT NULL REFERENCES curso(id),
	PRIMARY KEY (aluno_id, curso_id)
);

INSERT INTO aluno (primeiro_nome, ultimo_nome, data_de_nascimento) 
		VALUES
			('João', 'Pereira', '1967-05-18'),
			('José', 'Silva', '1988-07-23'),
			('Ronaldo', 'Silva', '1999-04-18'),
			('Maria', 'Aparecida', '2001-07-21'),
			('Abel', 'Nascimento', '2005-10-10'),
			('Maria', 'Joaquina', '2012-01-02'),
			('Francisco', 'Pereira', '2000-02-03');

SELECT * FROM aluno;

INSERT INTO categoria (nome) VALUES ('Front-end'), ('Programação'), ('Bancos de dados'), ('Data Science');

SELECT * FROM categoria;

INSERT INTO curso (nome, categoria_id) 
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

SELECT * FROM curso;

INSERT INTO aluno_curso 
		VALUES 
			(1, 3), (2, 7), (3, 12), (4, 5), (5, 16), 
			(6, 9), (7, 2), (1, 14), (2, 4), (3, 8), 
			(4, 13), (5, 6), (6, 11), (7, 15), (1, 5), 
			(2, 10), (3, 1), (4, 16), (5, 9), (6, 3), 
			(7, 8), (1, 12), (2, 15), (3, 6), (4, 2), 
			(5, 13), (6, 7), (7, 11), (1, 9), (2, 1);

SELECT * FROM aluno_curso;

--Apresente o relatório que exiba a categoria mais requisitada:
SELECT categoria.nome,
	   COUNT(categoria.id) AS contagem_categorias
	FROM categoria
	JOIN curso ON curso.categoria_id = categoria.id
	JOIN aluno_curso ON aluno_curso.curso_id = curso.id
GROUP BY 1
ORDER BY contagem_categorias DESC
LIMIT 1