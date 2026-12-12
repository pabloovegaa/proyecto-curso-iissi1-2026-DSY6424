/* TRIGGER NO MAS DE 5 ARTICULOS EN UNA RESERVA */
DELIMITER //

CREATE OR REPLACE TRIGGER noMasDe5Articulos BEFORE INSERT ON ReservasArticulo
FOR EACH ROW
BEGIN
    DECLARE numarticulos INT;
    
    SELECT COUNT(*) INTO numarticulos
    FROM ReservasArticulo
    WHERE ReservasArticulo.reservaId = NEW.reservaId;
    
    IF numarticulos >= 5 THEN 
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No pueden haber mas de 5 articulos';
    END IF;
END //

DELIMITER ;

/* TRIGGER RN.01 EXCLUSIVIDAD DE RESERVA POR PISTA */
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

/* TRIGGER RN.02 LIMITE DE RESERVAS POR SOCIO */
DELIMITER //

CREATE OR REPLACE TRIGGER no2ReservasSimultaneas BEFORE INSERT ON reservas
FOR EACH ROW
BEGIN
    DECLARE numeroReservasActuales INT;
    
    SELECT COUNT(*) INTO numeroReservasActuales
    FROM reservas
    WHERE reservas.socioId = NEW.socioId AND TIMESTAMP(reservas.fecha, reservas.horaFin) > NOW();
    
    IF numeroReservasActuales >= 2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se pueden tener mas de 2 reservas a la vez';
    END IF;
END //

DELIMITER ;

/* TRIGGER RN.03 ANTELACIÓN MÍNIMA PARA CANCELACIÓN */
DELIMITER //

CREATE OR REPLACE TRIGGER noCancelar12HorasAntes BEFORE DELETE ON reservas
FOR EACH ROW
BEGIN
    IF TIMESTAMPDIFF(MINUTE, NOW(), TIMESTAMP(OLD.fecha, OLD.horaInicio)) BETWEEN 0 AND 719 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede eliminar una reserva 12 horas antes.';
    END IF;
END //

DELIMITER ;

/* TRIGGER RN.04 INCOMPATIBILIDAD POR MANTENIMIENTO */
DELIMITER //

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

/* TRIGGER RN.05 ANTELACION MAXIMA DE RESERVA DE 14 DIAS */
DELIMITER //

CREATE OR REPLACE TRIGGER antelacionReserva14Dias BEFORE INSERT ON reservas
FOR EACH ROW
BEGIN
    IF DATEDIFF(NEW.fecha, CURDATE()) > 14 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede reservar con mas de 14 dias de antelación.';
    END IF;
END //

DELIMITER ;

/* TRIGGER RN.Deuda IMPEDIR RESERVAR CON DEUDA SUPERIOR A 500 EUROS */
DELIMITER //

CREATE OR REPLACE TRIGGER tDeudaMaxima
BEFORE INSERT ON reservas FOR EACH ROW
BEGIN
    DECLARE deuda DECIMAL(10,2);

    SET deuda = (
        SELECT COALESCE(SUM(t.importe), 0)
        FROM (
            SELECT reservaId, precio AS importe FROM reservasPista
            UNION ALL
            SELECT reservaId, cantidad * precio AS importe FROM ReservasArticulo
        ) t
        JOIN reservas r ON r.id = t.reservaId
        WHERE r.socioId = NEW.socioId AND r.fechaPago IS NULL
    );

    IF deuda > 500 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El socio tiene una deuda pendiente superior a 500 euros';
    END IF;
END //

DELIMITER ;

/* TRIGGERS HERENCIA DISJUNTA (Usuario -> Socio / Administrador) */
DELIMITER //

CREATE OR REPLACE TRIGGER tSocioDisjunto
BEFORE INSERT ON socios FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM administradores WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario ya está registrado como administrador';
    END IF;
END //

CREATE OR REPLACE TRIGGER tAdministradorDisjunto
BEFORE INSERT ON administradores FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM socios WHERE usuarioId = NEW.usuarioId) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario ya está registrado como socio';
    END IF;
END //

DELIMITER ;
