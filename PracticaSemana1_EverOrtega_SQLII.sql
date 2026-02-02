/*
SQL II
Práctica de clase Semana 1
Estudiante:Ever Ortega
*/
USE testingdb;

/*Exploramos las tablas necesarias*/
SELECT TOP 10 *
FROM bikestore.Transferencias;

SELECT TOP 10 *
FROM bikestore.Clientes;


SELECT TOP 10 *
FROM bikestore.Monedas;

/*
Muestre el TOP 10 de clientes (Destinatarios) que mayor invirtieron 
(en términos de montoDolarizado) que se encuentren entre las 
edades de 21 a 29 años*/

WITH Edades AS(
SELECT Codigo,FechaNacimiento
FROM bikestore.Clientes
WHERE DATEDIFF(YEAR,FechaNacimiento,GETDATE()) BETWEEN 21 AND 29),
Montos AS(
SELECT ED.Codigo, 
	SUM(CASE
		WHEN TR.IdMoneda=1 THEN TR.Monto/500
		WHEN TR.IdMoneda=2 THEN TR.Monto
		WHEN TR.IdMoneda=3 THEN (TR.Monto*700)/500
		ELSE 0
	END) AS 'MontoDolarizado'
FROM Edades ED
INNER JOIN bikestore.Transferencias TR
ON TR.IdClienteDestino=ED.Codigo
GROUP BY ED.Codigo)
SELECT * 
FROM Montos
ORDER BY MontoDolarizado DESC;


/*
Muestre el Promedio de Transferencias (en términos de 
montoDolarizado) de los clientes (Originarios) que viven en la 
Provincia de Puntarenas
*/
SELECT TR.IdClienteOrigen,
	AVG(CASE
		WHEN TR.IdMoneda=1 THEN TR.Monto/500
		WHEN TR.IdMoneda=2 THEN TR.Monto
		WHEN TR.IdMoneda=3 THEN (TR.Monto*700)/500
		ELSE 0
	END) AS 'MontoDolarizado'
FROM bikestore.Transferencias TR
INNER JOIN bikestore.Clientes CL
ON TR.IdClienteOrigen=CL.Codigo
WHERE CL.Provincia='Puntarenas'
GROUP BY TR.IdClienteOrigen;
/*
Cuantos Clientes (Originarios) diferentes Transfirieron en la Moneda 
Euros.*/


SELECT COUNT(DISTINCT(TR.IdClienteOrigen)) AS 'CantidadClientesEuros'
FROM bikestore.Transferencias TR
WHERE TR.IdMoneda=3;
/*
 Cuantas Transacciones están en estado Flotantes en los meses de 
Agosto y Setiembre 2020.*/

SELECT COUNT(TR.IdEstadoTransferencia) AS 'TransferenciasFlotantes'
FROM bikestore.Transferencias TR
INNER JOIN bikestore.Estados ES
ON TR.IdEstadoTransferencia=ES.Codigo
WHERE ES.Estado='Flotante' AND (MONTH(TR.FechaHora) BETWEEN 8 AND 9) AND (YEAR(TR.FechaHora)=2020) ;


/*
Ver la Cantidad de Transacciones y el Monto Promedio 
(MontoDolarizado) de las transacciones de Noviembre y Diciembre 
del 2020 hechas en el Banco Nacional*/

SELECT COUNT(*) AS 'Transacciones',
	AVG(CASE
		WHEN TR.IdMoneda=1 THEN TR.Monto/500
		WHEN TR.IdMoneda=2 THEN TR.Monto
		WHEN TR.IdMoneda=3 THEN (TR.Monto*700)/500
		ELSE 0
	END) AS 'PromedioMontoDolarizado'
FROM bikestore.Transferencias TR
INNER JOIN bikestore.Bancos BA
ON TR.IdBanco=BA.Codigo
WHERE (MONTH(TR.FechaHora) BETWEEN 11 AND 12) AND (YEAR(TR.FechaHora)=2020) AND BA.Nombre='Banco Nacional' ;


/*
Comparar la cantidad de Transacciones, la Desviación Estándar y el 
Total (MontoDolarizado) de los Bancos Públicos vs los Bancos 
Privados
*/

SELECT COUNT(*) AS 'Transacciones',
	SUM(CASE
		WHEN TR.IdMoneda=1 THEN TR.Monto/500
		WHEN TR.IdMoneda=2 THEN TR.Monto
		WHEN TR.IdMoneda=3 THEN (TR.Monto*700)/500
		ELSE 0
	END) AS 'MontoDolarizado',
	STDEV(CASE
		WHEN TR.IdMoneda=1 THEN TR.Monto/500
		WHEN TR.IdMoneda=2 THEN TR.Monto
		WHEN TR.IdMoneda=3 THEN (TR.Monto*700)/500
		ELSE 0
	END) AS 'DesviacionEstandar'
FROM bikestore.Transferencias TR
INNER JOIN bikestore.Bancos BA
ON TR.IdBanco=BA.Codigo
WHERE (MONTH(TR.FechaHora) BETWEEN 11 AND 12) AND (YEAR(TR.FechaHora)=2020) AND BA.Tipo='Privado' ;

SELECT COUNT(*) AS 'Transacciones',
	SUM(CASE
		WHEN TR.IdMoneda=1 THEN TR.Monto/500
		WHEN TR.IdMoneda=2 THEN TR.Monto
		WHEN TR.IdMoneda=3 THEN (TR.Monto*700)/500
		ELSE 0
	END) AS 'MontoDolarizado',
	STDEV(CASE
		WHEN TR.IdMoneda=1 THEN TR.Monto/500
		WHEN TR.IdMoneda=2 THEN TR.Monto
		WHEN TR.IdMoneda=3 THEN (TR.Monto*700)/500
		ELSE 0
	END) AS 'DesviacionEstandar'
FROM bikestore.Transferencias TR
INNER JOIN bikestore.Bancos BA
ON TR.IdBanco=BA.Codigo
WHERE (MONTH(TR.FechaHora) BETWEEN 11 AND 12) AND (YEAR(TR.FechaHora)=2020) AND BA.Tipo='Publico' ;

SELECT COUNT(*) AS 'CantidadBancosPublicos'
FROM bikestore.Bancos BA
WHERE BA.Tipo='Publico';

SELECT COUNT(*) AS 'CantidadBancosPrivados'
FROM bikestore.Bancos BA
WHERE BA.Tipo='Privado';
/*Los bancos publicos tienen un monto más alto, con menor desviación y con más transacciónes, por lo que son preferidos sobre los privados, apesar de que hay más bancos privados (6 contra 4) */