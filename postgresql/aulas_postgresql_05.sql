-- Estudo de loops
-- Sem loop
CREATE FUNCTION tabuada(numero INTEGER) RETURNS SETOF INTEGER AS $$ 
	BEGIN
		RETURN NEXT numero * 1;
		RETURN NEXT numero * 2;
		RETURN NEXT numero * 3;
		RETURN NEXT numero * 4;
		RETURN NEXT numero * 5;
		RETURN NEXT numero * 6;
		RETURN NEXT numero * 7;
		RETURN NEXT numero * 8;
		RETURN NEXT numero * 9;
	END;
$$ LANGUAGE plpgsql;

SELECT tabuada(3);

-- com loop
CREATE FUNCTION tabuada_loop(numero INTEGER) RETURNS SETOF INTEGER AS $$ 
	DECLARE
		multiplicador INTEGER DEFAULT 1;
	BEGIN
		LOOP
			RETURN NEXT numero * multiplicador;
			multiplicador := multiplicador + 1;
			EXIT WHEN multiplicador = 10;
		END LOOP;
	END;
$$ LANGUAGE plpgsql;

SELECT tabuada_loop(7);

-- saída aprimorada
CREATE OR REPLACE FUNCTION tabuada_loop_saida(numero INTEGER) RETURNS SETOF VARCHAR AS $$ 
	DECLARE
		multiplicador INTEGER DEFAULT 1;
	BEGIN
		LOOP
			RETURN NEXT numero || ' x ' || multiplicador || ' = ' || numero * multiplicador;
			multiplicador := multiplicador + 1;
			EXIT WHEN multiplicador = 10;
		END LOOP;
	END;
$$ LANGUAGE plpgsql;

SELECT tabuada_loop_saida(16);

-- com loop WHILE
CREATE OR REPLACE FUNCTION tabuada_loop_saida(numero INTEGER) RETURNS SETOF VARCHAR AS $$ 
	DECLARE
		multiplicador INTEGER DEFAULT 1;
	BEGIN
		WHILE multiplicador < 10 LOOP
			RETURN NEXT numero || ' x ' || multiplicador || ' = ' || numero * multiplicador;
			multiplicador := multiplicador + 1;
		END LOOP;
	END;
$$ LANGUAGE plpgsql;

SELECT tabuada_loop_saida(11);

-- com loop FOR
CREATE OR REPLACE FUNCTION tabuada_loop_saida(numero INTEGER) RETURNS SETOF VARCHAR AS $$ 
	BEGIN
		FOR multiplicador IN 1..9 LOOP
			RETURN NEXT numero || ' x ' || multiplicador || ' = ' || numero * multiplicador;
			multiplicador := multiplicador + 1;
		END LOOP;
	END;
$$ LANGUAGE plpgsql;

SELECT tabuada_loop_saida(24);