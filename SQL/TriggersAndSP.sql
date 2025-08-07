-------------------------------------- Trigger para actualizar el medallero olimpico --------------------------------------------------------

/*
El trigger trigger_actualizar_medallero es un proceso automatizado que se ejecuta después de que 
un atleta gane una medalla en los Juegos Olímpicos. El objetivo de este trigger es actualizar el 
medallero de cada país, incrementando el conteo de medallas de acuerdo al tipo de medalla obtenida 
(Oro, Plata o Bronce).

Este trigger se activa después de insertar un nuevo registro en la tabla Ganar, la cual registra las 
medallas obtenidas por los atletas en los eventos. 

A partir del atleta que ganó la medalla se obtiene el pais que representa, despues
dependiendo el tipo de medalla se actualiza el medallero de ese país
*/

CREATE OR REPLACE FUNCTION actualizar_medallero() RETURNS TRIGGER AS $$
DECLARE
    pais_atleta VARCHAR(50);
BEGIN
    SELECT NombrePais INTO pais_atleta
    FROM Atleta
    WHERE IdAtleta = NEW.IdAtleta;

    IF NEW.Medalla = 'Oro' THEN
        UPDATE Pais
        SET Oros = Oros + 1
        WHERE NombrePais = pais_atleta;
    ELSIF NEW.Medalla = 'Plata' THEN
        UPDATE Pais
        SET Platas = Platas + 1
        WHERE NombrePais = pais_atleta;
    ELSIF NEW.Medalla = 'Bronce' THEN
        UPDATE Pais
        SET Bronces = Bronces + 1
        WHERE NombrePais = pais_atleta;
    ELSE
        RAISE EXCEPTION 'Tipo de medalla desconocido: %', NEW.Medalla; -- esto en teoria no pasa
    END IF;

	RAISE NOTICE 'Se actualizó el medallero de: %, Del país: %', NEW.Medalla, pais_atleta; -- Solo para verificar el cálculo
    RETURN NEW; 
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_actualizar_medallero
AFTER INSERT ON Ganar
FOR EACH ROW
EXECUTE FUNCTION actualizar_medallero();

-- insert into Ganar (IdAtleta, NombreDis, Categoria, Medalla) values ('Atl-000120', 'Voleibol', 'Equipo', 'Plata');

-------------------------------------- Trigger para calcular el precio de acuerdo a la fase --------------------------------------------------------

/*
trigger_calcular_precio_trigger es un proceso automatizado que calcula el precio final de una entrada, 
basándose en la fase de un evento deportivo dentro de los Juegos Olímpicos. Este trigger se activa antes 
de insertar un nuevo registro en la tabla Entrada, la cual registra la compra de entradas para los eventos
de los Juegos Olímpicos.

El propósito de este trigger es ajustar dinámicamente el precio de la entrada en función de la fase del evento
olímpico. De acuerdo con los requisitos, el precio base de la entrada se incrementa según la fase en la que se
encuentre el evento, siguiendo un porcentaje de aumento que varía a lo largo de las rondas del torneo, por cada
fase nueva se aumenta un 9% sobre el precio original.
*/

CREATE OR REPLACE FUNCTION calcular_precio_entrada() RETURNS TRIGGER AS $$
DECLARE
    fase_evento VARCHAR(20);
    precio_base NUMERIC(10,2);
BEGIN
    SELECT Fase, Precio INTO fase_evento, precio_base
    FROM Evento
    WHERE IdEvento = NEW.IdEvento; 

	-- Por cada fase nueva aumenta un 9% como lo indicaban los requerimientos
    IF fase_evento = 'Ronda preliminar' THEN
        NEW.PrecioFinal := precio_base;
    ELSIF fase_evento = 'Octavos de final' THEN
        NEW.PrecioFinal := precio_base * 1.09;
	ELSIF fase_evento = 'Cuartos de final' THEN
		NEW.PrecioFinal := precio_base * 1.18;
    ELSIF fase_evento = 'Semifinal' THEN
        NEW.PrecioFinal := precio_base * 1.27;
    ELSIF fase_evento = 'Final' THEN
        NEW.PrecioFinal := precio_base * 1.36;
    ELSE
        RAISE EXCEPTION 'Fase desconocida para el evento %', NEW.IdEvento; -- Esto en teoria no pasa.
    END IF;

	 RAISE NOTICE 'Fase: %, Precio Base: %, Precio Calculado: %', fase_evento, precio_base, NEW.PrecioFinal; -- Solo para verificar el cálculo
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_calcular_precio_trigger
BEFORE INSERT ON Entrada
FOR EACH ROW
EXECUTE FUNCTION calcular_precio_entrada();

--Tambien se ejecuta el trigger de verificar cupo
--insert into Entrada (Folio, IdEvento) values ('Folio-123456', 'Evt-000328');

-------------------------------------------Trigger para evitar que el aforo de una localidad se supere ------------------------------------------------
/*
trigger_verificar_cupo_localidad es un proceso automatizado que se ejecuta antes de insertar un nuevo 
registro en la tabla Entrada, la cual almacena la información de las entradas vendidas o asignadas para 
los eventos olímpicos. El objetivo principal de este trigger es verificar si la localidad de un evento 
ha alcanzado su aforo máximo antes de permitir la venta de una nueva entrada en esa localidad.

Si el aforo máximo ha sido alcanzado, el trigger generará una excepción que evitará la inserción de la 
entrada. En caso contrario, continuará con la inserción de la entrada y notificará el aforo restante.
*/
CREATE OR REPLACE FUNCTION verificar_cupo_localidad() RETURNS TRIGGER AS $$
DECLARE
    entradas_vendidas INT;
    aforo_maximo INT;
    aforo_restante INT;
    nom_localidad VARCHAR(50); 
BEGIN
    SELECT nomLocalidad INTO nom_localidad
    FROM Evento
    WHERE IdEvento = NEW.IdEvento;

    -- Obtenemos el aforo máximo de la localidad
    SELECT Aforo INTO aforo_maximo
    FROM Localidad
    WHERE nomLocalidad = nom_localidad;

    -- Contamos las entradas vendidas para la localidad del evento
    SELECT COUNT(*) INTO entradas_vendidas
    FROM Entrada
    WHERE IdEvento = NEW.IdEvento;

    -- Verificamos si el número de entradas vendidas ha alcanzado el aforo máximo de la localidad
    IF entradas_vendidas >= aforo_maximo THEN
        RAISE EXCEPTION 'La localidad ha alcanzado su aforo máximo de % personas para el evento %', aforo_maximo, NEW.IdEvento;
    ELSE
        aforo_restante := aforo_maximo - entradas_vendidas;
        RAISE NOTICE 'Evento %: Aforo total de la localidad "%" es % personas. Aforo restante: % personas.', 
            NEW.IdEvento, nom_localidad, aforo_maximo, aforo_restante;
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_verificar_cupo_localidad
BEFORE INSERT ON Entrada
FOR EACH ROW
EXECUTE FUNCTION verificar_cupo_localidad();

/* El siguiente codigo es para probar que realmente funciona el trigger,
	hacer entradas para una localidad con un aforo llerno no será posible.
DO $$ 
DECLARE
    i INT;
BEGIN
    FOR i IN 2000..2500 LOOP 
        INSERT INTO Entrada (Folio, IdEvento) 
        VALUES (CONCAT('Folio-', LPAD(i::TEXT, 6, '0')), 'Evt-000280'); -- Este evento sucede en la localidad de Mazamitla, tien un aforo para 385 personas
    END LOOP;
END $$;

*/


-------------------------------------------------------SP para registrar un nuevo entrenador----------------------------------------------------------


/*
Registra a un nuevo entrenador en el sistema, verificando previamente que los datos ingresados cumplan
con ciertos criterios de validación. Si los datos son correctos, el procedimiento inserta el nuevo 
registro en la tabla Entrenador. En caso de que algún campo no cumpla con las validaciones, se lanza 
una excepción detallando el error específico.
*/
CREATE OR REPLACE PROCEDURE registrar_entrenador(
    in_IdEntrenador VARCHAR(50),
    in_NombreDis VARCHAR(25),
    in_Categoria VARCHAR(25),
    in_Nombre_Ent VARCHAR(50),
    in_ApellidoP_Ent VARCHAR(20),
    in_ApellidoM_Ent VARCHAR(20),
    in_Nacionalidad_Ent VARCHAR(50),
    in_Nacimiento_Ent DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- Para los campos de nombredis, categoria,
	IF in_IdEntrenador !~ '^Ent-[0-9]{6}$' THEN
        RAISE EXCEPTION 'El IdEntrenador debe tener el formato "Ent-xxxxxx" donde x es un número';
    ELSIF in_Nombre_Ent !~ '^[A-Za-z ]+$' THEN
        RAISE EXCEPTION 'Nombre del entrenador contiene caracteres no permitidos';
    ELSIF in_ApellidoP_Ent !~ '^[A-Za-z ]+$' THEN
        RAISE EXCEPTION 'Apellido paterno contiene caracteres no permitidos';
    ELSIF in_ApellidoM_Ent !~ '^[A-Za-z ]+$' THEN
        RAISE EXCEPTION 'Apellido materno contiene caracteres no permitidos';
    ELSIF in_Nacionalidad_Ent !~ '^[A-Za-z ]+$' THEN
        RAISE EXCEPTION 'Nacionalidad contiene caracteres no permitidos';
    END IF;

    -- Inserción del entrenador si pasa todas las validaciones
    INSERT INTO Entrenador (IdEntrenador, NombreDis, Categoria, Nombre_Ent, ApellidoP_Ent, ApellidoM_Ent, Nacionalidad_Ent, Nacimiento_Ent)
    VALUES (in_IdEntrenador, in_NombreDis, in_Categoria, in_Nombre_Ent, in_ApellidoP_Ent, in_ApellidoM_Ent, in_Nacionalidad_Ent, in_Nacimiento_Ent);
    
    RAISE NOTICE 'Entrenador registrado correctamente';
END;
$$;

--CALL registrar_entrenador('Ent-123456', 'Voleibol', 'Equipo', 'Panchito', 'Davila', 'Perez', 'Mexico', '06/13/1983');
--SELECT * FROM Entrenador WHERE idEntrenador = 'Ent-123456';


-----------------------------------------------------SP para eliminar un juez ----------------------------------------------------------

/*
El procedimiento almacenado eliminar_juez tiene como objetivo eliminar un registro de un juez en la base de datos. 
Antes de realizar la eliminación, se valida que el juez con el IdJuez especificado exista en la tabla Juez. Si el
juez no existe, se lanza una excepción para notificar al usuario del error. En caso de que el juez exista, el 
procedimiento procede a eliminar el registro correspondiente y emite una notificación de éxito.
*/
CREATE OR REPLACE PROCEDURE eliminar_juez(juez_id VARCHAR)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (SELECT IdJuez FROM Juez WHERE IdJuez = juez_id) THEN
        RAISE EXCEPTION 'El juez con ID % no existe', juez_id
        USING HINT = 'Verifica que el ID del juez sea correcto';
    END IF;

    DELETE FROM Juez WHERE IdJuez = juez_id;
    RAISE NOTICE 'El juez con ID % y todas sus referencias han sido eliminadas correctamente', juez_id;
END;
$$;

/*

SELECT * FROM Juez WHERE idJuez = 'Jz-000998';
SELECT * FROM telefonoJuez WHERE idJuez = 'Jz-000998'; -- Hay 2 telefonos
SELECT * FROM correoJuez WHERE idJuez = 'Jz-000998'; -- hay 2 correo
SELECT * FROM supervizarJuez WHERE idJuez = 'Jz-000998'; -- Superviza una disciplina

CALL eliminar_juez('Jz-000998');

*/

-----------------------------------------SP para actualizar el aforo de una localidad----------------------------------------------------------------------

/*
El procedimiento almacenado actualizar_aforo_localidad tiene como objetivo actualizar el aforo 
de una localidad en la base de datos. Este procedimiento recibe como parámetros el nombre de la 
localidad y el nuevo valor de aforo. Antes de realizar la actualización, se valida que la localidad 
exista en la base de datos. Si la localidad no existe, se lanza una excepción. Si la localidad existe, 
el aforo se actualiza correctamente y se emite una notificación con los valores del aforo anterior 
y el nuevo.
*/

CREATE OR REPLACE PROCEDURE actualizar_aforo_localidad(
    in_NomLocalidad VARCHAR(50),
    in_NuevoAforo INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    anteriorAforo INT;
BEGIN
    SELECT Aforo INTO anteriorAforo
    FROM Localidad
    WHERE NomLocalidad = in_NomLocalidad;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'La localidad % no existe', in_NomLocalidad
		USING HINT = 'Verifica que el nombre de la localidad sea correcto';
    END IF;

    UPDATE Localidad
    SET Aforo = in_NuevoAforo
    WHERE NomLocalidad = in_NomLocalidad;

    RAISE NOTICE 'Aforo actualizado correctamente para %: Aforo anterior: %, Aforo actual: %', 
                 in_NomLocalidad, anteriorAforo, in_NuevoAforo;
END;
$$;

--Actualizacion del aforo de la localidad de Tulum
--CALL actualizar_aforo_localidad('Tulum', 1234);
--select * from localidad where nomLocalidad='Tulum';


----------------------------------------------Funcion para obtener la edad de un atleta----------------------------------------------------------

/*
obtener_edad_atleta tiene como objetivo calcular la edad de un atleta a partir de su fecha de nacimiento 
registrada en la base de datos. Este procedimiento recibe como parámetro el ID del atleta y devuelve su 
edad en años. Si el atleta no existe en la base de datos, se lanza una excepción.
*/

CREATE OR REPLACE FUNCTION obtener_edad_atleta(id_atleta VARCHAR)
RETURNS INT AS $$
DECLARE
    edad INT;
    fecha_nacimiento DATE;
BEGIN
    SELECT Nacimiento_Atl INTO fecha_nacimiento
    FROM Atleta
    WHERE IdAtleta = id_atleta;

    IF fecha_nacimiento IS NULL THEN
        RAISE EXCEPTION 'El atleta con Id % no existe.', id_atleta
		USING HINT = 'Verifica que el id ingresado sea correcto';
    END IF;

    edad := DATE_PART('year', AGE(fecha_nacimiento));

    RETURN edad;
END;
$$ LANGUAGE plpgsql;

--SELECT obtener_edad_atleta('Atl-020010'); -- Este no existe
--SELECT obtener_edad_atleta('Atl-000099');

----------------------------------------------Funcion para obtener el total de Medallas de un pais----------------------------------------------------------

/*
La función obtener_medallas_pais tiene como objetivo obtener el total de medallas (Oros, Platas y Bronces) 
ganadas por un país en los Juegos Olímpicos. A partir del nombre del país proporcionado como parámetro, la 
función suma las medallas de cada tipo (Oros, Platas, Bronces) y devuelve el total. Si el país no existe en 
la base de datos, se lanza una excepción con un mensaje de error.
*/

CREATE OR REPLACE FUNCTION obtener_medallas_pais(nombre_pais VARCHAR)
RETURNS INT AS $$
DECLARE
	totalMedallas INT;
BEGIN

	SELECT oros + platas + bronces INTO totalMedallas FROM pais WHERE nombrepais = nombre_pais;
	
	IF NOT FOUND THEN
        RAISE EXCEPTION 'El pais % no existe.', nombre_pais
		USING HINT = 'Verifica la ortografía usada, ingresa el nombre del país en español';
    END IF;
	
	RETURN totalMedallas;
END;
$$ LANGUAGE plpgsql;	

--SELECT obtener_medallas_pais('México');
--SELECT obtener_medallas_pais('Estados Unidos');
--SELECT obtener_medallas_pais('El one piece');




