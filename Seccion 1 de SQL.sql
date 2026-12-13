Esta es mi primera select
este #
--es #

SELECT order_id, amount
FROM orders;
-- muestra solo 2 columnas de la tabla 

SELECT order_id, customer_id, region, amount, order_status
FROM orders;

SELECT order_id, customer_id, amount
FROM orders;
-- muestra la tabla principal 

SELECT order_id, customer_id, amount AS importe_euros
FROM orders;
-- Me da la tabla de la primera consulta y con AS cambio la etiqueta de la tabla

SELECT order_id, order_status
FROM orders;
-- Mostramos solo estas dos columnas 

SELECT order_id, region, amount
FROM orders;
--Mostramos 3 columnas de la tabla 

SELECT order_id, amount,
       amount * 0.10 AS tasa_simulada
FROM orders;
-- crea una tabla para calcular los valores 

--Ejemplo de la etapa 2 item 4 calcular el 5%
SELECT order_id, amount,
       amount * 0.05 AS recargo_simulado
FROM orders;
-- Sacamos el 5% de la tasa o generamos un recargo por porcentaje

SELECT order_id, order_status, amount
FROM orders
WHERE order_status = 'pending';
-- Nos agrupa los pedidos que se encuentran en estado 'pending' si su variable es igual 

SELECT order_id, order_status, amount
FROM orders 
WHERE order_status like '%pen%';
-- Si estamos buscando una variable y solo conocemos el principio o el final del nombre, usamos like para buscar y el porcentaje busca los valores similares de la tabla con la frase que le demos

SELECT order_id, order_status, amount
FROM orders 
WHERE order_status = 'paid' AND amount >= 100;
-- Filtramos los valores de las variables con un condicional y un operador '>'

SELECT order_id, order_status, amount
FROM orders 
WHERE (order_status = 'pending'
       OR order_status = 'cancelled')
   AND amount >= 50;
-- Ordena los valores que sean igual a pendiente o cancelado y que valor sea mayor o igual a 50 (usando los parentesis solo salen 7)

SELECT order_id, order_status, amount
FROM orders 
WHERE order_status = 'pending'
     OR order_status = 'cancelled'
   AND amount >= 50;
--te da todos los pendientes y luego filtra los mayores a 50, el AND tiene prioridad ante el OR 

SELECT order_id, order_status
FROM orders 
WHERE NOT order_status != 'cancelled'; -- Doble negacion es positivo 

SELECT order_id, order_status
FROM orders 
WHERE order_status != 'cancelled';

SELECT order_id, region
FROM orders;

SELECT order_id, amount
FROM orders 
WHERE amount <= 60;

SELECT order_id as n_pedido,
      customer_id as cliente,
      region as Zona,
      UPPER(order_status) as estado_pedido,
      amount as importe
FROM orders 
WHERE  ( upper(region) = 'SUR'
      AND lower(order_status) = 'pending'
      AND amount >= 60);




