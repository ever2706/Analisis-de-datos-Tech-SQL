USE testingdb;

/*  Inspeccionamos la tabla Chofer del esquema KEJOC*/
SELECT *
FROM KEJOC.Chofer
;

/* Creamos un non clustered index (indice no agrupado) para la columna Direccion */

CREATE NONCLUSTERED INDEX IX_Direccion
ON KEJOC.Chofer(Direccion);

/* Creamos un clustered index (indice agrupado) para la columna Fecha_inicio
El código va a dar error pues ya existe un índice agrupado para esta tabla, antes habría que eliminar el índice con:
DROP INDEX PK__Chofer__0EACC123A6506DD4 ON KEJOC.Chofer;
*/

CREATE CLUSTERED INDEX IX_Fecha
ON KEJOC.Chofer(Fecha_inicio);

/* Se elimina el índice creado para regresar la tabla a su estado previo */
DROP INDEX IX_Direccion ON KEJOC.Chofer;


/* Se crea una vista a modo de ejemplo apartir de la tabla Chofer del esquema KEJOC e incluyendo información no sensible, por lo que se
excluye Direccion y Salario*/ 

CREATE VIEW Chofer_Sin_Info_Sensible AS
	SELECT Num_Chofer,Nombre,Fecha_Inicio
	FROM KEJOC.Chofer
;

SELECT * 
FROM Chofer_Sin_Info_Sensible;

/* Se elimina la vista creada para regresarla DB a su estado original*/

DROP VIEW Chofer_Sin_Info_Sensible;