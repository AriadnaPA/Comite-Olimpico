Orden para la ejecución de los scripstSQL.

Primero se ejecuta DDL.sql, Se encarga de crear toda las tablas y restricciones de la base de datos.

Luego ejecutamos TriggersAndSP.sql

Después ejecutamos DML.sql, se insertan todos los elementos mostrando el funcionamiento de los 3 triggers.

Habiendo hecho lo anterior ya podemos realizar las consultas del archivo Query.sql

Notas: 

- En el archivo TriggerAndSP.sql tengo comentados unas lineas para probar de manera individual cada trigger, proceso almacenado y función.

- Al final del archivo dml tengo alter tables para juez y arbitro, para renombrar nombres de columnas porque ambas tablas tenian los mismos 
nombres en sus columnas. Lo hago así porque ya había insertado los jueces y arbitros.

