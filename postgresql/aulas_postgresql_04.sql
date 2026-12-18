-- estudo de pl
CREATE OR REPLACE FUNCTION primeira_pl() RETURNS INTEGER AS $$ 
	BEGIN
		RETURN 1;
	END;
$$ LANGUAGE plpgsql;

SELECT primeira_pl();

-- uso de variáveis
CREATE OR REPLACE FUNCTION primeira_pl() RETURNS INTEGER AS $$ 
	DECLARE
		primeira_variavel INTEGER DEFAULT 4;
	BEGIN
		primeira_variavel := primeira_variavel * 2;
		RETURN primeira_variavel;
	END;
$$ LANGUAGE plpgsql;

SELECT primeira_pl();

-- sub-blocos
CREATE OR REPLACE FUNCTION primeira_pl() RETURNS INTEGER AS $$ 
	DECLARE
		primeira_variavel INTEGER DEFAULT 4;
	BEGIN
		primeira_variavel := primeira_variavel * 2;
		/*variáveis de sub-blocos são criadas e morrem no sub-bloco, e é por isso que não afeta a variável do bloco 
		principal, mesmo que tenha o mesmo nome*/
		DECLARE
			primeira_variavel INTEGER;
		BEGIN
			primeira_variavel := 150;
		END;
		RETURN primeira_variavel;
	END;
$$ LANGUAGE plpgsql;

SELECT primeira_pl();

-- IF...ELSE
CREATE OR REPLACE FUNCTION salario_ok (instrutor instrutor) RETURNS VARCHAR AS $$ 
	BEGIN
		IF instrutor.salario > 1000 THEN
			RETURN 'Salário OK';
		ELSE
			RETURN 'Precisa de aumento';
		END IF;
	END;
$$ LANGUAGE plpgsql;

SELECT nome, salario, salario_ok(instrutor) FROM instrutor;

-- ELSEIF
DROP FUNCTION salario_ok;
CREATE OR REPLACE FUNCTION salario_ok (id_instrutor INTEGER) RETURNS VARCHAR AS $$ 
	DECLARE
		instrutor instrutor;
	BEGIN
		SELECT * FROM instrutor WHERE id = id_instrutor INTO instrutor;
		
		IF instrutor.salario > 1000 THEN
			RETURN 'Salário OK';
		ELSEIF instrutor.salario = 1000 THEN
			RETURN 'Precisa de aumento';
		ELSE
			RETURN 'Salário baixo';
		END IF;
	END;
$$ LANGUAGE plpgsql;

SELECT nome, salario, salario_ok(instrutor.id) FROM instrutor;

-- CASE...WHEN
CREATE OR REPLACE FUNCTION salario_ok (id_instrutor INTEGER) RETURNS VARCHAR AS $$ 
	DECLARE
		instrutor instrutor;
	BEGIN
		SELECT * FROM instrutor WHERE id = id_instrutor INTO instrutor;
		
		CASE instrutor.salario 
			WHEN 500 THEN
				RETURN 'Salário baixo';
			WHEN 1000 THEN
				RETURN 'Precisa de aumento';
			ELSE
				RETURN 'Salário OK';
		END CASE;
	END;
$$ LANGUAGE plpgsql;

SELECT nome, salario, salario_ok(instrutor.id) FROM instrutor;