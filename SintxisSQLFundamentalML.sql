USE ventas_tecnologia


--Escribe una consulta que devuelva solo los nombres de los productos y su precio, ordenados de forma alfabética por nombre.
SELECT producto, precio_unitario 
FROM ventas_tecnologia
ORDER BY producto ASC;

--Obtén todas las ventas realizadas en el país 'Colombia' donde el precio_unitario sea mayor a 500.
SELECT id_venta, producto, categoria, precio_unitario,cantidad,fecha, pais
FROM ventas_tecnologia
WHERE pais = 'Colombia' AND precio_unitario > 500;

--Identifica si hay registros donde la categoria sea NULL (compañeros del equipo de ingeniería a veces olvidan este campo).
SELECT id_venta, producto, categoria, precio_unitario,cantidad,fecha, pais
FROM ventas_tecnologia
WHERE categoria IS NULL ;

--Calcula el total de ingresos (cantidad * precio_unitario) por cada categoria.
--Nombra a la columna resultante como ingresos_totales usando un alias.
SELECT categoria, SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas_tecnologia
GROUP BY categoria;

--Muestra solo las categorías que han generado más de $10,000 en ingresos totales.
SELECT categoria, SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas_tecnologia
GROUP BY categoria
HAVING ingresos_totales > 10000
