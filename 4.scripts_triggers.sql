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
/*TRIGGER RN.01 EXCLUSIVIDAD DE RESERVA POR PISTA*/
DELIMITER //
    
CREATE OR REPLACE TRIGGER solapeDePista
BEFORE INSERT ON reservasPista FOR EACH ROW
BEGIN
  IF EXISTS (SELECT * FROM reservas n
      JOIN reservasPista rp ON rp.pistaId = NEW.pistaId
      JOIN reservas r ON r.id = rp.reservaId
      WHERE n.id = NEW.reservaId AND r.fecha = n.fecha
        AND r.horaInicio < n.horaFin AND n.horaInicio < r.horaFin) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La pista ya está reservada';
  END IF;
END //

DELIMITER ;

/*TRIGGER RN.02 LIMITE DE RESERVAS POR SOCIO*/

DELIMITER //

CREATE or replace TRIGGER no2ReservasSimultaneas BEFORE INSERT ON reservas
FOR EACH ROW
BEGIN
    DECLARE numeroReservasActuales INT;
    
    SELECT COUNT(*) INTO numeroReservasActuales
    FROM reservas
    WHERE reservas.socioId=NEW.socioId AND TIMESTAMP(reservas.fecha,reservas.horaFin)>NOW();
    
    
    IF numeroReservasActuales>=2 THEN
    	 SIGNAL SQLSTATE '45000'
    	 SET MESSAGE_TEXT = 'No se pueden tener mas de 2 reservas a la vez';
    END IF;
    
END //

DELIMITER ;

/*TRIGGER RN.03 NO SE PUEDA CANCELAR LA RESERVA 12 HORAS ANTES*/

DELIMITER //

CREATE or replace TRIGGER noCancelar12HorasAntes BEFORE DELETE ON reservas
FOR EACH ROW
BEGIN
    
    IF TIMESTAMPDIFF(MINUTE,NOW(),TIMESTAMP(OLD.fecha,OLD.horaInicio)) BETWEEN 0 AND 719 THEN
    	 SIGNAL SQLSTATE '45000'
    	 SET MESSAGE_TEXT = 'No se puede eliminar una reserva 12 horas antes.';
    END IF;
    
END //

DELIMITER ;

/*TRIGGER RN.04 INCOMPATIBILIDAD POR MANTENIMIENTO*/
DELIMITER ;

CREATE OR REPLACE TRIGGER estaEnMantenimiento
BEFORE INSERT ON reservasPista FOR EACH ROW
BEGIN
  IF EXISTS (SELECT * FROM reservas 
      JOIN mantenimientos ON mantenimientos.pistaId = NEW.pistaId
      WHERE reservas.id = NEW.reservaId AND reservas.fecha >= mantenimientos.fechaInicio
        AND (mantenimientos.fechaFin IS NULL OR reservas.fecha <= mantenimientos.fechaFin)) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La pista está en mantenimiento';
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
