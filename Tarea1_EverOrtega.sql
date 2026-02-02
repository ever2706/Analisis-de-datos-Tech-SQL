USE testingdb;

/* Inspeccionamos la tabla clientes de bikestore */

SELECT TOP 10 * 
FROM bikestore.Clientes;

/* 
En un SELECT sobre alguna de las tablas del esquema BikeStore, aplique un filtro que contenga al menos una vez el operador lógico "AND"

Vamos a obtener la información de los clientes que sean de Cartago y cuya edad sea menor de 30 años*/

SELECT *
FROM bikestore.Clientes
WHERE Provincia='Cartago' AND DATEDIFF(YEAR,FechaNacimiento,GETDATE())<30;

/* En un SELECT sobre alguna de las tablas del esquema BikeStore, aplique un filtro que contenga al menos una vez el operador lógico "OR"
 
 Vamos a obtener los nombres y apellidos de los clientes que sean de Alajuela o de Cartago*/

SELECT Nombre,PrimerApellido,SegundoApellido,Provincia
FROM bikestore.Clientes
WHERE Provincia='Cartago' or Provincia='Alajuela'
;


/*En un SELECT sobre alguna de las tablas del esquema BikeStore, Utilice al menos dos función de tipo de dato Fecha.
 
 Vamos a obtener la información de lo clientes que tengan más de 40 años y que hayan nacido en el mes del día de la madre en Costa Rica, es decir, agosto*/

SELECT * 
FROM bikestore.Clientes
WHERE DATEDIFF(YEAR,FechaNacimiento,GETDATE())>40 AND DATEPART(MONTH,FechaNacimiento)=8
;

/* Inspeccionamos la tabla stocks del esquema bikestore*/
SELECT TOP 5 *
FROM bikestore.stocks;

/*En un SELECT sobre alguna de las tablas del esquema BikeStore, Utilice al menos una función de tipo de dato Numérica.

Vamos a suponer que para cada tienda se necesita provisionar la cantidad de producto que se necesita ingresar para el siguiente mes,
para la tienda 1 se provisiona el menor entero próximo de 1/3 del stock actual,
para la tienda 2 2/3 y para la tienda 3 1/2. Finalmente se agrupará por producto para saber en total cuando debe de provisionar la organizacion para cada producto
y se ordena según el product_id para mejor visualización
 */



SELECT product_id,
		SUM(CASE 
			WHEN store_id=1 THEN FLOOR(quantity/3)
			WHEN store_id=2 THEN FLOOR((quantity*2)/3)
			WHEN store_id=3 THEN FLOOR (quantity/2)
			ELSE NULL
		END) AS CantidadProvisionada
FROM bikestore.stocks
GROUP BY product_id
ORDER BY product_id
;

 /* En un SELECT sobre alguna de las tablas del esquema BikeStore, Utilice al menos dos función de tipo de dato Textual.

 Vamos a suponer un escenario en el que es necesario pasar los nombres y apellidos de los clientes (en la tabla clientes) a minúscula a excepción de la primera letra,
 pero además es requerido que se eliminen segundos nombres, conservando unicamente el primero, por lo que vamos a extraer la información de los clientes realizando
 estas modificaciones. Para ello se utiliza una subconsulta la cual su función principal es eliminar segundos nombres y posteriormente sobre este resultado
 se realiza una consulta que pone unicamente la primer letra del nombre y los apellidos en mayúscula
*/


SELECT CA.Codigo,CONCAT(
	UPPER(SUBSTRING(CA.Nombre,1,1)),
	LOWER(SUBSTRING(CA.Nombre,2))
	) AS Nombre, CONCAT(
	UPPER(SUBSTRING(CA.PrimerApellido,1,1)),
	LOWER(SUBSTRING(CA.PrimerApellido,2))
	) AS PrimerApellido, CONCAT(
	UPPER(SUBSTRING(CA.SegundoApellido,1,1)),
	LOWER(SUBSTRING(CA.SegundoApellido,2))
	) AS SegundoApellido,CA.Provincia,CA.FechaNacimiento
FROM(
SELECT Codigo, LEFT(Nombre,CHARINDEX(' ' ,Nombre)-1) as Nombre, LEFT(PrimerApellido,CHARINDEX(' ',PrimerApellido)-1) AS PrimerApellido,
LEFT(SegundoApellido,CHARINDEX(' ',SegundoApellido)-1) AS SegundoApellido, Provincia, FechaNacimiento
FROM bikestore.Clientes) AS CA
;


