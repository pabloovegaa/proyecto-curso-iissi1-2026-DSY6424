DELIMITER //

-- Función: Devuelve la deuda pendiente total (reservas con fechaPago IS NULL) de un socio
CREATE OR REPLACE FUNCTION fDeudaSocio(p_socioId INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
  DECLARE v_deuda DECIMAL(10,2);

  SELECT COALESCE(SUM(t.importe), 0) INTO v_deuda
  FROM (
    SELECT reservaId, precio AS importe FROM reservasPista
    UNION ALL
    SELECT reservaId, cantidad * precio AS importe FROM ReservasArticulo
  ) t
  JOIN reservas r ON r.id = t.reservaId
  WHERE r.socioId = p_socioId AND r.fechaPago IS NULL;

  RETURN v_deuda;
END //

-- Procedimiento 1: Alta transaccional de un Socio (garantiza la jerarquía completa)
CREATE OR REPLACE PROCEDURE pRegistrarSocio(
  IN p_dni VARCHAR(9),
  IN p_nombre VARCHAR(64),
  IN p_telefono INT(9),
  IN p_fechaAlta DATE
)
BEGIN
  DECLARE v_usuarioId INT;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  INSERT INTO usuarios (dni, nombre, telefono)
  VALUES (p_dni, p_nombre, p_telefono);

  SET v_usuarioId = LAST_INSERT_ID();

  INSERT INTO socios (fechaAlta, usuarioId)
  VALUES (COALESCE(p_fechaAlta, CURDATE()), v_usuarioId);

  COMMIT;
END //

-- Procedimiento 2: Alta transaccional de un Administrador (garantiza la jerarquía completa)
CREATE OR REPLACE PROCEDURE pRegistrarAdministrador(
  IN p_dni VARCHAR(9),
  IN p_nombre VARCHAR(64),
  IN p_telefono INT(9)
)
BEGIN
  DECLARE v_usuarioId INT;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  INSERT INTO usuarios (dni, nombre, telefono)
  VALUES (p_dni, p_nombre, p_telefono);

  SET v_usuarioId = LAST_INSERT_ID();

  INSERT INTO administradores (usuarioId)
  VALUES (v_usuarioId);

  COMMIT;
END //

-- Procedimiento 3: Creación transaccional de una reserva con pista asignada
CREATE OR REPLACE PROCEDURE pReservarPista(
  IN p_socioId INT,
  IN p_pistaId INT,
  IN p_fecha DATE,
  IN p_horaInicio TIME,
  IN p_horaFin TIME
)
BEGIN
  DECLARE v_reservaId INT;
  DECLARE v_precioHora DECIMAL(10,2);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  SELECT precioHora INTO v_precioHora
  FROM pistas
  WHERE id = p_pistaId;

  INSERT INTO reservas (fecha, horaInicio, horaFin, fechaPago, socioId)
  VALUES (p_fecha, p_horaInicio, p_horaFin, NULL, p_socioId);

  SET v_reservaId = LAST_INSERT_ID();

  INSERT INTO reservasPista (precio, reservaId, pistaId)
  VALUES (v_precioHora, v_reservaId, p_pistaId);

  COMMIT;
END //

DELIMITER ;
