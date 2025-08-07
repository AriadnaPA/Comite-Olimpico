--1. cantidad de atletas registrados por disciplina, se muestran en orden descendente; --

SELECT c.NombreDis, c.Categoria, COUNT(c.IdAtleta) AS CantidadAtletas
FROM Competir c
GROUP BY c.NombreDis, c.Categoria 
ORDER BY CantidadAtletas DESC;

--2. cantidad de asistentes por disciplina y por localidad
-- Son pocos asistentes porque hay 50 disciplinas y como 500 localidades, pero funciona.

SELECT e.NombreDis, e.Categoria, e.NomLocalidad, COUNT(en.Folio) AS CantidadAsistentes
FROM Evento e
JOIN Entrada en ON e.IdEvento = en.IdEvento
GROUP BY e.NombreDis, e.Categoria, e.NomLocalidad
ORDER BY CantidadAsistentes DESC;

-- 3. La información de todos los atletas que hayan ganado alguna medalla. Asi como un conteo de las medallas
--     de oro, plata y bronce que ganaron. La información debera ser ordenada con respecto a las medallas, es
--     decir primero oro, despues plata y al final bronce.

SELECT A.IdAtleta, A.Nombre_Atl, G.Medalla, COUNT(*) AS TotalMedallas
FROM Atleta A JOIN Ganar G ON A.IdAtleta = G.IdAtleta 
GROUP BY A.IdAtleta, A.Nombre_Atl, G.Medalla
ORDER BY 
    CASE 
        WHEN G.Medalla = 'Oro' THEN 1 
        WHEN G.Medalla = 'Plata' THEN 2
        WHEN G.Medalla = 'Bronce' THEN 3
    END;

--4.árbitros que se tuvieron por disciplina;

SELECT G.NombreDis, G.Categoria, A.IdArbitro, A.Nombre_Arbitro
FROM SupervizarArbitro G
JOIN Arbitro A ON G.IdArbitro = A.IdArbitro
ORDER BY G.NombreDis, A.IdArbitro;

--5. atletas que tiene a su cargo cada entrenador;

SELECT E.IdEntrenador, E.Nombre_Ent, A.IdAtleta, A.Nombre_Atl
FROM Atleta A
JOIN Entrenador E ON E.IdEntrenador = A.IdEntrenador
ORDER BY E.IdEntrenador, A.Nombre_Atl;

--6. ganancias que se tuvieron por cada competencia celebrada;
-- Además se enlistan la cantidad de boletos vendidos y se ordena respecto a las ganancias

SELECT E.IdEvento, E.NombreDis, E.Categoria, COUNT(En.Folio) AS TotalBoletosVendidos,
SUM(En.PrecioFinal) AS Ganancias
FROM Evento E
JOIN Entrada En ON E.IdEvento = En.IdEvento
GROUP BY E.IdEvento, E.NombreDis, E.Categoria
ORDER BY Ganancias DESC;

-- 7. entrenadores que nacieron en Enero, junto con su edad actual y tal que la cantidad de atletas que tiene a cargo es mayor a 1:

SELECT E.IdEntrenador, E.Nombre_Ent, EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM E.Nacimiento_Ent) AS Edad_Actual,
COUNT(A.IdAtleta) AS Atletas_A_Cargo
FROM Entrenador E
JOIN Atleta A ON A.IdEntrenador = E.IdEntrenador
WHERE EXTRACT(MONTH FROM E.Nacimiento_Ent) = 1
GROUP BY E.IdEntrenador
HAVING COUNT(A.IdAtleta) > 1  
ORDER BY Edad_Actual DESC;  -- Ordena por edad, de mayor a menor

-- 8. Entrenadores y Atletas, que compartan el apellido y que se encuentren participando en la misma disciplina.
--    Deberan ordenar la información a partir del apellido paterno.

SELECT A.IdAtleta, E.IdEntrenador, A.ApellidosP_atl, A.ApellidosM_atl, E.ApellidoP_ent,E.ApellidoM_ent, C.NombreDis, C.Categoria
FROM Atleta A
JOIN Competir C ON A.IdAtleta = C.IdAtleta 
JOIN Disciplina D ON D.NombreDis = C.NombreDis AND D.Categoria = C.Categoria
JOIN Entrenador E ON E.NombreDis = C.NombreDis 
WHERE apellidosp_atl = apellidop_ent OR apellidosM_atl = apellidoM_ent 
ORDER BY A.ApellidosP_Atl; 

-- 9. Los Jueces y Entrenadores que tengan la misma nacionalidad pero que no se encuentren participando en
--    el mismo evento.


-- Atributos seleccionados para verificar que la consulta realmente funciona.
SELECT J.idJuez, E.idEntrenador,
	   SJ.nombreDis AS disciplinaJuez, SJ.categoria AS categoriaJuez,
	   E.nombreDis AS disciplinaEntrenador, E.categoria AS categoriaEntrenador,
	   J.Nacionalidad_juez, E.Nacionalidad_ent
FROM Juez J 
JOIN SupervizarJuez SJ ON J.IdJuez = SJ.IdJuez
JOIN Disciplina D ON SJ.nombreDis = D.nombreDis AND SJ.categoria = D.categoria
JOIN Entrenador E ON E.nombreDis != D.nombreDis AND E.categoria != D.categoria
WHERE J.Nacionalidad_juez = E.Nacionalidad_ent;




-- 10. Para cada nueva fase eliminatoria, se necesita saber la informaci ́on de los atletas que estan compitiendo en esa
--fase.

SELECT A.IdAtleta,A.nombre_Atl, A.ApellidosP_atl, A.ApellidosM_atl, A.nombrePais,E.nombreDis, E.Categoria, E.fase
FROM Atleta A
JOIN Participar P ON A.IdAtleta = P.IdAtleta
JOIN Evento E ON E.IdEvento = P.IdEvento
ORDER BY 
    CASE 
        WHEN E.fase = 'Final' THEN 1
        WHEN E.fase = 'Semifinal' THEN 2
        WHEN E.fase = 'Cuartos de final' THEN 3
		WHEN E.fase = 'Octavos de final' THEN 4
		WHEN E.fase = 'Ronda preliminar' THEN 5
        ELSE 4 -- esto no deberia pasar
    END;

-- 11. atletas que han participado en más de una disciplina, junto con las disciplinas en las que han competido:

SELECT A.IdAtleta, A.Nombre_Atl, STRING_AGG(DISTINCT C.NombreDis, ', ') AS Disciplinas
FROM Atleta A
JOIN Competir C ON A.IdAtleta = C.IdAtleta
GROUP BY A.IdAtleta, A.Nombre_Atl
HAVING COUNT(DISTINCT C.NombreDis) > 1
ORDER BY LENGTH(STRING_AGG(DISTINCT C.NombreDis, ', ')) DESC;  -- Ordenamos por la longitud de las disciplinas

-- 12. Todos los eventos que no han vendido entradas a partir del proximo mes, para las categorias 
-- futbol, basquetbol, atletismo, natación y Tenis

SELECT E.IdEvento, E.NombreDis, E.Categoria, E.Fecha
FROM Evento E
LEFT JOIN Entrada En ON E.IdEvento = En.IdEvento
WHERE En.Folio IS NULL
AND E.Fecha > CURRENT_DATE - INTERVAL '1 month'
AND E.nombreDIs IN ('Fútbol', 'Básquetbol', 'Atletismo', 'Natación', 'Tenis')
ORDER BY E.Fecha DESC;

-- 13. atletas sin medallas, incluyendo la disciplina en la que perdió, se ordena respecto al nombre del atleta.

SELECT A.IdAtleta, A.Nombre_Atl, C.NombreDis, C.Categoria
FROM Atleta A
JOIN Competir C ON A.IdAtleta = C.IdAtleta
LEFT JOIN Ganar G ON A.IdAtleta = G.IdAtleta
WHERE G.IdAtleta IS NULL
ORDER BY A.Nombre_Atl;

--14.Atletas que participan en una disicplina en especifico, en este caso Natación

SELECT A.IdAtleta, A.Nombre_Atl
FROM Atleta A
WHERE EXISTS (
    SELECT 1
    FROM Participar P
	JOIN Evento E ON E.IdEvento = P.IdEvento
    WHERE P.IdAtleta = A.IdAtleta AND E.NombreDis = 'Natación'
)
ORDER BY A.Nombre_Atl;


-- 15. Todos los eventos que patrocina Televisa.

SELECT E.IdEvento, E.NombreDis, E.Categoria
FROM Patrocinador P
JOIN Disciplina D ON P.nombreDis = D.nombreDIs AND P.categoria = D.Categoria 
JOIN Evento E ON E.nombreDIs = D.nombreDis AND E.Categoria = D.Categoria
WHERE P.patrocinador = 'Televisa'  -- Reemplaza con el nombre del patrocinador
ORDER BY E.NombreDis;


-- 16. Lista de disciplinas que patrocinan los patrocinadores.


SELECT Patrocinador P, COUNT(DISTINCT P.nombreDis) AS TotalDisciplinas,
	   STRING_AGG(DISTINCT P.NombreDis, ', ') AS Disciplinas
FROM Patrocinador P
GROUP BY P.Patrocinador
HAVING COUNT(DISTINCT NombreDis) > 2;
		





