SELECT order_id, amount
FROM orders
WHERE amount BETWEEN 60 AND 100;
-- Usamos el intervalo BETWEEN para buscar valores entre un punto a y punto b de esa tabla, desde el mas chico o mas cercano 
--hasta el mas grande o mas lejano

SELECT order_id, region
FROM orders 
WHERE lower(region) IN ('norte')
OR region like 'Es%';
--Usamos IN para buscar valores de una lista de variables existente en una tabla, si no conocemos los valores, aplicamos la,
--condicion OR con like para poder aplicarlo. Si usamos AND no se encontraria. Con like no hace falta correguir porque le da igual las mayusculas o minusculas

SELECT order_id, order_date
FROM orders 
WHERE order_date BETWEEN '2026-10-10'
AND '2026-12-05';
-- Al usar BETWEEN y AND buscamos en la tabla entre un valor hasta otro valor ordenando solo en la busqueda pedida

-- === PRACTICAS Nº1 ===
--EJERCICIO Nº1
SELECT order_id, amount
FROM orders 
WHERE amount BETWEEN 75 AND 110;

--EJERCICIO Nº2
SELECT order_id, region
FROM orders 
WHERE lower(region) IN ('norte', 'sur');
--Or region like 'Sur';

--EJERCICIO Nº3
SELECT customer_id,customer_name
FROM customers c 
WHERE lower(customer_name) LIKE 'b%';
--Muestra solo el elemento de la tabla con inicial B 

--EJERCICIO Nº4
SELECT order_id, order_date
FROM orders 
WHERE order_date BETWEEN '2026-12-04'
AND '2026-12-06';

SELECT order_id, amount -- Mayor importe primero 
FROM orders
ORDER BY amount DESC, order_id ASC
LIMIT 5;
-- Muestra el mayor importe primero y luego mantiene la tabla de mayor a menor 

SELECT order_id, amount -- Los 3 pendientes mas caros 
FROM orders
WHERE order_status = 'pending'
ORDER BY amount DESC, order_id ASC
LIMIT 3;
-- Muestro los 3 pendientes mas caros de la tabla.
--NOTA: LIMIT sin ORDER BY no garantiza que filas seran seleccionadas.

SELECT DISTINCT region -- Regiones presentes
FROM orders
ORDER BY region;
-- recorre la tabla y muestra solo 1 valor de cada uno que se repita, luego la vuelve a recorrer para mostralo en la terminal
-- usar con cautela porque consume mucho recursos

SELECT DISTINCT region, order_status -- Combinacion distintas 
FROM orders
ORDER BY region, order_status;
-- Permite mostrar y recorrer la tabla completa mostrando los valores de dicha tabla, enviando 2 o mas variables

-- === PRACTICAS Nº2 ===
--Nº1
SELECT order_id, amount
FROM orders 
ORDER BY amount DESC, order_id ASC;

--Nº2
SELECT order_id, amount, order_status
FROM orders 
WHERE lower(order_status) = 'paid'
ORDER BY amount DESC, order_id ASC
LIMIT 5;

--Nº3
SELECT order_id, order_status
FROM orders  
ORDER BY order_status DESC, order_id ASC;

--Nº4
SELECT DISTINCT order_id, region,
       order_status AS Estado
FROM orders
ORDER BY region;
-- en veremos porque requiere mas codigo del aprendido
-- Respuestas de preguntas
- Nº1 ¿BETWEEN incluye los extremos?
- Si, si incluye los extremos que le asignemos

- Nº2 
-¿Qué diferencias hay entre ordenar y limitar?
- Su diferencia es que al ordenar se realiza mediante escala bien sea alfabetica, numeral, ascendente o descendente. mientras que limitar solo muestra muestra los primeros 5 valores de la tabla, o mas valores dependiendo de a cuantos queremos mostrar y como. para luego limitarse solo a esa condicion.

- Nº3
- ¿DISTINCT region y DISTINCT region, estado devuelven necesariamente las mismas filas?
- No, DISTINCT region solo muestra las filas con un valor unico sin repeticiones, mientras que DISTINCT region, estado. Muestra una fila combinada entre region y estado sin eliminar de la tabla de valores.

SELECT customer_id, customer_name, email -- Dectetar correos ausentes
FROM customers
WHERE email IS NULL; -- Siempre lleva IS , sino no detecta nada
-- Al ejecutarlo vemos que contiene valores nulos en el Email

SELECT customer_id, customer_name -- Correos registrados
FROM customers
WHERE email IS NOT NULL
ORDER BY customer_id;
-- Muestra una fila de 6 donde no garantiza que el correo sea valido

SELECT customer_id,
COALESCE(email, 'Sin correo') AS contacto -- mostrar un aviso 
FROM customers
WHERE customer_id IN (1, 6);
--NOTA: coalesce rellena los valores faltantes de una tabla sin poner nulos, el cual debe estar alineado al tipo de variable que se está usando.
--Nota:Ausente no significa cero
--* Importe 0: conocemos el importe y vale cero.
--* Importe NULL: falta información.
--* Sustituir un importe desconocido por 0 puede alterar las métricas.
--Criterio analítico
--Antes de sustituir un dato, pregunta qué significa su ausencia

-- === Practicas Nº3 ===

--Nº1
SELECT customer_id, customer_name, email -- Dectetar correos ausentes
FROM customers
WHERE email IS NULL;
-- Con el NULL logramos dar con los correos faltantes

--Nº2
SELECT customer_id, customer_name -- Correos registrados
FROM customers
WHERE email IS NOT NULL
ORDER BY customer_id;
-- Muestra los clientes con correos registrados

--Nº3
SELECT customer_id,customer_name, email
FROM customers 
WHERE lower(email) LIKE '%@example.com';
-- Muestro los correos que terminen en @example... usando el % para valores desconocidos.

--Nº4
SELECT customer_id, customer_name,
COALESCE(email, 'Sin correo') AS contacto -- mostrar un aviso 
FROM customers
--Muestro todos los clientes con sus alias

--nº5
SELECT order_id, order_status, amount AS 'importe' -- Dectetar correos ausentes
FROM orders
WHERE amount IS NULL;
-- No se refelja nada, porque no hay pedidos con importe null

-- === RETO INDIVIDUAL === 

--Petición de negocio
--Prioriza los tres pedidos pendientes más caros de Sur o Norte, con importe entre 60 y
--150 euros (incluidos). Identifica también los clientes sin correo.

SELECT order_id AS id_pedido, customer_id AS Cliente, 
       region, amount AS 'importe',              -- Orden estable con Alias (AS) incluidos.
       order_status AS Estado
FROM orders 
WHERE (region = 'Sur'
      OR region = 'Norte') -- Filtra solo para mostrar los valores sur y norte
     AND amount BETWEEN 60 AND 150 -- Establece de que extremo a que extremo se hace la medicion
     AND order_status = 'pending' -- Indica que solo se tomaran los valores con variable pending
ORDER BY amount DESC -- Acomoda la tabla de mayor a menor 
LIMIT 3;  -- Limita a solo 3 filas en la terminal

-- Paso dos 
SELECT customer_id AS id_cliente,
       customer_name AS Nombre_cliente,
       email -- Detectar correos ausentes
FROM customers
WHERE email IS NULL;
-- Con el NULL logramos dar con los correos faltantes

-- == Conclusiones ==
- Se ejecutan las filas solicitados cambiando sus nombres de alias en las columnas por unos de mayor entendimiento, luego se agrupa 
para mostrar solo los valores entre un extremo y otro, luego su estado y por ultimo limitamos a solo 3 filas en la terminal.

- Con el correo al filtrar para saber si existen filas con valores nulos logramos visualisar y establecer que faltan datos,
tambien se cambian las Alias de los nombres predeterminados de las columnas teniendo mayor entendimiento.

1. Diferencia entre BETWEEN e IN
BETWEEN filtra un rango continuo entre dos valores (un mínimo y un máximo), incluyendo ambos extremos (>= inicio AND <= fin). Sirve para números, fechas o rangos alfabéticos.

IN filtra una lista discreta de valores específicos (equivale a encadenar varias condiciones = con OR). Es ideal cuando buscas coincidencias exactas con un conjunto concreto de elementos.

2. ¿Por qué LIMIT necesita un criterio de orden (ORDER BY)?
Una tabla en SQL no tiene un orden garantizado por defecto a menos que uses ORDER BY. Si aplicas LIMIT sin ORDER BY, el motor de base de datos puede devolver filas distintas en distintas ejecuciones o según cómo estén almacenados/leídos los datos. Con ORDER BY defines exactamente cuáles son los "primeros" o "últimos" registros antes de cortar con LIMIT.

3. ¿Qué representa una fila tras SELECT DISTINCT region?
Cada fila devuelta representa un valor único (sin duplicados) de la columna region presente en los datos consultados. Es decir, aunque en la tabla haya 50 pedidos de "Norte", SELECT DISTINCT region mostrará "Norte" una sola vez (y si hay valores NULL en esa columna, también puede aparecer como un valor distinto según el comportamiento de DISTINCT sobre nulos).   
Curso COMPLETO de SQL y BASES DE DATOS Desde Cero para PRINCIPIANTES

4. ¿Por qué email = NULL no funciona?
En SQL, NULL representa un valor desconocido o inexistente, no un dato concreto. Por eso, compararlo con = no evalúa como verdadero ni falso, sino como desconocido (UNKNOWN), por lo que no filtra las filas esperadas. Para comprobar si falta el correo, se debe usar email IS NULL (o email IS NOT NULL para los que sí tienen valor).

5. ¿COALESCE modifica los datos originales?
No. COALESCE(expr1, expr2, ...) devuelve el primer valor no NULL de la lista en el resultado de la consulta (o expresión), sin alterar ni sobrescribir los datos guardados en la tabla. Para cambiar los datos almacenados de forma permanente habría que usar una sentencia como UPDATE.