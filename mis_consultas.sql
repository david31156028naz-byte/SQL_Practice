-- SESIÓN 01 · Escribe aquí tus consultas

-- P1: 
Nº1 SELECT order_id, amount
    FROM orders;
 - Mos muestra una tabla con valores ordenados en base a su pedido, en una fila contenemos un número decimal el cual no corresponde a una unidad entera para ser cantidad.

Nº2 SELECT order_id, customer_id, region, amount, order_status
    FROM orders;
- En la tabla observamos las columnas donde: region y order_status son en formato texto (string) y order_id, customer_id y amount son en formato numeral o (INT).
Nº3 SELECT order_id, customer_id, amount
    FROM orders;
    -- muestra la tabla principal
- No, no es un error porque customer_id muestra la cantidad de pedido que puede realizar un mismo cliente identificado con el valor que aparece en order_id.
Nº4 Lista, seleccionamos en la carpeta a la derecha, la subcarpeta con nombre de tabla, luego click derecho sobre customer. donde se abrira un archivo central y en la pestaña superios pasamos a uno que dice diagrama donde se muestra las lineas que conectan customer con orders.
Nº5 Amount no indica la cantidad de pedidos porque representa numeros enteros y numeros decimales dando a entender que no corresponde a una columna de etiqueta sino a valor como puede ser el importe de una cantidad

-- P2.1
Nº1 SELECT order_id, order_status
FROM orders;

Nº2 SELECT order_id, region, amount
FROM orders;
--Mostramos 3 columnas de la tabla 

Nº3 SELECT order_id, customer_id, amount AS importe_euros
FROM orders;
-- Me da la tabla de la primera consulta y con AS cambio la etiqueta de la tabla
- Con AS cambiamos temporalmente los nombres de las columnas de la tabla para tener un mayor entendimiento
-- P2.2
Nº4 --Ejemplo de la etapa 2 item 4 calcular el 5%
SELECT order_id, amount,
       amount * 0.05 AS recargo_simulado
FROM orders;
-- Sacamos el 5% de la tasa o generamos un recargo por porcentaje 
- Usando los operadores y estructurando el porcentaje con ejemplos como; (0.10,0.50...) Y con AS para renombrar temporalmente la columna 

Nº5 
- La diferencia es que si seleccionamos una columna solo nos dara los valores que contiene sin cambiar nada, mientras que al aplicar calculos se efectua una operaciones matematica a dichos valores dentro de la columna generando que nos de el resultado de esas operaciones asignadas.



-- P3.1

Nº1 SELECT order_id, order_status, amount
FROM orders 
WHERE order_status = 'paid' AND amount >= 100;
-- Filtramos los valores de las variables con un condicional y un operador '>'
- Este codigo nos muestra solo los valores mayores a ese importe y cuyo valor denro de la columna sea 'paid'.  si solo queremos mostrar el 'paid' sin aplicar el filtro ejecutamos el codigo sin el AND.

Nº2 SELECT order_id, region
FROM orders;
- Esto nos muestra el contenido d elementos en las columnas de region.

Nº3 SELECT order_id, amount
FROM orders 
WHERE amount <= 60;
- Con la condicion de WHERE le pedimos que solo nos muestre los importes que sean menores o igual a 60

Nº4 SELECT order_id, order_status, amount
FROM orders 
WHERE order_status = 'paid' AND amount >= 100;
-- Filtramos los valores de las variables con un condicional y un operador '>'
- Con este codigo le pido a la tabla los valores superiores a 100 y que tome de la columna order_status solo la variable 'paid'usando un condicional WHERE Y AND.

Nº5 SELECT order_id, order_status, amount
FROM orders 
WHERE (order_status = 'pending'
       OR order_status = 'cancelled')
   AND amount >= 50;
-- Ordena los valores que sean igual a pendiente o cancelado y que valor sea mayor o igual a 50 (usando los parentesis solo salen 7)
- Or se usa para condicionar 2 o mas valores siempre que se cumpla lac condiciones, su uso requiere de parentesis, ya que, si no se usa el AND tiene prioridad ante el OR, por ello hay que establecer correctamente su orden.

- Tambien si lo usas asi:
SELECT order_id, order_status, amount
FROM orders 
WHERE order_status = 'pending'
     OR order_status = 'cancelled'
   AND amount >= 50;
- • El operador AND tiene mayor prioridad que el OR (igual que la multiplicación sobre la suma en matemáticas). Por lo tanto,  agrupa internamente la segunda parte así:
WHERE order_status = 'pending' OR (order_status = 'cancelled' AND amount >= 50)
• Resultado: Te devuelve todos los pedidos que estén en estado pending (incluso si cuestan 1 o 10), sumados a los pedidos que estén cancelled y que además cuesten 50 o más.

-- Reto final

- Nº1 SELECT order_id as n_pedido,
      customer_id as cliente,
      UPPER(region) as Zona,
      order_status as estado_pedido,
      amount as importe
FROM orders 
WHERE  ( upper(region) = 'SUR'
      AND lower(order_status) = 'pending'
      AND amount >= 60);
- Usando el UPPER al cambiar de nombre  de la columna generamos que todos los valores dentro de esa columna pasen a ser mayusculas, luego aplicamos un filtro para mostrar solo los valores que estan asignados a la zona Sur para luego filtrarlos a mayores a 60.
102	1	SUR	pending	75.0
106	2	SUR	pending	60.0
110	1	SUR	pending	150.0

**Interpretacion**
- Al hacer este filtrado y renombrado de la tabla SQL originali logramos una mejor lectura para la persona destinada, filtramos a los valores de interes que se han pedido
- Tambien aprendemos a movernos entre la tabla con codigo aplicado para cada cosa logrando asi generar cambios temporales permitiendo una lectura rapida.
