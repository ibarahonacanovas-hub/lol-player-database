--Ismael Barahona Cánovas
--Grupo A

--Crear un proceso al que se le pase el nombre de un equipo y muestra por pantalla el pais y el presupuesto de dicho equipo.
--Mostrara el dni y el nombre de todos los jugadores pertenecientes a dicho club.En caso de no existir el equipo se mostrara un mensaje de error 

SET SERVEROUTPUT ON;
BEGIN
jugxEquipos('G2');
END;
/

CREATE OR REPLACE PROCEDURE jugxEquipos(Pnombre GAMES_EQUIPO.nombre%TYPE) AS
 paisequ GAMES_EQUIPO.pais%TYPE; 
 presupu GAMES_EQUIPO.presupuesto%TYPE;
 existeeq INTEGER;
CURSOR CJugadores IS  
   SELECT nombreingame,dni
   FROM GAMES_JUGADORES JOIN GAMES_CONTRATAN USING (dni)
 WHERE nombreEquipo=Pnombre;
 
 BEGIN  
 SELECT COUNT(*)INTO existeeq FROM GAMES_EQUIPO WHERE nombre=Pnombre;
 SELECT pais,presupuesto
 INTO paisequ,presupu
 FROM GAMES_EQUIPO 
 WHERE nombre=Pnombre;
 
 dbms_output.put_line('-------------'); 
 
  dbms_output.put_line('EL EQUIPO '||Pnombre||' '||'DE '||paisequ||' '||'PRESUPUESTO DE : '||presupu||'$');
  
     dbms_output.put_line('----------');  
FOR f_Jugadores IN cJugadores
LOOP
    dbms_output.put_line('DNI: '||f_Jugadores.dni||' NOMBRE INGAME-> ' || f_Jugadores.nombreingame); 
  END LOOP;  
EXCEPTION   WHEN NO_DATA_FOUND THEN      dbms_output.put_line('El equipo ' || Pnombre || ' no existe'); 
END;
