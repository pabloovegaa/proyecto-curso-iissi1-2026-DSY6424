/*TRIGGER NO MAS DE 5 ARTICULOS EN UNA RESERVA*/
DELIMITER //

CREATE TRIGGER no_mas_de_5_articulos BEFORE INSERT ON reservasArticulo
FOR EACH ROW
BEGIN
    DECLARE numarticulos INT;
    
    SELECT COUNT(*) INTO numarticulos
    FROM reservasArticulo
    WHERE reservas.id=NEW.reservaId;
    
    IF numarticulos>=5 THEN 
    	 SIGNAL SQLSTATE '45000'
    	 SET MESSAGE_TEXT = 'No pueden haber mas de 5 articulos';
    END IF;
    
END //

DELIMITER ;
