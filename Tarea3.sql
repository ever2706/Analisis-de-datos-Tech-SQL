USE testingdb;

/* Inspeccionamos la tabla clientes de bikestore */

SELECT TOP 10 * 
FROM bikestore.Clientes;

/* Para la tarea uno se realizó el siguiente ejercicio el cual muestra un ejemplo de un subquery:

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

/* Se muestra el siguiente ejemplo de un subquery correlacionado en el cual vamos a obtener la información de los clientes los cuales su edad es mayor al promedio de su
provincia de la tabla Clientes del esquema bikestore. Para ello se utiliza una subconsulta correlacionada la cual calcula el promedio de su provincia para cada fila, es
correlacionada porque utiliza un valor de la consulta externa*/

SELECT c1.Codigo,c1.Nombre,c1.PrimerApellido,c1.SegundoApellido,c1.Provincia,c1.FechaNacimiento, DATEDIFF(YEAR,FechaNacimiento,GETDATE()) AS Edad
FROM bikestore.Clientes c1
WHERE(SELECT AVG(DATEDIFF(YEAR,c2.FechaNacimiento,GETDATE()))
FROM bikestore.Clientes c2
WHERE c2.Provincia = c1.Provincia
) < DATEDIFF(YEAR,c1.FechaNacimiento,GETDATE())
;
