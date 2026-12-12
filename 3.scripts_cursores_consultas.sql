
-- 1. CONSULTAS DE REQUISITOS DE INFORMACIÓN (R.I.01 - R.I.04) Y ESTADÍSTICAS

-- R.I.01: Listado general de usuarios indicando su rol (Socio o Administrador)
SELECT 
  u.id AS usuarioId,
  u.dni,
  u.nombre,
  u.telefono,
  CASE 
    WHEN s.id IS NOT NULL THEN 'Socio'
    WHEN a.id IS NOT NULL THEN 'Administrador'
    ELSE 'Sin rol asignado'
  END AS rol,
  s.fechaAlta
FROM usuarios u
LEFT JOIN socios s ON u.id = s.usuarioId
LEFT JOIN administradores a ON u.id = a.usuarioId
ORDER BY u.id ASC;

-- R.I.02: Catálogo de pistas con tarifas, características y estado de mantenimiento actual
SELECT 
  p.id AS pistaId,
  p.superficie,
  IF(p.esCubierta, 'Cubierta', 'Exterior') AS tipoPista,
  p.precioHora,
  IF(
    EXISTS (
      SELECT 1 FROM mantenimientos m
      WHERE m.pistaId = p.id
        AND CURDATE() >= m.fechaInicio
        AND (m.fechaFin IS NULL OR CURDATE() <= m.fechaFin)
    ),
    'En mantenimiento',
    'Operativa'
  ) AS estadoActual
FROM pistas p
ORDER BY p.id ASC;

-- R.I.03: Historial de reservas de un socio con cálculo del importe total (/precioTotal)
SELECT 
  u.dni,
  u.nombre AS socio,
  s.id AS socioId,
  r.id AS reservaId,
  r.fecha,
  r.horaInicio,
  r.horaFin,
  p.id AS pistaId,
  p.superficie,
  COALESCE(rp.precio, 0) + COALESCE(SUM(ra.cantidad * ra.precio), 0) AS precioTotal,
  IF(r.fechaPago IS NULL, 'Pendiente de pago', CONCAT('Pagada el ', r.fechaPago)) AS estadoPago
FROM usuarios u
JOIN socios s ON u.id = s.usuarioId
JOIN reservas r ON s.id = r.socioId
LEFT JOIN reservasPista rp ON r.id = rp.reservaId
LEFT JOIN pistas p ON rp.pistaId = p.id
LEFT JOIN ReservasArticulo ra ON r.id = ra.reservaId
WHERE u.dni = '11111111A'
GROUP BY r.id, u.dni, u.nombre, s.id, r.fecha, r.horaInicio, r.horaFin, p.id, p.superficie, rp.precio, r.fechaPago
ORDER BY r.fecha DESC, r.horaInicio DESC;

-- R.I.04: Parrilla diaria de ocupación de pistas (excluyendo pistas en mantenimiento)
SELECT 
  p.id AS pistaId,
  p.superficie,
  IF(p.esCubierta, 'Cubierta', 'Exterior') AS tipoPista,
  r.fecha,
  r.horaInicio,
  r.horaFin,
  u.nombre AS reservadoPor
FROM pistas p
LEFT JOIN reservasPista rp ON p.id = rp.pistaId
LEFT JOIN reservas r ON rp.reservaId = r.id AND r.fecha = '2026-11-03'
LEFT JOIN socios s ON r.socioId = s.id
LEFT JOIN usuarios u ON s.usuarioId = u.id
WHERE p.id NOT IN (
  SELECT m.pistaId 
  FROM mantenimientos m 
  WHERE '2026-11-03' >= m.fechaInicio 
    AND (m.fechaFin IS NULL OR '2026-11-03' <= m.fechaFin)
)
ORDER BY p.id ASC, r.horaInicio ASC;

-- Consulta 5: Control de socios con deuda pendiente (apoya RN.Deuda > 500€)
SELECT 
  u.dni,
  u.nombre,
  s.id AS socioId,
  fDeudaSocio(s.id) AS deudaPendiente
FROM usuarios u
JOIN socios s ON u.id = s.usuarioId
WHERE fDeudaSocio(s.id) > 0
ORDER BY deudaPendiente DESC;

-- Consulta 6: Estadística de reservas totales e ingresos generados por cada pista
SELECT 
  p.id AS pistaId,
  p.superficie,
  COUNT(rp.reservaId) AS totalReservas,
  COALESCE(SUM(rp.precio), 0) AS ingresosPista
FROM pistas p
LEFT JOIN reservasPista rp ON p.id = rp.pistaId
GROUP BY p.id, p.superficie
ORDER BY ingresosPista DESC;


-----------------------------------------------------------------------------------------------------
-- 2. PROCEDIMIENTO CON CURSOR

DELIMITER //

-- Cursor: Recorre todos los socios para generar un informe consolidado de actividad y deuda
CREATE OR REPLACE PROCEDURE pInformeSociosCursor()
BEGIN
  DECLARE v_fin INT DEFAULT 0;
  DECLARE v_socioId INT;
  DECLARE v_dni VARCHAR(9);
  DECLARE v_nombre VARCHAR(64);
  DECLARE v_totalReservas INT;
  DECLARE v_deuda DECIMAL(10,2);

  DECLARE cur_socios CURSOR FOR
    SELECT s.id, u.dni, u.nombre
    FROM socios s
    JOIN usuarios u ON s.usuarioId = u.id
    ORDER BY s.id ASC;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;

  DROP TEMPORARY TABLE IF EXISTS tmp_informe_socios;
  CREATE TEMPORARY TABLE tmp_informe_socios (
    socioId INT,
    dni VARCHAR(9),
    nombre VARCHAR(64),
    totalReservas INT,
    deudaPendiente DECIMAL(10,2),
    estadoCuenta VARCHAR(30)
  );

  OPEN cur_socios;

  bucle_socios: LOOP
    FETCH cur_socios INTO v_socioId, v_dni, v_nombre;
    IF v_fin = 1 THEN
      LEAVE bucle_socios;
    END IF;

    SELECT COUNT(*) INTO v_totalReservas
    FROM reservas
    WHERE socioId = v_socioId;

    SET v_deuda = fDeudaSocio(v_socioId);

    INSERT INTO tmp_informe_socios (socioId, dni, nombre, totalReservas, deudaPendiente, estadoCuenta)
    VALUES (
      v_socioId,
      v_dni,
      v_nombre,
      v_totalReservas,
      v_deuda,
      IF(v_deuda > 500, 'Bloqueado por deuda', 'Al corriente / Habilitado')
    );
  END LOOP bucle_socios;

  CLOSE cur_socios;

  SELECT * FROM tmp_informe_socios;
  DROP TEMPORARY TABLE IF EXISTS tmp_informe_socios;
END //

DELIMITER ;
