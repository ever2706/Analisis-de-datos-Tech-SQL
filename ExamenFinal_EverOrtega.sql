/* Examen Final
SQL I
Estudiante: Ever Ortega Calderón */

USE testingdb;


/*
Realice un agrupamiento de los datos para ver el comportamiento de la información por las siguientes variables: Nombre Banco,
Estado de Transferencias y Moneda (Colones, Dólares, Euros) esto para los clientes Destinatarios que recibieron transferencias en
Julio, Agosto y Setiembre del 2020: 
• Nombre Banco
• Estado de Transferencia
• Moneda de la Transferencia
• Cantidad de Transferencias Hechas
• Promedio Total del Monto de las Transferencias Hechas
*/

/*Primeramente se exploran las tablas necesarias */
SELECT TOP 10 *
FROM bikestore.Transferencias;

SELECT TOP 10 *
FROM bikestore.Bancos;

SELECT TOP 10 *
FROM bikestore.Monedas;

SELECT TOP 10 *
FROM bikestore.Estados;

SELECT TOP 10 *
FROM bikestore.Clientes;


/*Se selecciona la información necesaria uniendo las tablas de Tranferencias, Bancos, Estados, Monedas del esquema bikestore */
SELECT BA.Nombre AS 'Banco', ES.Estado, MO.Descripcion AS 'Moneda', COUNT(*) as 'Cantidad de transferencias', ROUND(AVG(TR.Monto),2) 'Promedio del monto transferido'
FROM bikestore.Transferencias TR
INNER JOIN bikestore.Bancos BA
ON  TR.IdBanco=BA.Codigo
INNER JOIN bikestore.Estados ES
ON TR.IdEstadoTransferencia=ES.Codigo
INNER JOIN bikestore.Monedas MO
ON MO.Id=TR.IdMoneda
WHERE MONTH(TR.FechaHora) IN (7,8,9) AND YEAR(TR.FechaHora)=2020
GROUP BY BA.Nombre, ES.Estado, MO.Descripcion;

/*
En base a la siguiente imagen (Siguiente Página), realice un campo calculado para identificar la Generación de los Clientes de acuerdo a
sus fechas de nacimiento, de ésta manera, pueda agrupar por este mismo campo calculado (Generación Clientes) para saber para
todos los clientes Originarios que realizaron transacciones en Colones y en los meses de Julio, Setiembre y Noviembre del 2020 la
siguiente información:
• Generación Cliente (Baby Boomer, Generación X, Millennials, etc)
• Promedio del Monto de Transferencia
• Monto Máximo de Transferencia
• Desviación Estándar del Monto de Transferencia
• Promedio de la Edad de los Clientes
*/

SELECT 
	CASE
		WHEN YEAR(CL.FechaNacimiento)>=1930 AND YEAR(CL.FechaNacimiento)<=1948 THEN 'Niños de la posguerra'
		WHEN YEAR(CL.FechaNacimiento)>=1949 AND YEAR(CL.FechaNacimiento)<=1968 THEN 'Baby boomer'
		WHEN YEAR(CL.FechaNacimiento)>=1969 AND YEAR(CL.FechaNacimiento)<=1980 THEN 'Generación X'
		WHEN YEAR(CL.FechaNacimiento)>=1981 AND YEAR(CL.FechaNacimiento)<=1993 THEN 'Millenials'
		WHEN YEAR(CL.FechaNacimiento)>=1994 AND YEAR(CL.FechaNacimiento)<=2010 THEN 'Generación Z'
		WHEN YEAR(CL.FechaNacimiento)>=2011 THEN 'Alfa'
		ELSE NULL
	END AS 'Generación Clientes',
	ROUND(AVG(TR.Monto),2) AS 'PromedioMonto',MAX(TR.Monto) AS 'MaximoMonto',ROUND(STDEV(TR.Monto),2) AS 'DesvEstandar', 
	AVG(YEAR(GETDATE())-YEAR(CL.FechaNacimiento)) AS 'PromedioEdad'
FROM bikestore.Transferencias TR
INNER JOIN bikestore.Clientes CL
ON TR.IdClienteOrigen=CL.Codigo
INNER JOIN bikestore.Monedas MO
ON MO.Id=TR.IdMoneda
WHERE MO.Descripcion='Colones' AND MONTH(TR.FechaHora) IN (7,9,11) AND YEAR(TR.FechaHora)=2020
GROUP BY CASE
		WHEN YEAR(CL.FechaNacimiento)>=1930 AND YEAR(CL.FechaNacimiento)<=1948 THEN 'Niños de la posguerra'
		WHEN YEAR(CL.FechaNacimiento)>=1949 AND YEAR(CL.FechaNacimiento)<=1968 THEN 'Baby boomer'
		WHEN YEAR(CL.FechaNacimiento)>=1969 AND YEAR(CL.FechaNacimiento)<=1980 THEN 'Generación X'
		WHEN YEAR(CL.FechaNacimiento)>=1981 AND YEAR(CL.FechaNacimiento)<=1993 THEN 'Millenials'
		WHEN YEAR(CL.FechaNacimiento)>=1994 AND YEAR(CL.FechaNacimiento)<=2010 THEN 'Generación Z'
		WHEN YEAR(CL.FechaNacimiento)>=2011 THEN 'Alfa'
		ELSE NULL
	END;

/*
Sobre la tabla Transferencias, Realice un SELECT donde debe crear un campo calculado llamado MontoDolarizado aplicando el Control
de Flujos CASE, bajo la siguiente regla: 
• Transferencias en Dolares, se mantiene el monto tal cual
• Transferencias en Colones,se dolarizan con el siguiente tipo de cambio:
515.37
• Transferencias en Euros, primero se pasa a Colones con elsiguiente tipo de
cambio: 720.13 y luego se pasa a Dolares(Dolariza) con el tipo de cambio
515.37*/SELECT TR.*,	CASE		WHEN MO.Descripcion='Colones' THEN TR.Monto/515.37		WHEN MO.Descripcion='Dolares' THEN TR.Monto		WHEN MO.Descripcion='Euros' THEN TR.Monto*720.13/515.37	END AS 'MontoDolarizado'FROM bikestore.Transferencias TRINNER JOIN bikestore.Monedas MOON TR.IdMoneda=Id;/*Agrupe lastransferencias que recibieron los Clientes Destinatarios en el mes de Octubre 2020 y genere la siguiente información por Cliente
• Nombre Cliente Destinatario
• Código Cliente Destinatario
• Sumatoria del Monto Dolarizado (El mismo del Punto 5)
• Monto Mínimo del Monto Dolarizado (El mismo del Punto 5)
• Cantidad Distinta de Bancos donde Recibieron la Transferencia*/SELECT CL.Nombre, TR.IdClienteDestino,	SUM(CASE		WHEN MO.Descripcion='Colones' THEN TR.Monto/515.37		WHEN MO.Descripcion='Dolares' THEN TR.Monto		WHEN MO.Descripcion='Euros' THEN TR.Monto*720.13/515.37	END) AS 'SumaMontoDolarizado',	MIN(CASE		WHEN MO.Descripcion='Colones' THEN TR.Monto/515.37		WHEN MO.Descripcion='Dolares' THEN TR.Monto		WHEN MO.Descripcion='Euros' THEN TR.Monto*720.13/515.37	END) AS 'MinimoMontoDolarizado',	COUNT(DISTINCT(TR.IdBanco)) AS 'CantidadDistintaBancos'FROM bikestore.Transferencias TRINNER JOIN bikestore.Monedas MOON TR.IdMoneda=MO.IdINNER JOIN bikestore.Clientes CLON TR.IdClienteDestino=CL.CodigoGROUP BY CL.Nombre, TR.IdClienteDestino;/*Cual es el TOP 3 de Bancos en los que en Total se realizaron mayor monto Dolarizado (Punto 5) de transferencias durante Junio y Julio
del 2020, muestre los siguientes datos:
• Codigo Banco
• Nombre Banco
• Tipo de Banco
• Total Dolarizado Transferencias(MontoDolarizado)*/SELECT TOP 3 TR.IdBanco, BA.Nombre,BA.Tipo,	SUM(CASE			WHEN MO.Descripcion='Colones' THEN TR.Monto/515.37			WHEN MO.Descripcion='Dolares' THEN TR.Monto			WHEN MO.Descripcion='Euros' THEN TR.Monto*720.13/515.37		END) AS 'SumaMontoDolarizado'FROM bikestore.Transferencias TRINNER JOIN bikestore.Bancos BAON TR.IdBanco=BA.CodigoINNER JOIN bikestore.Monedas MOON TR.IdMoneda=MO.IdWHERE MONTH(TR.FechaHora) IN (6,7) AND YEAR(TR.FechaHora)=2020GROUP BY TR.IdBanco, BA.Nombre,BA.TipoORDER BY SumaMontoDolarizado DESC;