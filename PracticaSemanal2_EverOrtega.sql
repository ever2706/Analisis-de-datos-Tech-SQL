USE testingdb;

-- Ejemplo Diapostiva 10
SELECT
	ABS(-9.75) AS ValorAbsoluto
	, CEILING(9.2)AS ValorEnteroSiguiente
	, EXP(15) AS ValorExponencial
	, FLOOR(7.9) AS ValorEnteroMenor
	, LOG(4,2) AS LogaritmoEnBase2
	, PI() AS NumeroPI
	, POWER(4,2) AS Potencia
	, RAND () AS Random_0_1
	, (RAND()*10) AS Random_0_9
	, SQRT(9) AS Raiz_Cuadrada
;

--Ejemplo diapositiva 15
SELECT
	SYSDATETIME() AS FechaHoyExtensa
	, GETDATE() AS FechaHoy
	, YEAR(GETDATE()) AS Año
	, MONTH(GETDATE()) AS Mes
	,DAY(GETDATE()) AS Dia
	, DATEPART(ww,GETDATE()) AS NumeroSemana
	,DATENAME(WEEKDAY,GETDATE()) AS NombreDia
	, DATEADD(MONTH,-2,GETDATE()) AS FechaHaceDosMeses
	,DATEADD(DAY,5,GETDATE()) AS FechaDentroCincoDias
	,DATEADD(YEAR,-1,GETDATE()) AS FechaHaceUnAño
	,DATEFROMPARTS(2000,5,20) AS FechaArmada
	,DATEDIFF(YEAR,DATEFROMPARTS(1989,3,4),GETDATE()) AS Años
	,DATEDIFF(MM,DATEFROMPARTS(2000,5,20),GETDATE()) AS MESES
	,EOMONTH(GETDATE()) AS FinDeMes
	,EOMONTH(GETDATE(),-1) AS FinDeMesAnterior
;

--Ejemplo diapositiva 20
SELECT 
	LEN('Esto es una cadena de texto') as Tamaño
	,LOWER('Esto es una cadena de texto') as Minuscula
	,UPPER('Esto es una cadena de texto') as Mayuscula
	,LTRIM('    Esto es una cadena de texto') as [LTRIM]
	,RTRIM('Esto es una cadena de texto    ') AS [RTRIM]
	,CHARINDEX('cad','Esto es una cadena de texto') AS [CHARINDEX]
	,PATINDEX('%[1-9A-z]%','0000Esto es una cadena de texto') AS [PATINDEX]
	,SUBSTRING('0000Esto es una cadena de texto',5,40) as [SUBSTRING]
	,LEFT('Esto es una cadena de texto',4) as [LEFT]
	,RIGHT('Esto es una cadena de texto',5) AS [RIGHT]
	,REVERSE('Esto es una cadena de texto') AS [REVERSE]
	,REPLACE('Esto es una cadena de texto','texto','caracteres') as [REPLACE]
;

--Código vídeo 6

/*Predicado o prefijo TOP y DISTINCT*/
SELECT
	TOP 50
	*
FROM 
	bikestore.Transferencias;

SELECT
	TOP 50
	*
FROM
	bikestore.Clientes;

SELECT
	TOP 5 PERCENT 
	*
FROM
	bikestore.Clientes;

SELECT 
	DISTINCT 
	Provincia
FROM bikestore.Clientes;

SELECT	
	TOP 50
	*
FROM 
	dbo.Facturacion;

SELECT
	DISTINCT 
	Total
FROM
	dbo.Facturacion;

SELECT
	DISTINCT 
	CodTienda
	,NombreTienda
FROM
	dbo.Facturacion;

SELECT
	DISTINCT 
	MonedaProducto
FROM
	dbo.Facturacion;

/*Funciones sobre tipos de datos Númericos*/
SELECT
	TOP 500
	NumeroFactura
	,(PrecioUnitarioProducto*CantidadProductosComprados) AS Subtotal
	,ROUND(((PrecioUnitarioProducto*CantidadProductosComprados)/1000.00),2) AS SubtotalEnMiles
	,ROUND(PrecioUnitarioProducto/1000.00,2) AS PrecioUnitarioProductoConDecimales
	,POWER(PrecioUnitarioProducto,3) AS PotenciaAla3PrecioUnitarioProducto
FROM	
	dbo.Facturacion;

SELECT
	CEILING(123.7778) AS ForzarSiguienteEntero
	,FLOOR(123.7778) AS ForzarActualEntero
	,ROUND(123.7778,0) AS AplicarReglaRedondeoNormal
	,CEILING(123.1234) AS ForzarSiguienteEntero
	,FLOOR(123.1234) AS ForzarActualEntero
	,ROUND(123.1234,0) AS AplicarReglaRedondeoNormal;

/*Funciones sobre tipos de datos Fechas*/
SELECT
	Codigo
	,FechaNacimiento
	,GETDATE() AS Hoy
	,DATEDIFF(YEAR,FechaNacimiento,GETDATE()) AS AñosDiferencia
	,(DATEDIFF(MONTH,FechaNacimiento,GETDATE())/12) AS MesesDiferencia
	,(DATEDIFF(DAY,FechaNacimiento,GETDATE())/365.25) AS DiasDiferencia
FROM
	bikestore.Clientes;


SELECT
	FechaHora
	,EOMONTH(FechaHora) AS FechaCierreMensual
FROM
	bikestore.Transferencias;

SELECT 
	YEAR(GETDATE()) AS AÑO
	,MONTH(GETDATE()) AS Mes
	,DATEPART(DAYOFYEAR,GETDATE()) AS DiaAño
	,DATENAME(WEEKDAY,GETDATE()) AS DiaSemana
	,DATENAME(MONTH,GETDATE()) AS NombreMes
;
/*Funciones sobre tipos de datos Textuales*/

SELECT
	TOP 5
	CodCliente
	,UPPER(TRIM(NombreCliente)) AS NombreCliente
	,UPPER(REPLACE(Apellidos, '_',' ')) AS Apellidos
	,Apellidos
	,CHARINDEX('_',Apellidos) AS Posicion_Guion_Bajo
	,REPLACE(SUBSTRING(Apellidos,1,CHARINDEX('_',Apellidos)),'_','') AS PrimerApellido
	,REPLACE(SUBSTRING(Apellidos,CHARINDEX('_',Apellidos),LEN(Apellidos)),'_','') AS SegundoApellido
FROM
	fundatec.TemporalPractica1
;



/*Ordenamiento*/
SELECT 
	NumeroFactura
	,FechaFactura
	,MonedaProducto
	,(PrecioUnitarioProducto*CantidadProductosComprados) AS Subtotal
FROM
	dbo.Facturacion
ORDER BY 
	FechaFactura DESC
	,Subtotal
;

SELECT 
	NumeroFactura
	,FechaFactura
	,MonedaProducto
	,(PrecioUnitarioProducto*CantidadProductosComprados) AS Subtotal
FROM
	dbo.Facturacion
ORDER BY 
	 Subtotal DESC
	,FechaFactura
;