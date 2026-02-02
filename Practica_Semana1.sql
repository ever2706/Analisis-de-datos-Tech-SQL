USE testingdb;

--creamos tabla chofer
CREATE TABLE KEJOC.Chofer
(
	Num_Chofer INT NOT NULL PRIMARY KEY
	,Nombre VARCHAR(50)
	,Direccion VARCHAR(50)
	,Fecha_Inicio DATE
	,Salario FLOAT
);

--creamos tabla camion
CREATE TABLE KEJOC.Camion
(
	Num_Camion INT NOT NULL PRIMARY KEY
	,Marca VARCHAR(50)
	,Tipo VARCHAR(50)
	,Año INT
	,Capacidad INT
);

--creamos tabla envio
CREATE TABLE KEJOC.Envio
(
	Num_Chofer INT NOT NULL FOREIGN KEY REFERENCES KEJOC.Chofer(Num_Chofer)
	,Num_Camion INT NOT NULL FOREIGN KEY REFERENCES KEJOC.Camion(Num_Camion) 
	,Fecha DATE NOT NULL
	,Peso FLOAT
	,PRIMARY KEY (Num_Chofer,Num_Camion,Fecha)
);


--agregamos datos a tabla camion

INSERT INTO KEJOC.Camion(Num_Camion,Marca,Tipo,Año,Capacidad)
		VALUES (11,'HINO','CISTERNA',1995,10)
		,(12,'HIACE','PICK UP',1998,4)
		,(13,'HINO','CISTERNA',2000,15)
		,(14,'FORD','PICK UP',1999,10)
		,(15,'HINO','CARGA',1998,5)
;

--agregamos datos a tabla chofer

INSERT INTO KEJOC.Chofer(Num_Chofer,Nombre,Direccion,Fecha_Inicio,Salario)
		VALUES (1,'Luis','San Jose','1996-10-01',120000)
		,(2,'Samuel','Heredia','1994-10-25',155000)
		,(3,'Jesus','San Jose','2001-05-20',110000)
		,(4,'Marcos','Alajuela','2000-02-15',120200)
		,(5,'Miguel','Heredia','1999-06-30',140000)
		,(6,'Mauricio','San Jose','1994-10-26',153000)		
;

--agregamos datos a tabla Envio

INSERT INTO KEJOC.Envio(Num_Chofer,Num_Camion,Fecha,Peso)
		VALUES(1,11,'1994-01-01',22)
		,(1,12,'1995-07-16',12)
		,(2,13,'1996-12-23',75)
		,(2,14,'1997-01-30',25)
		,(3,11,'2001-11-25',45)
		,(3,15,'2000-12-03',15)
		,(4,11,'2002-05-18',23)
		,(4,12,'2000-06-16',23)
		,(4,12,'2002-01-24',44)
		,(4,13,'2001-09-13',45)
		,(4,13,'2002-01-24',44)
		,(4,15,'2002-07-18',25)
		,(5,11,'2002-01-20',44)
		,(5,12,'2002-01-23',44)
		,(5,13,'2002-01-22',44)
		,(5,14,'2002-05-19',63)
		,(5,15,'2002-01-24',44)
;

--Visualizamos las tablas creadas y sus datos
SELECT  * FROM KEJOC.Camion;

SELECT  * FROM KEJOC.Chofer;

SELECT  * FROM KEJOC.Envio;