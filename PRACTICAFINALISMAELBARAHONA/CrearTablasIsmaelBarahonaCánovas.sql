--Ismael Barahona Cánovas
--GRUPO A

--EQUIPO (nombre,pais,presupuesto)
CREATE TABLE GAMES_EQUIPO(
    nombre VARCHAR (40)CONSTRAINT GAMES_PK_equipo PRIMARY KEY,
    pais VARCHAR(40),
    presupuesto int
);

--JUGADORES (DNI,nombreingame,nombreJuego,nifempresa)
CREATE TABLE GAMES_JUGADORES(
    dni VARCHAR (9)CONSTRAINT GAMES_PK_jugadores PRIMARY KEY,
    nombreingame VARCHAR(40)
    
);

--CONTRATAN(nombreEquipo,dnijugador,salario)
CREATE TABLE GAMES_CONTRATAN(
    nombreEquipo VARCHAR(40),
    dni VARCHAR(9),
    salario int,
    CONSTRAINT GAMES_PK_contratan PRIMARY KEY (nombreEquipo,dni),
    CONSTRAINT GAMES_FK_contratan_equip FOREIGN KEY (nombreEquipo)
        REFERENCES GAMES_EQUIPO (nombre),
    CONSTRAINT GAMES_FK_contratan_jug FOREIGN KEY (dni)
        REFERENCES GAMES_JUGADORES (dni)
);

--EMPRESA(NIF,siglas)
CREATE TABLE GAMES_EMPRESA(
    NIF VARCHAR(9) CONSTRAINT GAMES_PK_empresa PRIMARY KEY,
    siglas VARCHAR(5)
);

--JUEGO(NIFempresa,titulo,tipo)
CREATE TABLE GAMES_JUEGO(
    NIFempresa VARCHAR(9),
    titulo VARCHAR(30),
    tipo VARCHAR(9),    
    CONSTRAINT GAMES_PK_JUEGO PRIMARY KEY(NIFempresa,titulo),
    CONSTRAINT GAMES_PK_juego_emp FOREIGN KEY (NIFempresa)
    REFERENCES GAMES_EMPRESA (NIF)
);

ALTER TABLE GAMES_JUEGO ADD
    CONSTRAINT GAMES_CK_JUEGO
    CHECK (tipo IN ('MOBA', 'Shooter', 'RPG', 'SPORT'));

--TORNEOS (fechadeinicio,premio,nombre,numeromaxdeequipos)
CREATE TABLE GAMES_TORNEOS(
    fechadeinicio DATE CONSTRAINT GAMES_PK_torneos PRIMARY KEY,
    premio int,
    nombretorneo VARCHAR(20),
    numEquipos int
);

--PARTICIPAN (nombredelequipo,fechadeltorneo)
CREATE TABLE GAMES_PARTICIPAN(
    nombreParticipante VARCHAR(40),
    fecha DATE,
    CONSTRAINT GAMES_PK_participan PRIMARY KEY (nombreParticipante,fecha),
    CONSTRAINT GAMES_FK_participan_equpart FOREIGN KEY (nombreParticipante)
        REFERENCES GAMES_EQUIPO (nombre),
    CONSTRAINT GAMES_FK_participan_fec FOREIGN KEY (fecha)
        REFERENCES GAMES_TORNEOS (fechadeinicio)
);

--JUEGAN (dniJugador,tituloJuego,NIFempresa,horas)
CREATE TABLE GAMES_JUEGAN(
    dniJugador VARCHAR(9), 
    NIFempresa VARCHAR(9),
    titulojuego VARCHAR(30),
    horas int,
    CONSTRAINT GAMES_PK_juegan PRIMARY KEY (dniJugador, NIFempresa, tituloJuego),
    CONSTRAINT GAMES_FK_juegan_juga FOREIGN KEY (dniJugador) 
         REFERENCES GAMES_JUGADORES(dni),
    CONSTRAINT GAMES_FK_juegan_juego FOREIGN KEY (NIFempresa, titulojuego) 
         REFERENCES GAMES_JUEGO
); 
