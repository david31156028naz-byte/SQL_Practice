6. Funciones de agregación
Resumen los datos: contar, sumar, promediar, mínimo, máximo.

COUNT() — cuántos registros hay:

1
SELECT COUNT(*) FROM peliculas;
Ejecutar
Prueba modificar la consulta
COUNT(*)
25
AVG() — promedio:

1
SELECT AVG(duracion_minutos) FROM peliculas;
Ejecutar
Prueba modificar la consulta
AVG(duracion_minutos)
141.76
MAX() y MIN():

1
SELECT MAX(valoracion), MIN(valoracion) FROM peliculas;
Ejecutar
Prueba modificar la consulta
MAX(valoracion)	MIN(valoracion)
9.2	7
SUM() — suma total:

1
SELECT SUM(recaudacion_millones) FROM peliculas;
Ejecutar
Prueba modificar la consulta
SUM(recaudacion_millones)
24752.6


7. JOIN — Combinar tablas
Hasta ahora hemos mirado una tabla cada vez. Pero la información está repartida: los títulos están en peliculas y los nombres de los directores en directores. JOIN es el 'pegamento' que une ambas.

El problema: la información está separada
Si pides SELECT * FROM peliculas verás una columna director_id con números (1, 2, 3...). Esos números no dicen nada por sí solos: son una referencia a la fila con ese id en la tabla directores. Pruébalo:
SELECT titulo, director_id FROM peliculas LIMIT 5;

Y ahora mira la tabla directores. El id 3 es Christopher Nolan:
SELECT id, nombre FROM directores LIMIT 5;

La clave que conecta las tablas
peliculas.director_id apunta a directores.id. A esa pareja de columnas se le llama clave foránea (foreign key) y clave primaria (primary key). JOIN simplemente le dice a SQL: 'empareja cada fila de peliculas con la fila de directores cuyo id coincida'.

Tu primer JOIN, paso a paso
1) Elijo la tabla principal: FROM peliculas. 2) La uno con la otra: JOIN directores. 3) Digo cómo se emparejan: ON peliculas.director_id = directores.id. 4) Elijo qué columnas quiero ver.
SELECT peliculas.titulo, directores.nombre
FROM peliculas
JOIN directores ON peliculas.director_id = directores.id;

¿Por qué escribir tabla.columna?
Al unir tablas puede haber columnas con el mismo nombre en las dos (por ejemplo id, o nombre). Escribir el nombre de la tabla delante evita que SQL se confunda: peliculas.id no es lo mismo que directores.id.

Alias: apodos para no escribir tanto
Un alias es un nombre corto para una tabla o una columna. Se pone con AS (en las tablas AS es opcional). En vez de escribir 'peliculas' diez veces, la llamamos p; a 'directores', d. La consulta hace exactamente lo mismo, pero se lee mucho mejor:

SELECT p.titulo, d.nombre
FROM peliculas AS p
JOIN directores AS d ON p.director_id = d.id;

Los alias también sirven para renombrar columnas en el resultado (útil para que la tabla se entienda). Fíjate en las cabeceras del resultado:
SELECT p.titulo AS pelicula,
       d.nombre AS director,
       p.año AS estreno
FROM peliculas p
JOIN directores d ON p.director_id = d.id
LIMIT 10;

JOIN + WHERE + ORDER BY
Una vez unidas las tablas, puedes filtrar y ordenar como siempre. La condición del emparejamiento va en ON; el filtro de las filas que quieres ver, en WHERE.
SELECT p.titulo, d.nombre AS director, p.valoracion
FROM peliculas p
JOIN directores d ON p.director_id = d.id
WHERE p.genero = 'Ciencia Ficción'
ORDER BY p.valoracion DESC;

Unir tres tablas (relación muchos a muchos)
Una película tiene varios actores y un actor sale en varias películas. Por eso existe la tabla intermedia peliculas_actores, que sólo guarda parejas de ids. Se encadenan dos JOIN:
SELECT p.titulo, a.nombre AS actor
FROM peliculas p
JOIN peliculas_actores pa ON p.id = pa.pelicula_id
JOIN actores a ON a.id = pa.actor_id
ORDER BY p.titulo;

LEFT JOIN: conservar las filas sin pareja
JOIN normal (INNER) descarta las filas que no encuentran pareja. LEFT JOIN mantiene todas las de la tabla izquierda y rellena con NULL. Sirve, por ejemplo, para ver qué directores no tienen películas en la base:
SELECT d.nombre, p.titulo
FROM directores d
LEFT JOIN peliculas p ON p.director_id = d.id
WHERE p.id IS NULL;

Práctica opcional 1 (fácil)
Muestra el título de cada película junto a la nacionalidad de su director. Usa alias p y d. Escribe tu consulta aquí debajo y ejecútala:
-- Pista: SELECT p.titulo, d.nacionalidad ...
SELECT p.titulo, d.nacionalidad
FROM peliculas p
JOIN directores d ON p.director_id = d.id;

Práctica opcional 2 (fácil)
Renombra las columnas del resultado a 'pelicula' y 'director' usando AS, y ordena alfabéticamente por película.
SELECT p.titulo AS pelicula, d.nombre AS director
FROM peliculas p
JOIN directores d ON p.director_id = d.id
ORDER BY pelicula;

Práctica opcional 3 (media)
Muestra sólo las películas dirigidas por directores canadienses, con su valoración, de mayor a menor.
SELECT p.titulo, d.nombre AS director, p.valoracion
FROM peliculas p
JOIN directores d ON p.director_id = d.id
WHERE d.nacionalidad = 'Canadiense'
ORDER BY p.valoracion DESC;

Práctica opcional 4 (media)
¿En qué películas aparece Leonardo DiCaprio? Necesitas los tres JOIN y un WHERE sobre el nombre del actor.
SELECT p.titulo
FROM peliculas p
JOIN peliculas_actores pa ON p.id = pa.pelicula_id
JOIN actores a ON a.id = pa.actor_id
WHERE a.nombre = 'Leonardo DiCaprio';

Práctica opcional 5 (reto)
Cuenta cuántas películas ha dirigido cada director y muestra sólo los que tienen más de una. Combina JOIN con COUNT y GROUP BY.
SELECT d.nombre AS director, COUNT(*) AS num_peliculas
FROM peliculas p
JOIN directores d ON p.director_id = d.id
GROUP BY d.nombre
HAVING COUNT(*) > 1
ORDER BY num_peliculas DESC;

Errores típicos
· Olvidar el ON: obtienes el producto cartesiano (todas las combinaciones posibles, cientos de filas sin sentido). · Emparejar columnas equivocadas (p.id = d.id en vez de p.director_id = d.id). · Definir un alias y luego escribir el nombre completo de la tabla: si pones FROM peliculas p, ya no puedes usar peliculas.titulo, debes usar p.titulo.
8. CREATE TABLE
Crea una nueva tabla en la base de datos.

1CREATE TABLE premios (
  id INTEGER,
  nombre TEXT
);



