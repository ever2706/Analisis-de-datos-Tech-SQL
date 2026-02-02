/* Práctica Semana 4 - Ever Ortega - SQL I */
USE testingdb;

/* Pregunta 1 */

SELECT 
 NumeroFactura
 ,FechaFactura
 ,NombreCliente
 ,ProvinciaCliente
 ,NombreProducto
FROM 
 dbo.Facturacion
WHERE 
 ProvinciaCliente = 'Heredia'
 AND MonedaProducto = 'Dolares'
;

/* Pregunta 2 */
SELECT 
 NumeroFactura
 ,FechaFactura
 ,NombreTienda
 ,ProvinciaTienda
FROM 
 dbo.Facturacion
WHERE 
 FechaFactura>='2019-01-01'
 AND FechaFactura<='2019-12-31'
;

/* Pregunta 3 */
SELECT 
 NumeroFactura
 ,NombreCliente
 ,ProvinciaCliente
 ,EdadCliente
FROM 
 dbo.Facturacion
WHERE 
 ProvinciaCliente='Cartago'
 OR ProvinciaCliente='Alajuela'
;

/* Pregunta 4 */
SELECT
	NumeroFactura
	,NombreProducto
	,CantidadProductosComprados
FROM
	dbo.Facturacion
WHERE
	CantidadProductosComprados!=1
;

/* Pregunta 5 */
SELECT
	NumeroFactura
	,NombreTienda
	,ProvinciaTienda
FROM
	dbo.Facturacion
WHERE
	ProvinciaTienda!='San Jose'
;

/* Pregunta 6 */
SELECT
	NumeroFactura
	,NombreProducto
	,MonedaProducto
	,PrecioUnitarioProducto
	,AplicaDescuento
FROM
	dbo.Facturacion
WHERE
	(MonedaProducto='Dolares' AND PrecioUnitarioProducto>=300)
	OR AplicaDescuento='Si'
;

/* Pregunta 7 */
SELECT
	NombreCliente
	,EdadCliente
	,CASE
		WHEN EdadCliente<35 THEN 'Joven'
		WHEN EdadCliente>=35 AND EdadCliente<=45 THEN 'Adulto'
		ELSE 'Mayor'
		END AS RangoEdadCliente
FROM dbo.Facturacion
;

/* Pregunta 8 */
SELECT
	NumeroFactura
	,NombreCliente
	,AplicaDescuento
	,CASE
	WHEN AplicaDescuento='Si' THEN 'Con descuento'
	ELSE 'Sin Descuento'
	END AS EtiquetaDescuento
FROM
	dbo.Facturacion
;

/* Pregunta 9 */
SELECT
	NumeroFactura
	,NombreProducto
	,PrecioUnitarioProducto
	,CantidadProductosComprados
	, PrecioUnitarioProducto*CantidadProductosComprados AS SubtotalSinDescuento
	, CASE
	WHEN AplicaDescuento='Si' THEN PrecioUnitarioProducto*CantidadProductosComprados*0.95
	ELSE PrecioUnitarioProducto*CantidadProductosComprados
	END AS SubtotalFinal
FROM 
	dbo.Facturacion
;
/* Pregunta 10 */

SELECT 
 NombreProducto
 ,MonedaProducto
 ,CASE 
  WHEN MonedaProducto = 'Colones' THEN '₡'
  WHEN MonedaProducto = 'Dolares' THEN '$'
  ELSE 'N/A'
 END AS SimboloMoneda 
FROM 
 dbo.Facturacion;
 

/* Pregunta 11 */
SELECT
	NombreProducto
	,CASE
	WHEN NombreProducto='XBOX' OR NombreProducto='Play Station 4' THEN 'Videojuegos'
	WHEN NombreProducto='Laptop' OR NombreProducto='Pantalla' OR NombreProducto='Equipo de Sonido'  THEN 'Electronica'
	WHEN NombreProducto='Lavadora' OR NombreProducto='Secadora' OR NombreProducto='Refrigeradora' OR NombreProducto='Cocina' THEN 'Hogar'
	ELSE 'Muebles'
	END AS CategoriaProducto
FROM
	dbo.Facturacion
;

/* Pregunta 12 */
SELECT
	NumeroFactura
	,ProvinciaCliente
	,ProvinciaTienda
	,CASE 
	WHEN ProvinciaCliente=ProvinciaTienda THEN 'Misma provincia'
	ELSE 'Provincia diferente'
	END AS CompraMismaProvincia
FROM
	dbo.Facturacion
;

/* Pregunta 13 */

SELECT
	NumeroFactura
	,NombreCliente
	,ProvinciaCliente
	,NombreTienda
	,ProvinciaTienda
FROM
	dbo.Facturacion
WHERE ProvinciaCliente!=ProvinciaTienda AND AplicaDescuento='Si'
;

/* Ejercicios de funciones de agregacion*/

/* Exploración de datos */
Select TOP 5 * from dbo.TransaccionesBancarias 

select distinct moneda from dbo.TransaccionesBancarias


/*Pregunta 1  */
SELECT
	AVG(
	CASE
	WHEN Moneda='Colones' THEN Monto/500.00
	WHEN Moneda='Dolares' THEN Monto
	ELSE 0.00
	END)
	 AS Promedio_Dolarizado_Debitos_2015
FROM
	dbo.TransaccionesBancarias
WHERE
	TipoTransaccion='Debitos'
	AND Año='2015'
;

/*Pregunta 2  */
SELECT
	AVG(
	CASE
	WHEN Moneda='Colones' THEN Monto/500.00
	WHEN Moneda='Dolares' THEN Monto
	ELSE 0.00
	END)
	 AS Promedio_Dolarizado_Creditos_2015
FROM
	dbo.TransaccionesBancarias
WHERE
	TipoTransaccion='Creditos'
	AND Año='2015'
;

/*Pregunta 3  */

/* Promedio dolarizado en debitos 2015: 1997.317819
Promedio dolarizado en créditos 2015: 1960.773529
El promedio dolarizado en 2015 fue mayor para los débitos*/

/*Pregunta 4  */
SELECT
	COUNT(*) AS Numero_Transacciones_Debitos_2016
FROM
	dbo.TransaccionesBancarias
WHERE
	TipoTransaccion='Debitos'
	AND Año='2016'
;


/*Pregunta 5  */

SELECT
	COUNT(*) AS Numero_Transacciones_Creditos_2016
FROM
	dbo.TransaccionesBancarias
WHERE
	TipoTransaccion='Creditos'
	AND Año='2016'
;

/*Pregunta 6  */

/* Cantidad de transacciones debitos 2016: 2075
Cantidad de transacciones creditos 2016: 1056

Los debitos tuvieron más cantidad de transacciones en 2016
*/


/*Pregunta  7 */
SELECT
	COUNT(
		CASE
			WHEN Moneda='Colones' THEN Monto
			WHEN Moneda='Dolares' THEN Monto*500.00
			ELSE 0.00
			END)
			AS Transacciones_Colonizado_Mar2015
	,AVG(
		CASE
			WHEN Moneda='Colones' THEN Monto
			WHEN Moneda='Dolares' THEN Monto*500.00
			ELSE 0.00
		END)
		AS Promedio_Colonizado_Mar2015
	,STDEV(
		CASE
			WHEN Moneda='Colones' THEN Monto
			WHEN Moneda='Dolares' THEN Monto*500.00
			ELSE 0.00
		END)
		AS DesvStand_Colonizado_Mar2015
FROM
	dbo.TransaccionesBancarias
WHERE
	Año='2017' 
	AND Mes='Marzo'
;



/*Pregunta  8 */
SELECT
	SUM(
		CASE
			WHEN Moneda='Colones' THEN Monto/500.00
			WHEN Moneda='Dolares' THEN Monto
			ELSE 0.00
			END)
			AS Total_Dolarizado_Mujeres2018
	,AVG(
		CASE
			WHEN Moneda='Colones' THEN Monto/500.00
			WHEN Moneda='Dolares' THEN Monto
			ELSE 0.00
		END)
		AS Promedio_Dolarizado_Mujeres2018
	,VAR(
		CASE
			WHEN Moneda='Colones' THEN Monto/500.00
			WHEN Moneda='Dolares' THEN Monto
			ELSE 0.00
		END)
		AS Varianza_Dolarizado_Mujeres2018
FROM
	dbo.TransaccionesBancarias
WHERE
	Año='2018' 
	AND Genero='Mujeres'
;


/*Pregunta 9  */
SELECT
	AVG(
	CASE
	WHEN Año='2017' AND Mes='Diciembre' THEN (
												CASE
													WHEN Moneda='Colones' THEN Monto/500.00
													WHEN Moneda='Dolares' THEN Monto
													ELSE 0.00
												END)
	END
	) AS Promedio_Dolarizado_Dic2017
	,AVG(
	CASE
	WHEN Año='2018' AND Mes='Diciembre' THEN (
												CASE
													WHEN Moneda='Colones' THEN Monto/500.00
													WHEN Moneda='Dolares' THEN Monto
													ELSE 0.00
												END)
	END
	) AS Promedio_Dolarizado_Dic2018
FROM
	dbo.TransaccionesBancarias
;

/*Se desarrolla otro approach con subconsultas anidadas, se obtiene el mismo resultado tanto para este approach como para el anterior  */
SELECT
	(SELECT AVG(CASE
					WHEN Moneda='Colones' THEN Monto/500.00
					WHEN Moneda='Dolares' THEN Monto
					ELSE 0.00
				END)
	FROM dbo.TransaccionesBancarias
	WHERE
		Año='2017' 
		AND Mes='Diciembre') AS Promedio_Dolarizado_Dic2017 ,
	(SELECT AVG(CASE
					WHEN Moneda='Colones' THEN Monto/500.00
					WHEN Moneda='Dolares' THEN Monto
					ELSE 0.00
				END)
	FROM dbo.TransaccionesBancarias
	WHERE
		Año='2018' 
		AND Mes='Diciembre') AS Promedio_Dolarizado_Dic2018
;
/*Pregunta  10 */
SELECT
	MAX(CASE
			WHEN Moneda='Colones' THEN Monto
			WHEN Moneda='Dolares' THEN Monto*500.00
			ELSE 0.00
		END) AS Maximo_Monto_Credito_Colonizado_Hombre
FROM
	dbo.TransaccionesBancarias
WHERE
	TipoTransaccion='Creditos'
	AND Genero='Hombres'
;

