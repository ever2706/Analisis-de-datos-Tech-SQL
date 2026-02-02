/* QUIZ 2
Curso: SQL I
Estudiante: Ever Ortega Calderón */


/*Tomando como base la tabla dbo.CarSalesData de la base de datos bikestores, por favor realice una consulta SQL que filtre las ventas realizadas en el año 2022, 
por la marca Nissan y para los Carros Cuyos Modelo de Año sean del 2019 en adelante.
Las Datos esperados de la consulta son: Fecha de la Venta, Nombre Vendedor, Nombre Cliente, Precio de Venta y Monto Comisión Ganada.*/ 

/*Exploramos la tabla dbo.CarSales Data de la base de datos bikestores.*/

USE BikeStores;

SELECT *
FROM dbo.CarSalesData;

SELECT Date AS 'Fecha de la Venta', Salesperson AS 'Nombre Vendedor', [Customer Name] AS 'Nombre Cliente', [Sale Price] AS 'Precio de Venta', [Commission Earned] AS
'Monto Comisión Ganada'
FROM dbo.CarSalesData
WHERE YEAR(Date)=2022 AND [Car Make]='Nissan' AND [Car Year]>=2019;

