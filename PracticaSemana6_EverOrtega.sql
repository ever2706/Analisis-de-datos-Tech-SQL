/* Práctica final SQL I
Estudiante: Ever Ortega */


/*
Practica Final SQL I(Tabla Facturacion)
1. Muestre por Producto (Columnas CodProducto y NombreProducto) 
La cantidad (Columna CantidadProductosComprados) Facturada en 
el año 2017. */
USE testingdb;


 /* Exploramos la tabla facturación */

 SELECT TOP 10 *
 FROM dbo.Facturacion;

 /* Revisamos las monedas de la tabla facturación*/

 SELECT distinct(MonedaProducto)
FROM dbo.Facturacion;

SELECT CodProducto, NombreProducto, SUM(CantidadProductosComprados) AS CantidadProductosComprados
FROM dbo.Facturacion
WHERE YEAR(FechaFactura)=2017
GROUP BY CodProducto, NombreProducto;

/*2. En el 2018, Cuantas Lineas (Filas de la Tabla) se Facturaron con 
Descuento y Cuantas No.*/

SELECT AplicaDescuento,COUNT(*) AS CantidadLineas
FROM dbo.Facturacion
WHERE YEAR(FechaFactura)=2018
GROUP BY AplicaDescuento;


/*
3. En el año 2019, Indique La Suma de la Cantidad (Columna 
CantidadProductosComprados) Facturada según la Moneda*/
SELECT MonedaProducto, SUM(CantidadProductosComprados) AS CantidadProductosComprados_PorMoneda
FROM dbo.Facturacion
WHERE YEAR(FechaFactura)=2019
GROUP BY MonedaProducto;

/*4. Haga un Campo Calculado para determinar el MontoIVA donde se 
calcule el 15% del Total (El Total es se calcula así: 
PrecioUnitarioProducto * CantidadProductosComprados)*/

SELECT *, (PrecioUnitarioProducto*CantidadProductosComprados*0.15) AS MontoIVA
FROM dbo.Facturacion;

/*5. Haga un Campo Calculado que aplique la siguiente regla para 
calcular el MontoDescuento:
• Si la Columna AplicaDescuento = ‘SI’ se calcula el 5% del Total
• Si la Columna AplicaDescuento = ‘No’ devuelve el valor 0 (cero)*/

SELECT *,
	CASE
		WHEN AplicaDescuento='Si' THEN PrecioUnitarioProducto*CantidadProductosComprados*0.05
		WHEN AplicaDescuento='No' THEN 0.00
		ELSE NULL
		END AS 'MontoDescuento'
FROM dbo.Facturacion;


/*6. Haga un Campo Calculado que permite obtener el TotalFinal bajo la 
siguiente regla:
• ( (PrecioUnitarioProducto * CantidadProductosComprados) + MontoIVA (Calculado en el punto 4) ) - MontoDescuento (Calculado en el punto 5) */

SELECT *,
	CASE
		WHEN AplicaDescuento='Si' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15 - PrecioUnitarioProducto*CantidadProductosComprados*0.05
		WHEN AplicaDescuento='No' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15
		ELSE NULL
		END AS 'TotalFinal'
FROM dbo.Facturacion;

/* 7. Agrupe el total Facturado Por Moneda y por Productos  (CodProducto y Nombre), adicionalmente Ordénelos para visualizar 
primero Los Productos que más vendieron en sus Respectivas  Monedas */

SELECT MonedaProducto,CodProducto,NombreProducto,
	SUM(CASE
		WHEN AplicaDescuento='Si' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15 - PrecioUnitarioProducto*CantidadProductosComprados*0.05
		WHEN AplicaDescuento='No' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15
		ELSE NULL
		END ) AS 'TotalFinal'
FROM dbo.Facturacion
GROUP BY MonedaProducto,CodProducto,NombreProducto
ORDER BY MonedaProducto,TotalFinal DESC;

/* 8. Cual es el Promedio del TotalFinal Facturado por Año y por  Moneda?*/
SELECT YEAR(FechaFactura) AS AñoFactura, MonedaProducto,
	AVG(CASE
		WHEN AplicaDescuento='Si' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15 - PrecioUnitarioProducto*CantidadProductosComprados*0.05
		WHEN AplicaDescuento='No' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15
		ELSE NULL
		END ) AS 'PromedioTotalFinal'
FROM dbo.Facturacion
GROUP BY YEAR(FechaFactura),MonedaProducto;

/*
9. Cual es el mejor Vendedor de acuerdo al Promedio del TotalFinal Facturado en Moneda Dolares?*/
SELECT TOP 1 NombreVendedor,
	AVG(CASE
		WHEN AplicaDescuento='Si' AND MonedaProducto='Dolares' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15 - PrecioUnitarioProducto*CantidadProductosComprados*0.05
		WHEN AplicaDescuento='No' AND MonedaProducto='Dolares' THEN PrecioUnitarioProducto*CantidadProductosComprados*1.15
		WHEN AplicaDescuento='Si' AND MonedaProducto='Colones' THEN (PrecioUnitarioProducto*CantidadProductosComprados*1.15 - PrecioUnitarioProducto*CantidadProductosComprados*0.05)/500
		WHEN AplicaDescuento='No' AND MonedaProducto='Colones' THEN (PrecioUnitarioProducto*CantidadProductosComprados*1.15)/500
		ELSE NULL
		END ) AS 'PromedioTotalFinal_Dolares'
FROM dbo.Facturacion
GROUP BY NombreVendedor
ORDER BY PromedioTotalFinal_Dolares DESC;


/*
Practica Final SQL I (Tablas Banco, Clientes, Estados, Monedas y Transferencias)
• Agrupe las transacciones por los Estado de Transferencias e muestre los siguientes datos para las transacciones hechas en Colones en el 
Mes de Noviembre 2020:
• Id Estado
• Cantidad de Transacciones Hechas
• Promedio de acuerdo al Monto*/

/* Exploramos la tabla Transacciones*/

SELECT TOP 10 *
FROM bikestore.Transferencias;

/* Revisamos cual IdMoneda corresponde a colones */

SELECT *
FROM bikestore.Monedas;

SELECT IdEstadoTransferencia,COUNT(*) AS 'CantidadTransaccionesHechas', AVG(Monto) AS 'PromedioMonto'
FROM bikestore.Transferencias
WHERE IdMoneda=1 AND YEAR(FechaHora)=2020 AND MONTH(FechaHora)=11
GROUP BY IdEstadoTransferencia;

/*
Practica Final SQL I (Tablas Banco, Clientes, Estados, 
Monedas y Transferencias)
• Realice una consulta donde pueda hacer un campo calculado con el Alias
“MontoDolarizado” y con el Control de Flujos CASE, aplique la siguiente
regla:- Transferencias en Dolares, se mantiene el monto tal cual- Transferencias en Colones, se dolarizan con el siguiente tipo de cambio: 
550.25,- Transferencias en Euros, primero se pasa a Colones con el siguiente tipo
de cambio: 720.13 y luego se pasa a Dolares (Dolariza) con el tipo de 
cambio 550.25
Pista: Guiarse con la columna idMoneda como identificador de la tabla 
Transferencias para aplicar la regla.*/

SELECT * ,
	CASE 
		WHEN IdMoneda=1 THEN  Monto/550.25
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN (Monto*720.13)/550.25
		ELSE NULL
	END AS 'MontoDolarizado'
FROM bikestore.Transferencias;

/*
Practica Final SQL I (Tablas Banco, Clientes, Estados,  Monedas y Transferencias)
• Agrupe las transferencias por moneda y muestre los siguientes datos:
• IdMonedaPromedioDolarizado
• DesviacionEstandarDolarizado (Utilizando unicamente MontoDolarizado)
• CantidadTransferencias*/

SELECT IdMoneda,
	AVG(CASE 
		WHEN IdMoneda=1 THEN  Monto/550.25
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN (Monto*720.13)/550.25
		ELSE NULL
	END) AS 'IdMonedaPromedioDolarizado',
	STDEV(CASE 
		WHEN IdMoneda=1 THEN  Monto/550.25
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN (Monto*720.13)/550.25
		ELSE NULL
	END) AS 'DesviacionEstandarDolarizado',
	COUNT(*) AS 'CantidadTransferencias'
FROM bikestore.Transferencias
GROUP BY IdMoneda;

/*
• Obtenga el comportamiento de transferencias por cada Banco, me interesa saber:
• IdBanco
• PromedioDolarizado (MontoDolarizado)
• TransferenciaMinimaDolarizada (MontoDolarizado)
• TransferenciaMaximaDolarizada (MontoDolarizado)*/

SELECT IdBanco,
	AVG(CASE 
		WHEN IdMoneda=1 THEN  Monto/550.25
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN (Monto*720.13)/550.25
		ELSE NULL
	END) AS 'PromedioDolarizado',
	MIN (CASE 
		WHEN IdMoneda=1 THEN  Monto/550.25
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN (Monto*720.13)/550.25
		ELSE NULL
	END) AS 'TransferenciaMinimaDolarizada',
	MAX (CASE 
		WHEN IdMoneda=1 THEN  Monto/550.25
		WHEN IdMoneda=2 THEN Monto
		WHEN IdMoneda=3 THEN (Monto*720.13)/550.25
		ELSE NULL
	END) AS 'TransferenciaMaximaDolarizada'
FROM bikestore.Transferencias
GROUP BY IdBanco;

/*
Practica Final SQL I (Tablas Banco, Clientes, Estados, Monedas y Transferencias)
• Muestre un Reporte de todas las Transferencias en estado
“Procesado”, el reporte debe tener los siguientes datos:
• Nombre del Banco
• Nombre del Cliente Destinatario
• Apellido 1 del Cliente Destinatario
• Apellido 2 del Cliente Destinatario
• Moneda de la Transferencia
• Estado de la Transferencia
• Monto de la Transferencia
*/

/* Exploramos las diferentes tablas */

SELECT TOP 10 *
FROM bikestore.Bancos;

SELECT TOP 10 *
FROM bikestore.Clientes;

SELECT TOP 10 *
FROM bikestore.Estados;

SELECT TOP 10 *
FROM bikestore.Transferencias;


SELECT  BA.Nombre,CL.Nombre,CL.PrimerApellido,CL.SegundoApellido,MO.Descripcion, ES.Estado,TR.Monto
FROM bikestore.Bancos BA
INNER JOIN bikestore.Transferencias TR
ON BA.Codigo= TR.IdBanco
INNER JOIN bikestore.Clientes CL
ON CL.Codigo=TR.IdClienteDestino
INNER JOIN bikestore.Monedas MO
ON MO.Id=TR.IdMoneda
INNER JOIN bikestore.Estados ES
ON ES.Codigo=TR.IdEstadoTransferencia
WHERE TR.IdEstadoTransferencia=1;

