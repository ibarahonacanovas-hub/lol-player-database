--Ismael Barahona Cánovas
--GRUPO A

--CONSULTAS

--1.Muestra todos los jugadores del equipo de Vitality ordenados alfabeticamente por el nombre
SELECT j.dni,j.nombreingame AS NOMBREJUGADOR 
FROM GAMES_JUGADORES j JOIN GAMES_CONTRATAN c ON j.dni=c.dni
                    JOIN GAMES_EQUIPO ON c.nombreequipo=nombre
WHERE nombreEquipo='VITALITY'
ORDER BY j.nombreingame ;
/*
DNI       NOMBREJUGADOR                           
--------- ----------------------------------------
15487629X Carzzy                                  
02549687C Perkz 
*/

--2.Muestra el nombre del jugador y el del equipo del jugador con dni 89723468B
SELECT j.nombreingame,nombre AS Equipo
FROM GAMES_JUGADORES j JOIN GAMES_CONTRATAN c ON j.dni=c.dni
                    JOIN GAMES_EQUIPO ON nombre=nombreEquipo
 WHERE j.dni='89723468B';
 /*
 NOMBREINGAME                             EQUIPO                                  
---------------------------------------- ----------------------------------------
Th3antonio                               GIANTS     
*/

--3.Muestra fecha y nombre del torneo con el maximo de equipos apuntados 
SELECT fechadeinicio AS FECHA,nombretorneo
FROM GAMES_TORNEOS
WHERE numequipos =(SELECT MAX(numEquipos)FROM GAMES_TORNEOS);
/*
FECHA    NOMBRETORNEO        
-------- --------------------
31/12/22 WORDLS 
*/
                        
--4.Muestra todos los juegos del tipo MOBA
SELECT titulo,siglas
FROM GAMES_JUEGO JOIN GAMES_EMPRESA ON NIFempresa=NIF
WHERE tipo='MOBA';

/*
TITULO                         SIGLA
------------------------------ -----
League of Legends              RIOT 
*/

--5.Muestra el dni,nombre de jugador y pais del equipo con el jugador con mejor salario
SELECT j.nombreingame,j.dni,pais
FROM GAMES_JUGADORES j JOIN GAMES_CONTRATAN c ON j.dni=c.dni
                        JOIN GAMES_EQUIPO ON c.nombreEquipo=nombre
GROUP BY j.dni,j.nombreingame,pais
HAVING SUM (c.salario)>=ALL(SELECT SUM(salario)
                            FROM GAMES_CONTRATAN
                            GROUP BY dni);
/*
SELECT j.dni,nombreingame,pais AS PAISEQUIPO
FROM GAMES_JUGADORES j JOIN GAMES_CONTRATAN c ON j.dni=c.dni
                    JOIN GAMES_EQUIPO ON c.nombreEquipo=nombre
WHERE salario=(SELECT MAX(salario)FROM GAMES_CONTRATAN);
*/
/*

DNI       NOMBREINGAME                             PAISEQUIPO                              
--------- ---------------------------------------- ----------------------------------------
48756397L Caps                                     ALEMANIA      
*/

--6.Muestra los equipos con minimo de dos jugadores en sus filas
SELECT nombre
FROM GAMES_EQUIPO JOIN GAMES_CONTRATAN ON nombre=nombreEquipo
GROUP BY nombre
HAVING COUNT(*)>=2;
/*
NOMBRE                                  
----------------------------------------
FNATIC
G2
VITALITY
*/

--7.Muestra el nombre del torneo en el que participa ASTRALIS junto a uno de sus jugadores
SELECT nombretorneo,nombreingame
FROM GAMES_TORNEOS JOIN GAMES_PARTICIPAN ON fechadeinicio=fecha
                    JOIN GAMES_EQUIPO ON nombreParticipante=nombre
                    JOIN GAMES_CONTRATAN ON nombre=nombreEquipo
                    JOIN GAMES_JUGADORES USING (dni)
                    
WHERE nombreParticipante='ASTRALIS';
/*
NOMBRETORNEO         NOMBREINGAME                            
-------------------- ----------------------------------------
ESL COLOGNE          Device    
*/
--8.Muestra el numero de contratos con jugadores que tienen la letra e
SELECT COUNT (DISTINCT dni)AS NUMERCONTRATOS
FROM GAMES_CONTRATAN JOIN GAMES_JUGADORES USING (dni)
WHERE nombreingame LIKE '%e%';
/*
NUMERCONTRATOS
--------------
             5
*/
