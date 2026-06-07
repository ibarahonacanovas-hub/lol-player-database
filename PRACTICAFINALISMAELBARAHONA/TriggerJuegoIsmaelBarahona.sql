--Ismael Barahona Cánovas
--Grupo A

--Realiza un disparador que cada vez que se añada, elimine o modifique el salario de un jugador se mantenga actualizado el presupuesto del equipo.
--Contando con que si se borra un jugador recuperas ese dinero.

CREATE OR REPLACE TRIGGER act_pres
AFTER INSERT OR DELETE OR UPDATE OF salario ON GAMES_CONTRATAN
FOR EACH ROW 

BEGIN

    IF INSERTING THEN 
    UPDATE GAMES_EQUIPO
    SET presupuesto =presupuesto -:NEW.salario
    WHERE nombre=:NEW.nombreEquipo;

    ELSIF DELETING THEN
    UPDATE GAMES_EQUIPO
    SET presupuesto=presupuesto+:OLD.salario
    WHERE nombre=:OLD.nombreEquipo;
    
    ELSE 
        UPDATE GAMES_EQUIPO
        SET presupuesto=presupuesto+:OLD.salario
        WHERE nombre=:OLD.nombreEquipo;
        UPDATE GAMES_EQUIPO
        SET presupuesto=presupuesto-:NEW.salario
        WHERE nombre=:NEW.nombreEquipo;
        
    END IF;
    END;
    
    