/* QUIZ 1
Curso: SQL I
Estudiante: Ever Ortega Calderón */

USE testingdb;

/*En un SELECT sobre alguna de las tablas del esquema BikeStore, aplique un ordenamiento por una columna de la tabla sin combinar con GROUP BY */


/*Exploramos alguna tabla del esquema bikestore para */
SELECT *
FROM bikestore.Clientes;

/* Ordenamos la tabla Clientes del esquema bikestore según la fecha de nacimiento */

SELECT *
FROM bikestore.Clientes
ORDER BY FechaNacimiento;

/*En un SELECT sobre alguna de las tablas del esquema BikeStore, aplique un ordenamiento por al menos dos columnas de la tabla sin combinar con GROUP BY*/

/* Ordenamos la tabla Clientes del esquema bikestore según la fecha de nacimiento y la provincia */

SELECT * 
FROM bikestore.Clientes
ORDER BY Provincia,FechaNacimiento;

/*En un SELECT sobre alguna de las tablas del esquema BikeStore, aplique una regla sobre al menos una columna utilizando el Control de Flujos CASE*/

/*Vamos a clasificar a los clientes del esquema bikestore según su fecha de nacimiento en la generación que le corresponda: perdida, grandiosa, silenciosa, boomers,x,
millenials,centenials*/

SELECT * ,
	CASE 
	WHEN YEAR(FechaNacimiento)<1920 THEN NULL
	WHEN YEAR(FechaNacimiento)>=1920 AND YEAR(FechaNacimiento)<=1945 THEN 'Silenciosa'
	WHEN YEAR(FechaNacimiento)>=1946 AND YEAR(FechaNacimiento)<=1964 THEN 'Boomers'
	WHEN YEAR(FechaNacimiento)>=1965 AND YEAR(FechaNacimiento)<=1980 THEN 'X'
	WHEN YEAR(FechaNacimiento)>=1981 AND YEAR(FechaNacimiento)<=1999 THEN 'Millenials'
	WHEN YEAR(FechaNacimiento)>=2000 AND YEAR(FechaNacimiento)<=2019 THEN 'Centenials'
	ELSE NULL
	END AS 'Generacion'
FROM bikestore.Clientes
;
/*En un SELECT sobre alguna de las tablas del esquema BikeStore, use al menos tres funciones de agregado sin combinar con GROUP BY*/

/*Se explora la tabla transferencias del esquema bikestore */
SELECT 
*
FROM bikestore.Transferencias;

/*Se explora cual Id representa cada moneda*/
SELECT *
FROM bikestore.Monedas;

/*Se cuenta la cantidad de transferencias, el promedio del monto dolarizado y la desviación estandar de dicho monto, para ello utilizamos una CTE para calcular el 
monto dolarizado*/

WITH Montos_dolarizados AS (
SELECT 
	CASE 
		WHEN IdMoneda=1 THEN Monto/500
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN Monto*1.2
		ELSE NULL
		END AS 'Monto_Dolarizado'
FROM bikestore.Transferencias)

SELECT COUNT(*) AS 'Cantidad_transferencias', AVG(Monto_Dolarizado) AS 'Promedio_Monto', STDEV(Monto_Dolarizado) AS 'Desviacion_Estandar'
FROM Montos_dolarizados;

/*Se explora otro approach sin la utilización del CTE, sin embargo se prefiere el CTE por sencillez de lectura y se evita repetición de sentencias */
SELECT 
	AVG(CASE 
		WHEN IdMoneda=1 THEN Monto/500
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN Monto*1.2
		ELSE NULL
		END) AS 'Promedio_Monto',
	COUNT(CASE 
		WHEN IdMoneda=1 THEN Monto/500
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN Monto*1.2
		ELSE NULL
		END) AS 'Cantidad_transferencias',
		STDEV(CASE 
		WHEN IdMoneda=1 THEN Monto/500
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN Monto*1.2
		ELSE NULL
		END) AS 'Desviacion_Estandar'
FROM bikestore.Transferencias;

/*En un SELECT sobre alguna de las tablas del esquema BikeStore, realice un Agrupamiento por solo una columna de la tabla seleccionada.*/

/* Agrupamos los clientes de la tabla Clientes del esquema bikestore según la Provincia para conocer la cantidad de cada locación*/

SELECT Provincia, COUNT(Provincia) AS 'Cantidad_Por_Provincia'
FROM bikestore.Clientes
GROUP BY Provincia;