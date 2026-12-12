/*TRIGGER NO MAS DE 5 ARTICULOS EN UNA RESERVA*/
DELIMITER //

CREATE or replace TRIGGER noMasDe5Articulos BEFORE INSERT ON reservasArticulo
FOR EACH ROW
BEGIN
    DECLARE numarticulos INT;
    
    SELECT COUNT(*) INTO numarticulos
    FROM reservasArticulo
    WHERE reservasArticulo.reservaId=NEW.reservaId;
    
    IF numarticulos>=5 THEN 
    	 SIGNAL SQLSTATE '45000'
    	 SET MESSAGE_TEXT = 'No pueden haber mas de 5 articulos';
    END IF;
    
END //

DELIMITER ;


/*TRIGGER RN.05 ANTELACION MAXIMA DE RESERVA DE 14 DIAS*/

DELIMITER //

CREATE or replace TRIGGER antelacionReserva14Dias BEFORE INSERT ON reservas
FOR EACH ROW
BEGIN
    IF DATEDIFF(NEW.fecha,CURDATE())>14 THEN
    	 SIGNAL SQLSTATE '45000'
    	 SET MESSAGE_TEXT = 'No se puede reservar con mas de 14 dias de antelación.';
    END IF;
    
    
    
END //

DELIMITER ;
