CREATE TABLE Disciplina (
    NombreDis VARCHAR(25),           
    Categoria VARCHAR(25)   
);

ALTER TABLE Disciplina
ADD CONSTRAINT pk_NombreDis PRIMARY KEY (NombreDis),
ALTER COLUMN NombreDis SET NOT NULL,
ALTER COLUMN Categoria SET NOT NULL;

COMMENT ON TABLE Disciplina IS 'Tabla que contiene las disciplinas deportivas';
COMMENT ON COLUMN Disciplina.NombreDis IS 'Nombre de la disciplina';
COMMENT ON COLUMN Disciplina.Categoria IS 'Categoría de la disciplina (ej. individual, equipo)';
COMMENT ON CONSTRAINT pk_NombreDis ON Disciplina IS 'La llave primaria de la tabla Disciplina';

CREATE TABLE Pais (
    NombrePais VARCHAR(25),         
    Oros INT,    
    Platas INT,
    Bronces INT
);

ALTER TABLE Pais
ADD CONSTRAINT pk_NombrePais PRIMARY KEY (NombrePais),
ALTER COLUMN NombrePais SET NOT NULL,
ALTER COLUMN Oros SET DEFAULT 0,
ALTER COLUMN Platas SET DEFAULT 0,
ALTER COLUMN Bronces SET DEFAULT 0,
ADD CONSTRAINT check_oros_positivos CHECK (Oros >= 0),
ADD CONSTRAINT check_platas_positivos CHECK (Platas >= 0),
ADD CONSTRAINT check_bronces_positivos CHECK (Bronces >= 0);


COMMENT ON TABLE Pais IS 'Tabla que contiene los países y su cantidad de medallas';
COMMENT ON COLUMN Pais.NombrePais IS 'Nombre del país, no puede ser nulo';
COMMENT ON COLUMN Pais.Oros IS 'Cantidad de medallas de oro ganadas por el país, no puede ser nula y debe ser mayor o igual a 0';
COMMENT ON COLUMN Pais.Platas IS 'Cantidad de medallas de plata ganadas por el país, no puede ser nula y debe ser mayor o igual a 0';
COMMENT ON COLUMN Pais.Bronces IS 'Cantidad de medallas de bronce ganadas por el país, no puede ser nula y debe ser mayor o igual a 0';
COMMENT ON CONSTRAINT pk_NombrePais ON Pais IS 'La llave primaria de la tabla Pais';

CREATE TABLE Arbitro (
    IdArbitro VARCHAR(50),                  
    Nombre_Aut VARCHAR(50),                 
    ApellidoP_Aut VARCHAR(20),              
    ApellidoM_Aut VARCHAR(20),              
    Nacionalidad_Aut VARCHAR(50),           
    Nacimiento_Aut DATE                   
);

ALTER TABLE Arbitro
ADD CONSTRAINT pk_IdArbitro PRIMARY KEY (IdArbitro),
ALTER COLUMN IdArbitro SET NOT NULL,
ALTER COLUMN Nombre_Aut SET NOT NULL,
ALTER COLUMN ApellidoP_Aut SET NOT NULL,
ALTER COLUMN ApellidoM_Aut SET NOT NULL,
ALTER COLUMN Nacionalidad_Aut SET NOT NULL,
ALTER COLUMN Nacimiento_Aut SET NOT NULL,
ADD CONSTRAINT check_nacimiento_arbitro CHECK (Nacimiento_Aut <= CURRENT_DATE);


COMMENT ON TABLE Arbitro IS 'Tabla que contiene la información de los árbitros';
COMMENT ON COLUMN Arbitro.IdArbitro IS 'Identificador único del árbitro';
COMMENT ON COLUMN Arbitro.Nombre_Aut IS 'Nombre del árbitro';
COMMENT ON COLUMN Arbitro.ApellidoP_Aut IS 'Apellido paterno del árbitro';
COMMENT ON COLUMN Arbitro.ApellidoM_Aut IS 'Apellido materno del árbitro';
COMMENT ON COLUMN Arbitro.Nacionalidad_Aut IS 'Nacionalidad del árbitro';
COMMENT ON COLUMN Arbitro.Nacimiento_Aut IS 'Fecha de nacimiento del árbitro';
COMMENT ON CONSTRAINT pk_IdArbitro ON Arbitro IS 'La llave primaria de la tabla Arbitro';


CREATE TABLE Juez (
    IdJuez VARCHAR(50),                     
    Nombre_Aut VARCHAR(50),                 
    ApellidoP_Aut VARCHAR(20),              
    ApellidoM_Aut VARCHAR(20),              
    Nacionalidad_Aut VARCHAR(50),           
    Nacimiento_Aut DATE                     
);

ALTER TABLE Juez
ADD CONSTRAINT pk_IdJuez PRIMARY KEY (IdJuez),
ALTER COLUMN IdJuez SET NOT NULL,
ALTER COLUMN Nombre_Aut SET NOT NULL,
ALTER COLUMN ApellidoP_Aut SET NOT NULL,
ALTER COLUMN ApellidoM_Aut SET NOT NULL,
ALTER COLUMN Nacionalidad_Aut SET NOT NULL,
ALTER COLUMN Nacimiento_Aut SET NOT NULL,
ADD CONSTRAINT check_nacimiento_juez CHECK (Nacimiento_Aut <= CURRENT_DATE);

COMMENT ON TABLE Juez IS 'Tabla que contiene la información de los jueces';
COMMENT ON COLUMN Juez.IdJuez IS 'Identificador único del juez';
COMMENT ON COLUMN Juez.Nombre_Aut IS 'Nombre del juez';
COMMENT ON COLUMN Juez.ApellidoP_Aut IS 'Apellido paterno del juez';
COMMENT ON COLUMN Juez.ApellidoM_Aut IS 'Apellido materno del juez';
COMMENT ON COLUMN Juez.Nacionalidad_Aut IS 'Nacionalidad del juez';
COMMENT ON COLUMN Juez.Nacimiento_Aut IS 'Fecha de nacimiento del juez';
COMMENT ON CONSTRAINT pk_IdJuez ON Juez IS 'La llave primaria de la tabla Juez';


CREATE TABLE Localidad (
    NomLocalidad VARCHAR(50),             
    Calle VARCHAR(40),                    
    Numero INT,        
    Ciudad VARCHAR(30),                   
    Pais VARCHAR(30),                     
    Tipo VARCHAR(40),                     
    Aforo INT         
);

ALTER TABLE Localidad
ADD CONSTRAINT pk_NomLocalidad PRIMARY KEY (NomLocalidad),
ALTER COLUMN NomLocalidad SET NOT NULL,
ALTER COLUMN Calle SET NOT NULL,
ALTER COLUMN Numero SET NOT NULL,
ALTER COLUMN Ciudad SET NOT NULL,
ALTER COLUMN Pais SET NOT NULL,
ALTER COLUMN Tipo SET NOT NULL,
ALTER COLUMN Aforo SET NOT NULL,
ADD CONSTRAINT check_numero_positivos CHECK (Numero >= 0),
ADD CONSTRAINT check_aforo_positivos CHECK (Aforo >= 0);

COMMENT ON TABLE Localidad IS 'Tabla que contiene información sobre las localidades donde se llevan a cabo los eventos deportivos';
COMMENT ON COLUMN Localidad.NomLocalidad IS 'Nombre de la localidad';
COMMENT ON COLUMN Localidad.Calle IS 'Nombre de la calle donde se encuentra la localidad';
COMMENT ON COLUMN Localidad.Numero IS 'Número de la calle, debe ser un número positivo';
COMMENT ON COLUMN Localidad.Ciudad IS 'Ciudad donde se ubica la localidad';
COMMENT ON COLUMN Localidad.Pais IS 'País donde se encuentra la localidad';
COMMENT ON COLUMN Localidad.Tipo IS 'Tipo de localidad (ej. estadio, arena, etc.)';
COMMENT ON COLUMN Localidad.Aforo IS 'Capacidad máxima de la localidad';
COMMENT ON CONSTRAINT pk_NomLocalidad ON Localidad IS 'Llave primaria que identifica de manera única cada localidad';



CREATE TABLE Entrenador ( 
    IdEntrenador VARCHAR(50),  
    NombreDis VARCHAR(25),    
    Nombre_Ent VARCHAR(50),   
    ApellidoP_Ent VARCHAR(20), 
    ApellidoM_Ent VARCHAR(20), 
    Nacionalidad_Ent VARCHAR(50), 
    Nacimiento_Ent DATE
);

ALTER TABLE Entrenador 
ADD CONSTRAINT pk_IdEntrenador PRIMARY KEY (IdEntrenador),
ADD CONSTRAINT fk_NombreDis FOREIGN KEY (NombreDis) REFERENCES Disciplina(NombreDis),
ALTER COLUMN IdEntrenador SET NOT NULL,
ALTER COLUMN NombreDis SET NOT NULL,
ALTER COLUMN Nombre_Ent SET NOT NULL,
ALTER COLUMN ApellidoP_Ent SET NOT NULL,
ALTER COLUMN ApellidoM_Ent SET NOT NULL,
ALTER COLUMN Nacionalidad_Ent SET NOT NULL,
ALTER COLUMN Nacimiento_Ent SET NOT NULL,
ADD CONSTRAINT check_nacimiento_ent CHECK (Nacimiento_Ent <= CURRENT_DATE);




-- Comentarios de la tabla y columnas
COMMENT ON TABLE Entrenador IS 'Tabla que contiene los entrenadores de las disciplinas';
COMMENT ON COLUMN Entrenador.IdEntrenador IS 'Identificador único del entrenador, no puede ser nulo';
COMMENT ON COLUMN Entrenador.NombreDis IS 'Nombre de la disciplina que entrena, no puede ser nulo';
COMMENT ON COLUMN Entrenador.Nombre_Ent IS 'Nombre del entrenador, no puede ser nulo';
COMMENT ON COLUMN Entrenador.ApellidoP_Ent IS 'Apellido paterno del entrenador, no puede ser nulo';
COMMENT ON COLUMN Entrenador.ApellidoM_Ent IS 'Apellido materno del entrenador, no puede ser nulo';
COMMENT ON COLUMN Entrenador.Nacionalidad_Ent IS 'Nacionalidad del entrenador, no puede ser nulo';
COMMENT ON COLUMN Entrenador.Nacimiento_Ent IS 'Fecha de nacimiento del entrenador, no puede ser nula y no debe ser futura';
COMMENT ON CONSTRAINT pk_IdEntrenador ON Entrenador IS 'La llave primaria de la tabla Entrenador';
COMMENT ON CONSTRAINT check_nacimiento_ent ON Entrenador IS 'Asegura que la fecha de nacimiento del entrenador no sea posterior a la fecha actual';


CREATE TABLE Evento (
    IdEvento VARCHAR(50),
    NombreDis VARCHAR(50),
    NomLocalidad VARCHAR(50),
    Fase VARCHAR(50),
    DuracionMax INT,
    HoraInicio TIMESTAMPTZ,
    Precio INT,
    Fecha TIMESTAMPTZ,
    EntradasVendidas INT
);

ALTER TABLE Evento
ADD CONSTRAINT pk_IdEvento PRIMARY KEY (IdEvento),
ADD CONSTRAINT fk_NombreDis FOREIGN KEY (NombreDis) REFERENCES Disciplina(NombreDis),
ADD CONSTRAINT fk_NomLocalidad FOREIGN KEY (NomLocalidad) REFERENCES Localidad(NomLocalidad),
ALTER COLUMN IdEvento SET NOT NULL,
ALTER COLUMN NombreDis SET NOT NULL,
ALTER COLUMN NomLocalidad SET NOT NULL,
ALTER COLUMN Fase SET NOT NULL,
ALTER COLUMN DuracionMax SET NOT NULL,
ALTER COLUMN HoraInicio SET NOT NULL,
ALTER COLUMN Precio SET NOT NULL,
ALTER COLUMN Fecha SET NOT NULL,
ALTER COLUMN EntradasVendidas SET NOT NULL,
ADD CONSTRAINT check_duracion_positivos CHECK (DuracionMax >= 0),
ADD CONSTRAINT check_precio_positivos CHECK (Precio >= 0),
ADD CONSTRAINT check_entradas_positivos CHECK (EntradasVendidas >= 0);

COMMENT ON TABLE Evento IS 'Tabla que contiene la información sobre los eventos deportivos programados';
COMMENT ON COLUMN Evento.IdEvento IS 'Identificador único del evento';
COMMENT ON COLUMN Evento.NombreDis IS 'Nombre de la disciplina asociada al evento';
COMMENT ON COLUMN Evento.NomLocalidad IS 'Nombre de la localidad donde se llevará a cabo el evento';
COMMENT ON COLUMN Evento.Fase IS 'Fase del evento (ej. preliminar, semifinal, final)';
COMMENT ON COLUMN Evento.DuracionMax IS 'Duración máxima del evento en minutos';
COMMENT ON COLUMN Evento.HoraInicio IS 'Hora de inicio del evento';
COMMENT ON COLUMN Evento.Precio IS 'Precio de las entradas para el evento';
COMMENT ON COLUMN Evento.Fecha IS 'Fecha programada para el evento';
COMMENT ON COLUMN Evento.EntradasVendidas IS 'Número de entradas vendidas para el evento';
COMMENT ON CONSTRAINT pk_IdEvento ON Evento IS 'Llave primaria que identifica de manera única cada evento';
COMMENT ON CONSTRAINT fk_NombreDis ON Evento IS 'Llave foránea que referencia la tabla Disciplina';
COMMENT ON CONSTRAINT fk_NomLocalidad ON Evento IS 'Llave foránea que referencia la tabla Localidad';


CREATE TABLE Atleta (
    IdAtleta VARCHAR(50),           
    IdEntrenador VARCHAR(50),       
    NombrePais VARCHAR(50),       
    Nombre_Atl VARCHAR(50),         
    ApellidosP_Atl VARCHAR(20),    
    ApellidosM_Atl VARCHAR(20),   
    Nacionalidad_Atl VARCHAR(50),   
    Nacimiento_Atl DATE, 
    Genero VARCHAR(50)                      
);

ALTER TABLE Atleta
ADD CONSTRAINT pk_IdAtleta PRIMARY KEY (IdAtleta),
ADD CONSTRAINT fk_IdEntrenador FOREIGN KEY (IdEntrenador) REFERENCES Entrenador(IdEntrenador),
ADD CONSTRAINT fk_NombrePais FOREIGN KEY (NombrePais) REFERENCES Pais(NombrePais),
ALTER COLUMN IdAtleta SET NOT NULL,
ALTER COLUMN IdEntrenador SET NOT NULL,
ALTER COLUMN NombrePais SET NOT NULL,
ALTER COLUMN Nombre_Atl SET NOT NULL,
ALTER COLUMN ApellidosP_Atl SET NOT NULL,
ALTER COLUMN ApellidosM_Atl SET NOT NULL,
ALTER COLUMN Nacionalidad_Atl SET NOT NULL,
ALTER COLUMN Nacimiento_Atl SET NOT NULL,
ALTER COLUMN Genero SET NOT NULL,
ADD CONSTRAINT check_nacimiento_atleta CHECK (Nacimiento_Atl <= CURRENT_DATE);

-- Comentarios de la tabla y columnas
COMMENT ON TABLE Atleta IS 'Tabla que contiene información sobre los atletas';
COMMENT ON COLUMN Atleta.IdAtleta IS 'Identificador único del atleta, no puede ser nulo';
COMMENT ON COLUMN Atleta.IdEntrenador IS 'Identificador del entrenador del atleta, no puede ser nulo';
COMMENT ON COLUMN Atleta.NombrePais IS 'Nombre del país del atleta, no puede ser nulo';
COMMENT ON COLUMN Atleta.Nombre_Atl IS 'Nombre del atleta, no puede ser nulo';
COMMENT ON COLUMN Atleta.ApellidosP_Atl IS 'Apellido paterno del atleta, no puede ser nulo';
COMMENT ON COLUMN Atleta.ApellidosM_Atl IS 'Apellido materno del atleta, no puede ser nulo';
COMMENT ON COLUMN Atleta.Nacionalidad_Atl IS 'Nacionalidad del atleta, no puede ser nulo';
COMMENT ON COLUMN Atleta.Nacimiento_Atl IS 'Fecha de nacimiento del atleta, no puede ser nula y debe ser menor o igual a la fecha actual';
COMMENT ON COLUMN Atleta.Genero IS 'Género del atleta, puede ser nulo';
COMMENT ON CONSTRAINT pk_IdAtleta ON Atleta IS 'La llave primaria de la tabla Atleta';
COMMENT ON CONSTRAINT fk_IdEntrenador ON Atleta IS 'Llave foránea que referencia la tabla Entrenador';
COMMENT ON CONSTRAINT fk_NombrePais ON Atleta IS 'Llave foránea que referencia la tabla Pais';


CREATE TABLE Entrada (
    Folio VARCHAR(50),
    NomLocalidad VARCHAR(50),
    IdEvento VARCHAR(50)
);

ALTER TABLE Entrada
ADD CONSTRAINT pk_Entrada PRIMARY KEY (Folio, NomLocalidad, IdEvento),
ADD CONSTRAINT fk_NomLocalidad FOREIGN KEY (NomLocalidad) REFERENCES Localidad(NomLocalidad),
ADD CONSTRAINT fk_IdEvento FOREIGN KEY (IdEvento) REFERENCES Evento(IdEvento),
ALTER COLUMN Folio SET NOT NULL,
ALTER COLUMN NomLocalidad SET NOT NULL,
ALTER COLUMN IdEvento SET NOT NULL;

COMMENT ON TABLE Entrada IS 'Tabla que contiene la información sobre las entradas vendidas para los eventos deportivos';
COMMENT ON COLUMN Entrada.Folio IS 'Número de folio que identifica de manera única cada entrada';
COMMENT ON COLUMN Entrada.NomLocalidad IS 'Nombre de la localidad donde se llevará a cabo el evento';
COMMENT ON COLUMN Entrada.IdEvento IS 'Identificador del evento asociado a la entrada';
COMMENT ON CONSTRAINT pk_Entrada ON Entrada IS 'Llave primaria que identifica de manera única cada entrada';


CREATE TABLE CorreoEntrenador (
    IdEntrenador VARCHAR(50),
    Correo VARCHAR(50)
);

ALTER TABLE CorreoEntrenador
ADD CONSTRAINT pk_CorreoEntrenador PRIMARY KEY (IdEntrenador, Correo),
ADD CONSTRAINT fk_IdEntrenador FOREIGN KEY (IdEntrenador) REFERENCES Entrenador(IdEntrenador) ON DELETE SET NULL, --CORREGIDO MAS ABAJO
ALTER COLUMN IdEntrenador SET NOT NULL,
ALTER COLUMN Correo SET NOT NULL,
ADD CONSTRAINT check_correo_entrenador CHECK (Correo LIKE '_%@_%._%');




COMMENT ON CONSTRAINT check_correo_entrenador ON CorreoEntrenador IS 'Verifica que el correo tenga el formato básico _%@_%._%';
COMMENT ON TABLE CorreoEntrenador IS 'Tabla que contiene los correos electrónicos de los entrenadores';
COMMENT ON COLUMN CorreoEntrenador.IdEntrenador IS 'Identificador del entrenador relacionado';
COMMENT ON COLUMN CorreoEntrenador.Correo IS 'Correo electrónico del entrenador';
COMMENT ON CONSTRAINT pk_CorreoEntrenador ON CorreoEntrenador IS 'Llave primaria para la tabla CorreoEntrenador';
COMMENT ON CONSTRAINT fk_IdEntrenador ON CorreoEntrenador IS 'Llave foránea que referencia la tabla Entrenador';

CREATE TABLE TelefonoEntrenador (
    IdEntrenador VARCHAR(50),
    Telefono INT
);

ALTER TABLE TelefonoEntrenador
ADD CONSTRAINT pk_TelefonoEntrenador PRIMARY KEY (IdEntrenador, Telefono),
ADD CONSTRAINT fk_IdEntrenador FOREIGN KEY (IdEntrenador) REFERENCES Entrenador(IdEntrenador),
ALTER COLUMN IdEntrenador SET NOT NULL,
ALTER COLUMN Telefono SET NOT NULL,
ALTER COLUMN Telefono TYPE VARCHAR(10),
ADD CONSTRAINT check_telefono_entrenador CHECK (Telefono ~ '^[0-9]{10}$');


COMMENT ON CONSTRAINT check_telefono_entrenador ON TelefonoEntrenador IS 'Verifica que el telefono tenga el formato básico';
COMMENT ON TABLE TelefonoEntrenador IS 'Tabla que contiene los números de teléfono de los entrenadores';
COMMENT ON COLUMN TelefonoEntrenador.IdEntrenador IS 'Identificador del entrenador relacionado';
COMMENT ON COLUMN TelefonoEntrenador.Telefono IS 'Número de teléfono del entrenador';
COMMENT ON CONSTRAINT pk_TelefonoEntrenador ON TelefonoEntrenador IS 'Llave primaria para la tabla TelefonoEntrenador';
COMMENT ON CONSTRAINT fk_IdEntrenador ON TelefonoEntrenador IS 'Llave foránea que referencia la tabla Entrenador';

CREATE TABLE CorreoAtleta (
    IdAtleta VARCHAR(50),                       
    Correo VARCHAR(50)                         
);

ALTER TABLE CorreoAtleta
ADD CONSTRAINT pk_CorreoAtleta PRIMARY KEY (IdAtleta, Correo),         
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta),
ALTER COLUMN IdAtleta SET NOT NULL,
ALTER COLUMN Correo SET NOT NULL,
ADD CONSTRAINT check_correo_atleta CHECK (Correo LIKE '_%@_%._%');

COMMENT ON CONSTRAINT check_correo_atleta ON CorreoAtleta IS 'Verifica que el correo tenga el formato básico _%@_%._%';
COMMENT ON TABLE CorreoAtleta IS 'Tabla que contiene los correos electrónicos de los atletas';
COMMENT ON COLUMN CorreoAtleta.IdAtleta IS 'Identificador del atleta relacionado';
COMMENT ON COLUMN CorreoAtleta.Correo IS 'Correo electrónico del atleta';
COMMENT ON CONSTRAINT pk_CorreoAtleta ON CorreoAtleta IS 'Llave primaria para la tabla CorreoAtleta';
COMMENT ON CONSTRAINT fk_IdAtleta ON CorreoAtleta IS 'Llave foránea que referencia la tabla Atleta';


CREATE TABLE TelefonoAtleta (
    IdAtleta VARCHAR(50),                       
    Telefono INT                             
);

ALTER TABLE TelefonoAtleta
ADD CONSTRAINT pk_TelefonoAtleta PRIMARY KEY (IdAtleta, Telefono),
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta),
ALTER COLUMN IdAtleta SET NOT NULL,
ALTER COLUMN Telefono SET NOT NULL,
ALTER COLUMN Telefono TYPE VARCHAR(10),
ADD CONSTRAINT check_telefono_atleta CHECK (Telefono ~ '^[0-9]{10}$');


COMMENT ON TABLE TelefonoAtleta IS 'Tabla que contiene los números de teléfono de los atletas';
COMMENT ON COLUMN TelefonoAtleta.IdAtleta IS 'Identificador del atleta relacionado';
COMMENT ON COLUMN TelefonoAtleta.Telefono IS 'Número de teléfono del atleta';
COMMENT ON CONSTRAINT pk_TelefonoAtleta ON TelefonoAtleta IS 'Llave primaria para la tabla TelefonoAtleta';
COMMENT ON CONSTRAINT fk_IdAtleta ON TelefonoAtleta IS 'Llave foránea que referencia la tabla Atleta';


CREATE TABLE Patrocinador (
    NombreDis VARCHAR(25),               
    Patrocinador VARCHAR(50)          
);

ALTER TABLE Patrocinador
ADD CONSTRAINT pk_Patrocinador PRIMARY KEY (NombreDis, Patrocinador),
ADD CONSTRAINT fk_NombreDis FOREIGN KEY (NombreDis) REFERENCES Disciplina(NombreDis),
ALTER COLUMN NombreDis SET NOT NULL,
ALTER COLUMN Patrocinador SET NOT NULL;

COMMENT ON TABLE Patrocinador IS 'Tabla que contiene información sobre los patrocinadores de las disciplinas deportivas';
COMMENT ON COLUMN Patrocinador.NombreDis IS 'Nombre de la disciplina patrocinada';
COMMENT ON COLUMN Patrocinador.Patrocinador IS 'Nombre del patrocinador';
COMMENT ON CONSTRAINT pk_Patrocinador ON Patrocinador IS 'Llave primaria que identifica de manera única cada patrocinador por disciplina';
COMMENT ON CONSTRAINT fk_NombreDis ON Patrocinador IS 'Llave foránea que referencia la tabla Disciplina';


CREATE TABLE CorreoArbitro (
    IdArbitro VARCHAR(50),
    Correo VARCHAR(50)
);

ALTER TABLE CorreoArbitro
ADD CONSTRAINT pk_CorreoArbitro PRIMARY KEY (IdArbitro, Correo),
ADD CONSTRAINT fk_IdArbitro FOREIGN KEY (IdArbitro) REFERENCES Arbitro(IdArbitro),
ALTER COLUMN IdArbitro SET NOT NULL,
ALTER COLUMN Correo SET NOT NULL,
ADD CONSTRAINT check_correo_arbitro CHECK (Correo LIKE '_%@_%._%');

COMMENT ON CONSTRAINT check_correo_arbitro ON CorreoArbitro IS 'Verifica que el correo tenga el formato básico _%@_%._%';
COMMENT ON TABLE CorreoArbitro IS 'Tabla que contiene los correos electrónicos de los árbitros';
COMMENT ON COLUMN CorreoArbitro.IdArbitro IS 'Identificador del árbitro relacionado';
COMMENT ON COLUMN CorreoArbitro.Correo IS 'Correo electrónico del árbitro';
COMMENT ON CONSTRAINT pk_CorreoArbitro ON CorreoArbitro IS 'Llave primaria para la tabla CorreoArbitro';
COMMENT ON CONSTRAINT fk_IdArbitro ON CorreoArbitro IS 'Llave foránea que referencia la tabla Arbitro';


CREATE TABLE TelefonoArbitro (
    IdArbitro VARCHAR(50),
    Telefono INT   
);



ALTER TABLE TelefonoArbitro
ADD CONSTRAINT pk_TelefonoArbitro PRIMARY KEY (IdArbitro, Telefono),
ADD CONSTRAINT fk_TelefonoArbitro FOREIGN KEY (IdArbitro) REFERENCES Arbitro(IdArbitro),
ALTER COLUMN IdArbitro SET NOT NULL,
ALTER COLUMN Telefono SET NOT NULL,
ALTER COLUMN Telefono TYPE VARCHAR(10),
ADD CONSTRAINT check_telefono_arbitro CHECK (Telefono ~ '^[0-9]{10}$');

COMMENT ON TABLE TelefonoArbitro IS 'Tabla que contiene los números de teléfono de los árbitros';
COMMENT ON COLUMN TelefonoArbitro.IdArbitro IS 'Identificador del árbitro relacionado';
COMMENT ON COLUMN TelefonoArbitro.Telefono IS 'Número de teléfono del árbitro';
COMMENT ON CONSTRAINT pk_TelefonoArbitro ON TelefonoArbitro IS 'Llave primaria para la tabla TelefonoArbitro';
COMMENT ON CONSTRAINT fk_TelefonoArbitro ON TelefonoArbitro IS 'Llave foránea que referencia la tabla Arbitro';


CREATE TABLE CorreoJuez (
    IdJuez VARCHAR(50),
    Correo VARCHAR(50)
);

ALTER TABLE CorreoJuez
ADD CONSTRAINT pk_CorreoJuez PRIMARY KEY (IdJuez, Correo),
ADD CONSTRAINT fk_IdJuez FOREIGN KEY (IdJuez) REFERENCES Juez(IdJuez),
ALTER COLUMN IdJuez SET NOT NULL,
ALTER COLUMN Correo SET NOT NULL,
ADD CONSTRAINT check_correo_juez CHECK (Correo LIKE '_%@_%._%');

COMMENT ON CONSTRAINT check_correo_juez ON CorreoJuez IS 'Verifica que el correo tenga el formato básico _%@_%._%';
COMMENT ON TABLE CorreoJuez IS 'Tabla que contiene los correos electrónicos de los jueces';
COMMENT ON COLUMN CorreoJuez.IdJuez IS 'Identificador del juez relacionado';
COMMENT ON COLUMN CorreoJuez.Correo IS 'Correo electrónico del juez';
COMMENT ON CONSTRAINT pk_CorreoJuez ON CorreoJuez IS 'Llave primaria para la tabla CorreoJuez';
COMMENT ON CONSTRAINT fk_IdJuez ON CorreoJuez IS 'Llave foránea que referencia la tabla Juez';


CREATE TABLE TelefonoJuez (
    IdJuez VARCHAR(50),
    Telefono INT
);

ALTER TABLE TelefonoJuez
ADD CONSTRAINT pk_TelefonoJuez PRIMARY KEY (IdJuez, Telefono),
ADD CONSTRAINT fk_TelefonoJuez FOREIGN KEY (IdJuez) REFERENCES Juez(IdJuez),
ALTER COLUMN IdJuez SET NOT NULL,
ALTER COLUMN Telefono SET NOT NULL,
ALTER COLUMN Telefono TYPE VARCHAR(10),
ADD CONSTRAINT check_telefono_juez CHECK (Telefono ~ '^[0-9]{10}$');

COMMENT ON TABLE TelefonoJuez IS 'Tabla que contiene los números de teléfono de los jueces';
COMMENT ON COLUMN TelefonoJuez.IdJuez IS 'Identificador del juez relacionado';
COMMENT ON COLUMN TelefonoJuez.Telefono IS 'Número de teléfono del juez';
COMMENT ON CONSTRAINT pk_TelefonoJuez ON TelefonoJuez IS 'Llave primaria para la tabla TelefonoJuez';
COMMENT ON CONSTRAINT fk_TelefonoJuez ON TelefonoJuez IS 'Llave foránea que referencia la tabla Juez';


CREATE TABLE Ganar (
    IdAtleta VARCHAR(50),                
    NombreDis VARCHAR(25),               
    Medalla VARCHAR(50)                
);

ALTER TABLE Ganar
ADD CONSTRAINT pk_Ganar PRIMARY KEY (IdAtleta, NombreDis),
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta),
ADD CONSTRAINT fk_NombreDis FOREIGN KEY (NombreDis) REFERENCES Disciplina(NombreDis),
ALTER COLUMN IdAtleta SET NOT NULL,
ALTER COLUMN NombreDis SET NOT NULL,
ALTER COLUMN Medalla SET NOT NULL;


COMMENT ON TABLE Ganar IS 'Tabla que contiene las medallas ganadas por los atletas en diferentes disciplinas';
COMMENT ON COLUMN Ganar.IdAtleta IS 'Identificador del atleta que ganó la medalla';
COMMENT ON COLUMN Ganar.NombreDis IS 'Nombre de la disciplina en la que se ganó la medalla';
COMMENT ON COLUMN Ganar.Medalla IS 'Tipo de medalla ganada (oro, plata, bronce)';
COMMENT ON CONSTRAINT pk_Ganar ON Ganar IS 'Llave primaria que identifica de manera única cada medalla ganada';
COMMENT ON CONSTRAINT fk_IdAtleta ON Ganar IS 'Llave foránea que referencia la tabla Atleta';
COMMENT ON CONSTRAINT fk_NombreDis ON Ganar IS 'Llave foránea que referencia la tabla Disciplina';


CREATE TABLE Competir (
    IdAtleta VARCHAR(50),                
    NombreDis VARCHAR(25),               
    Anio INT          
);

ALTER TABLE Competir
ADD CONSTRAINT pk_Competir PRIMARY KEY (IdAtleta, NombreDis),
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta),
ADD CONSTRAINT fk_NombreDis FOREIGN KEY (NombreDis) REFERENCES Disciplina(NombreDis),
ALTER COLUMN IdAtleta SET NOT NULL,
ALTER COLUMN NombreDis SET NOT NULL,
ALTER COLUMN Anio SET NOT NULL,
ADD CONSTRAINT check_anio_competir CHECK (Anio > 0);

COMMENT ON TABLE Competir IS 'Tabla que registra las participaciones de los atletas en competiciones de diversas disciplinas';
COMMENT ON COLUMN Competir.IdAtleta IS 'Identificador del atleta que compite';
COMMENT ON COLUMN Competir.NombreDis IS 'Nombre de la disciplina en la que el atleta compite';
COMMENT ON COLUMN Competir.Anio IS 'Año en el que el atleta compitió';
COMMENT ON CONSTRAINT pk_Competir ON Competir IS 'Llave primaria que identifica de manera única cada participación';
COMMENT ON CONSTRAINT fk_IdAtleta ON Competir IS 'Llave foránea que referencia la tabla Atleta';
COMMENT ON CONSTRAINT fk_NombreDis ON Competir IS 'Llave foránea que referencia la tabla Disciplina';


CREATE TABLE Participar (
    IdAtleta VARCHAR(50),
    IdEvento VARCHAR(50),
    Medalla VARCHAR(50)
);

ALTER TABLE Participar
ADD CONSTRAINT pk_Participar PRIMARY KEY (IdAtleta, IdEvento),
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta),
ADD CONSTRAINT fk_IdEvento FOREIGN KEY (IdEvento) REFERENCES Evento(IdEvento),
ALTER COLUMN IdAtleta SET NOT NULL,
ALTER COLUMN IdEvento SET NOT NULL,
ALTER COLUMN Medalla SET NOT NULL;


COMMENT ON TABLE Participar IS 'Tabla que registra la participación de los atletas en eventos deportivos';
COMMENT ON COLUMN Participar.IdAtleta IS 'Identificador del atleta que participa en el evento';
COMMENT ON COLUMN Participar.IdEvento IS 'Identificador del evento en el que participa el atleta';
COMMENT ON COLUMN Participar.Medalla IS 'Tipo de medalla obtenida (si aplica)';
COMMENT ON CONSTRAINT pk_Participar ON Participar IS 'Llave primaria que identifica de manera única cada participación';
COMMENT ON CONSTRAINT fk_IdAtleta ON Participar IS 'Llave foránea que referencia la tabla Atleta';
COMMENT ON CONSTRAINT fk_IdEvento ON Participar IS 'Llave foránea que referencia la tabla Evento';


CREATE TABLE SupervizarArbitro (
    NombreDis VARCHAR(50),                     
    IdArbitro VARCHAR(50)                     
);

ALTER TABLE SupervizarArbitro
ADD CONSTRAINT pk_SupervizarArbitro PRIMARY KEY (NombreDis, IdArbitro),
ADD CONSTRAINT fk_NombreDis FOREIGN KEY (NombreDis) REFERENCES Disciplina(NombreDis),
ADD CONSTRAINT fk_IdArbitro FOREIGN KEY (IdArbitro) REFERENCES Arbitro(IdArbitro),
ALTER COLUMN IdArbitro SET NOT NULL,
ALTER COLUMN NombreDis SET NOT NULL;

COMMENT ON TABLE SupervizarArbitro IS 'Tabla que supervisa la relación entre las disciplinas y los árbitros';
COMMENT ON COLUMN SupervizarArbitro.NombreDis IS 'Nombre de la disciplina supervisada';
COMMENT ON COLUMN SupervizarArbitro.IdArbitro IS 'Identificador del árbitro que supervisa';
COMMENT ON CONSTRAINT pk_SupervizarArbitro ON SupervizarArbitro IS 'La llave primaria de la tabla SupervizarArbitro';
COMMENT ON CONSTRAINT fk_NombreDis ON SupervizarArbitro IS 'Llave foránea que referencia la tabla Disciplina';
COMMENT ON CONSTRAINT fk_IdArbitro ON SupervizarArbitro IS 'Llave foránea que referencia la tabla Arbitro';


CREATE TABLE SupervizarJuez (
    NombreDis VARCHAR(50),                     
    IdJuez VARCHAR(50)                         
);

ALTER TABLE SupervizarJuez
ADD CONSTRAINT pk_SupervizarJuez PRIMARY KEY (NombreDis, IdJuez),
ADD CONSTRAINT fk_NombreDis FOREIGN KEY (NombreDis) REFERENCES Disciplina(NombreDis),
ADD CONSTRAINT fk_IdJuez FOREIGN KEY (IdJuez) REFERENCES Juez(IdJuez),
ALTER COLUMN IdJuez SET NOT NULL,
ALTER COLUMN NombreDis SET NOT NULL;

COMMENT ON TABLE SupervizarJuez IS 'Tabla que supervisa la relación entre las disciplinas y los jueces';
COMMENT ON COLUMN SupervizarJuez.NombreDis IS 'Nombre de la disciplina supervisada';
COMMENT ON COLUMN SupervizarJuez.IdJuez IS 'Identificador del juez que supervisa'; --checar esto despues 
COMMENT ON CONSTRAINT fk_NombreDis ON SupervizarJuez IS 'Llave foránea que referencia la tabla Disciplina';
COMMENT ON CONSTRAINT fk_IdJuez ON SupervizarJuez IS 'Llave foránea que referencia la tabla Juez';


--Correciones de la llave primaria de la tabla Disciplina


--primero debemos de eliminar las restricciones
ALTER TABLE Entrenador DROP CONSTRAINT fk_NombreDis;
ALTER TABLE Evento DROP CONSTRAINT fk_NombreDis;
ALTER TABLE Patrocinador DROP CONSTRAINT fk_NombreDis;
ALTER TABLE Ganar DROP CONSTRAINT fk_NombreDis;
ALTER TABLE Competir DROP CONSTRAINT fk_NombreDis;
ALTER TABLE SupervizarArbitro DROP CONSTRAINT fk_NombreDis;
ALTER TABLE SupervizarJuez DROP CONSTRAINT fk_NombreDis;

--Debemos de actualizar las llaves foraneas en cada tabla y añadir la columna del atributo de la llave
ALTER TABLE Disciplina
DROP CONSTRAINT pk_NombreDis,
ADD CONSTRAINT pk_Disciplina PRIMARY KEY (NombreDis, Categoria);

ALTER TABLE Entrenador
ADD COLUMN Categoria VARCHAR(25) NOT NULL,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria);

ALTER TABLE Evento
ADD COLUMN Categoria VARCHAR(25) NOT NULL,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria);

ALTER TABLE Patrocinador
ADD COLUMN Categoria VARCHAR(25) NOT NULL,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria);


-- Correcion de la llave primaria (NombreDis) a (NombreDis, Categoria)

ALTER TABLE Ganar
ADD COLUMN Categoria VARCHAR(25),
ALTER COLUMN Categoria SET NOT NULL,
DROP CONSTRAINT pk_Ganar,
ADD CONSTRAINT pk_Ganar PRIMARY KEY (IdAtleta, NombreDis, Categoria),
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria);

ALTER TABLE Competir
ADD COLUMN Categoria VARCHAR(25) NOT NULL,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria);

ALTER TABLE SupervizarArbitro
ADD COLUMN Categoria VARCHAR(25) NOT NULL,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria);

ALTER TABLE SupervizarJuez
ADD COLUMN Categoria VARCHAR(25) NOT NULL,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria);

-- Correcion de la longitud de la columna NombrePais Democratic Republic of the Congo

ALTER TABLE Pais
ALTER COLUMN NombrePais TYPE VARCHAR(50);


-- Correcion de boletos vendidos en Evento, este puede ser calculado en base a las entradas vendidas

ALTER TABLE Evento
DROP COLUMN EntradasVendidas;

-- correcion de tipo de datos en Evento en hora y fecha

ALTER TABLE Evento
ALTER COLUMN HoraInicio TYPE TIME,    -- Cambia a TIME para manejar solo la hora en formato de 24 horas
ALTER COLUMN Fecha TYPE DATE;         -- Cambia a DATE para manejar solo la fecha sin hora

ALTER TABLE CorreoAtleta
DROP CONSTRAINT fk_IdAtleta,
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Para la tabla CorreoJuez
ALTER TABLE CorreoJuez
DROP CONSTRAINT fk_IdJuez,
ADD CONSTRAINT fk_IdJuez FOREIGN KEY (IdJuez) REFERENCES Juez(IdJuez)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Para la tabla CorreoArbitro
ALTER TABLE CorreoArbitro
DROP CONSTRAINT fk_IdArbitro,
ADD CONSTRAINT fk_IdArbitro FOREIGN KEY (IdArbitro) REFERENCES Arbitro(IdArbitro)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Para la tabla CorreoEntrenador
ALTER TABLE CorreoEntrenador
DROP CONSTRAINT fk_IdEntrenador,
ADD CONSTRAINT fk_IdEntrenador FOREIGN KEY (IdEntrenador) REFERENCES Entrenador(IdEntrenador)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Para la tabla TelefonoAtleta
ALTER TABLE TelefonoAtleta
DROP CONSTRAINT fk_IdAtleta,
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Para la tabla TelefonoJuez
ALTER TABLE TelefonoJuez
DROP CONSTRAINT fk_TelefonoJuez,
ADD CONSTRAINT fk_IdJuez FOREIGN KEY (IdJuez) REFERENCES Juez(IdJuez)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Para la tabla TelefonoArbitro
ALTER TABLE TelefonoArbitro
DROP CONSTRAINT fk_TelefonoArbitro,
ADD CONSTRAINT fk_IdArbitro FOREIGN KEY (IdArbitro) REFERENCES Arbitro(IdArbitro)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Para la tabla TelefonoEntrenador
ALTER TABLE TelefonoEntrenador
DROP CONSTRAINT fk_IdEntrenador,
ADD CONSTRAINT fk_IdEntrenador FOREIGN KEY (IdEntrenador) REFERENCES Entrenador(IdEntrenador)
ON DELETE CASCADE
ON UPDATE CASCADE;

ALTER TABLE Participar
DROP CONSTRAINT fk_IdAtleta,
DROP CONSTRAINT fk_IdEvento,
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta) ON DELETE CASCADE ON UPDATE CASCADE,
ADD CONSTRAINT fk_IdEvento FOREIGN KEY (IdEvento) REFERENCES Evento(IdEvento) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE SupervizarArbitro
DROP CONSTRAINT fk_NombreDis_Categoria,
DROP CONSTRAINT fk_IdArbitro,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria) 
ON DELETE CASCADE ON UPDATE CASCADE,
ADD CONSTRAINT fk_IdArbitro FOREIGN KEY (IdArbitro) REFERENCES Arbitro(IdArbitro) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE SupervizarJuez
DROP CONSTRAINT fk_NombreDis_Categoria,
DROP CONSTRAINT fk_IdJuez,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria) 
ON DELETE CASCADE ON UPDATE CASCADE,
ADD CONSTRAINT fk_IdJuez FOREIGN KEY (IdJuez) REFERENCES Juez(IdJuez) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE Patrocinador
DROP CONSTRAINT fk_NombreDis_Categoria,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria) 
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE Competir
DROP CONSTRAINT fk_NombreDis_Categoria,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria)
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE Evento
DROP CONSTRAINT fk_NombreDis_Categoria,
DROP CONSTRAINT fk_NomLocalidad,
ADD CONSTRAINT fk_NomLocalidad FOREIGN KEY (NomLocalidad) REFERENCES Localidad(NomLocalidad)
ON DELETE CASCADE ON UPDATE CASCADE,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria) 
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE Entrenador
DROP CONSTRAINT fk_NombreDis_Categoria,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria)
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE Ganar
DROP CONSTRAINT fk_NombreDis_Categoria,
DROP CONSTRAINT fk_IdAtleta,
ADD CONSTRAINT fk_NombreDis_Categoria FOREIGN KEY (NombreDis, Categoria) REFERENCES Disciplina(NombreDis, Categoria)
ON DELETE CASCADE ON UPDATE CASCADE,
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta)
ON DELETE CASCADE ON UPDATE CASCADE;

-- correcion hecha en la practica 8

ALTER TABLE Competir
DROP CONSTRAINT pk_competir;

------------------ correciones hechas en la practica 9 ------------

--faltaba el mantenimiento de llave foranea para idatleta de la tabla competir


ALTER TABLE Competir
DROP CONSTRAINT fk_IdAtleta,
ADD CONSTRAINT fk_IdAtleta FOREIGN KEY (IdAtleta) REFERENCES Atleta(IdAtleta)
ON DELETE CASCADE ON UPDATE CASCADE;

-- faltaba añadir la categoria a la llave primaria de patrocinador

ALTER TABLE Patrocinador
DROP CONSTRAINT pk_Patrocinador,
ADD CONSTRAINT pk_Patrocinador PRIMARY KEY (NombreDis, Categoria, Patrocinador);



-- Manejando el formato de ids de las tablas.
ALTER TABLE Atleta
ADD CONSTRAINT check_IdAtleta_formato
CHECK (IdAtleta ~ '^Atl-[0-9]{6}$');

ALTER TABLE Entrenador
ADD CONSTRAINT check_IdEntrenador_formato
CHECK (IdEntrenador ~ '^Ent-[0-9]{6}$');

ALTER TABLE Juez
ADD CONSTRAINT check_IdJuez_formato
CHECK (IdJuez ~ '^Jz-[0-9]{6}$');

ALTER TABLE Arbitro
ADD CONSTRAINT check_IdArbitro_formato
CHECK (IdArbitro ~ '^Arb-[0-9]{6}$');

ALTER TABLE Evento
ADD CONSTRAINT check_IdEvento_formato
CHECK (IdEvento ~ '^Evt-[0-9]{6}$');

ALTER TABLE Entrada
ADD CONSTRAINT check_IdEvento_formato
CHECK (Folio ~ '^Folio-[0-9]{6}$');


-- Cambiando el formato de los telefonos de atletas

ALTER TABLE TelefonoAtleta 
ALTER COLUMN Telefono TYPE VARCHAR(12),
DROP CONSTRAINT check_telefono_atleta,
ADD CONSTRAINT check_telefono_atleta CHECK (Telefono ~ '^[0-9]{3}-[0-9]{3}-[0-9]{4}$');

ALTER TABLE TelefonoEntrenador
ALTER COLUMN Telefono TYPE VARCHAR(12),
DROP CONSTRAINT check_telefono_entrenador,
ADD CONSTRAINT check_telefono_entrenador CHECK (Telefono ~ '^[0-9]{3}-[0-9]{3}-[0-9]{4}$');

ALTER TABLE TelefonoJuez
ALTER COLUMN Telefono TYPE VARCHAR(12),
DROP CONSTRAINT check_telefono_juez,
ADD CONSTRAINT check_telefono_juez CHECK (Telefono ~ '^[0-9]{3}-[0-9]{3}-[0-9]{4}$');

ALTER TABLE TelefonoArbitro
ALTER COLUMN Telefono TYPE VARCHAR(12),
DROP CONSTRAINT check_telefono_arbitro,
ADD CONSTRAINT check_telefono_arbitro CHECK (Telefono ~ '^[0-9]{3}-[0-9]{3}-[0-9]{4}$');

---Correciones finales para el proyecto --------

ALTER TABLE Participar --No es necesario, ya tenemos medalla en ganar
DROP COLUMN Medalla;

ALTER TABLE SupervizarJuez -- faltaba considerar la categoría
DROP CONSTRAINT pk_SupervizarJuez,
ADD CONSTRAINT pk_SupervizarJuez PRIMARY KEY (NombreDis, Categoria, IdJuez);

ALTER TABLE SupervizarArbitro
DROP CONSTRAINT pk_SupervizarArbitro,
ADD CONSTRAINT pk_SupervizarArbitro PRIMARY KEY (NombreDis, Categoria, IdArbitro);

ALTER TABLE Competir
ADD CONSTRAINT pk_Competir PRIMARY KEY (IdAtleta, NombreDis, Categoria);

ALTER TABLE Competir
DROP CONSTRAINT check_anio_competir,
ADD CONSTRAINT check_anio_competir CHECK (Anio >= 1896); -- los primeros juegos olimpicos fueron en 1896

ALTER TABLE Entrada
DROP CONSTRAINT pk_entrada,
ADD CONSTRAINT pk_entrada PRIMARY KEY (Folio);

--Para calcular su precio a partir del evento y su fase
ALTER TABLE Entrada
ADD COLUMN PrecioFinal NUMERIC(10,2);


------------------------ ALTERS hechos apartir de la normalización de la bd ------------------------------------------------------------------------

ALTER TABLE Entrada
DROP COLUMN nomLocalidad; -- Se debe de ubicar este atributo en otra tabla, pero ya está presenta en la tabla Evento, así que no creamos una tabla
						   -- Extra que solo incluya el nombre de la localidad junto al id del evento.


