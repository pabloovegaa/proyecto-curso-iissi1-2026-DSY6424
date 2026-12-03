-- Insertar datos en la tabla Usuarios
INSERT INTO Usuarios (dni, nombre, telefono) VALUES
('11111111A', 'Carlos', '600000001'),
('22222222B', 'Rafael', '600000002'),
('33333333C', 'Kevin', '600000003'),
('44444444D', 'Tomas', '600000004');

-- Insertar datos en la tabla Empleados
-- El usuarioId corresponde al segundo usuario, que es un empleado
INSERT INTO Socios (fechaAlta, usuarioId) VALUES
('2025-10-20' ,1);
INSERT INTO Socios (fechaAlta, usuarioId) VALUES
('2026-10-21',4);

-- Insertar datos en la tabla Clientes
-- Corresponde a los usuarios cliente
INSERT INTO Administradores (usuarioId) VALUES
(2),
(3); 

-- Insertar datos en la tabla TiposProducto
-- Insertar datos en la tabla TiposProducto
INSERT INTO Reservas (fecha,horaInicio,horaFin,fechaPago,socioId) VALUES
('2026-11-03','14:00:00','15:00:00','2026-11-02',1),
('2026-11-05','14:00:00','15:00:00',NULL,2);
-- Pistas
INSERT INTO Pistas (numero, precioHora, superficie, esCubierta) VALUES
(1, 12.00, 'Cesped', FALSE),
(2, 15.00, 'Cristal', TRUE);

-- Articulos
INSERT INTO Articulos (nombre, precio) VALUES
('Raqueta', 3.00),
('Bote de pelotas', 5.00),
('Toalla', 1.50);

-- Mantenimientos (no coinciden con las fechas de las reservas)
INSERT INTO Mantenimientos (fechaInicio, fechaFin, descripcion, estado, pistaId) VALUES
('2026-09-01', '2026-09-03', 'Cambio de red', 'Finalizado', 1),
('2026-12-01', NULL, 'Reparar iluminacion', 'Pendiente', 2);

-- Pistas de cada reserva
INSERT INTO ReservasPistas (reservaId, pistaId, precio) VALUES
(1, 1, 12.00),
(2, 2, 15.00);

-- Articulos de cada reserva
INSERT INTO ReservasArticulos (reservaId, articuloId, cantidad, precio) VALUES
(1, 1, 2, 3.00),
(1, 2, 1, 5.00),
(2, 3, 2, 1.50);
