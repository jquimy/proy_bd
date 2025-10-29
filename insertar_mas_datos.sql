-- ============================================
-- ARCHIVO PARA AGREGAR MÁS DATOS A LA BASE
-- Ejecutar esto DESPUÉS de ejecutar basededatos.sql
-- ============================================

-- PASO 1: Insertar empleados nuevos (estos serán IDs 3, 4, 5, 6, 7)
INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
VALUES
('Carlos Alberto', 'Herrera Méndez', 'Supervisor', '5555-1111', '2023-03-01', 4500.00),
('Laura Beatriz', 'Torres García', 'Cajera', '5555-2222', '2023-06-15', 3600.00),
('Fernando Antonio', 'Rivera Martínez', 'Encargado de Inventario', '5555-3333', '2022-09-10', 3800.00),
('Patricia Elena', 'Santos Pérez', 'Coordinadora de Trámites', '5555-4444', '2023-11-20', 4200.00),
('Miguel Ángel', 'Córdoba Sánchez', 'Gerente', '5555-5555', '2022-01-05', 5500.00);

-- PASO 2: Insertar clientes nuevos (estos serán IDs 3, 4, 5, 6, 7, 8)
INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
VALUES
('Julio César', 'Mendoza López', '5555-6666', 'juliocesarmendoza@gmail.com', 'Barrio Centro, Cobán'),
('María Isabel', 'Vega Díaz', '5555-7777', 'marisavegadiaz@hotmail.com', 'Zona 10'),
('Pedro Luis', 'Morales Sánchez', '5555-8888', 'pedroluismorales@gmail.com', 'Barrio San Francisco'),
('Carmen Rosa', 'Fuentes Gutiérrez', '5555-9999', 'carmenrosa@gmail.com', 'Colonia Santa Elena'),
('Manuel Alejandro', 'Barrios Morales', '5555-0000', 'manuelbarrios@gmail.com', 'Barrio El Calvario'),
('Julia Alejandra', 'Hernández Villatoro', '5555-1212', 'juliaalexandra@gmail.com', 'Zona 12');

-- PASO 3: Insertar productos nuevos (estos serán IDs 5, 6, 7, 8, 9, 10, 11, 12)
INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
VALUES
('Regla de 30 cm', 'Transparente con marcas en centímetros y pulgadas', 5.50, 80, 'Papelería'),
('Marcador permanente azul', 'Punta fina indeleble azul', 9.00, 60, 'Papelería'),
('Libro de Español', 'Nivel intermedio, gramática y lectura', 58.00, 10, 'Librería'),
('Correcto líquido', 'Líquido corrector blanco', 15.00, 40, 'Papelería'),
('Calculadora científica', 'Funciones avanzadas con pantalla LCD', 120.00, 12, 'Oficina'),
('Carpeta de 3 anillos', 'Azul tamaño carta', 25.00, 35, 'Oficina'),
('Resaltador amarillo', 'Marcador fluorescente punta gruesa', 7.50, 90, 'Papelería'),
('Clip metálico', 'Pinzas de metal tamaño mediano 100 unidades', 12.00, 150, 'Oficina');

-- PASO 4: Insertar trámites nuevos
-- Empleados: ID 1=María, 2=José, 3=Carlos, 4=Laura, 5=Fernando, 6=Patricia, 7=Miguel
-- Clientes: ID 1=Ana, 2=Carlos, 3=Julio César, 4=María Isabel, 5=Pedro Luis, 6=Carmen Rosa, 7=Manuel, 8=Julia
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
VALUES
('SAT', 'Declaración tributaria', 75.00, '2025-11-01', 3, 6),
('RENAP', 'Solicitud de DPI', 30.00, '2025-11-02', 4, 6),
('MINEDUC', 'Legalización de título', 20.00, '2025-11-03', 5, 2),
('CGC', 'Expedición de certificado', 45.00, '2025-11-04', 6, 6),
('SAT', 'Consulta tributaria', 50.00, '2025-11-05', 7, 2),
('RENAP', 'Copia certificada de acta', 35.00, '2025-11-05', 8, 6);

-- PASO 5: Insertar ventas nuevas
-- Clientes: 3=Julio César, 4=María Isabel, 5=Pedro Luis, 6=Carmen Rosa
-- Empleados: 3=Carlos Alberto, 4=Laura Beatriz
INSERT INTO Ventas (idCliente, idEmpleado, fechaVenta, total)
VALUES
(3, 3, '2025-11-01', 0.00),
(4, 3, '2025-11-02', 0.00),
(5, 4, '2025-11-03', 0.00),
(6, 3, '2025-11-04', 0.00);

-- PASO 6: Insertar detalles de ventas
-- Ventas: ID 1=original, 2=Venta Julio César, 3=Venta María Isabel, 4=Venta Pedro Luis, 5=Venta Carmen Rosa
-- Productos: 5=Regla, 6=Marcador, 7=Libro Español, 8=Correcto, 9=Calculadora, 11=Resaltador, 12=Clip
INSERT INTO DetalleVenta (idVenta, idProducto, cantidad, precioUnitario)
VALUES
(2, 5, 3, 5.50),
(2, 6, 2, 9.00),
(3, 7, 1, 58.00),
(3, 11, 5, 7.50),
(4, 8, 2, 15.00),
(4, 12, 10, 12.00),
(5, 9, 1, 120.00),
(5, 11, 4, 7.50);

-- PASO 7: Actualizar totales de ventas
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 2) WHERE idVenta = 2;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 3) WHERE idVenta = 3;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 4) WHERE idVenta = 4;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 5) WHERE idVenta = 5;

-- PASO 8: Insertar pagos de las ventas
INSERT INTO Pagos (idVenta, monto, metodoPago, fechaPago)
VALUES
(2, 34.50, 'Efectivo', '2025-11-01'),
(3, 95.50, 'Tarjeta', '2025-11-02'),
(4, 150.00, 'Transferencia', '2025-11-03'),
(5, 150.00, 'Efectivo', '2025-11-04');

-- ============================================
-- RESUMEN DE LO QUE SE AGREGÓ
-- ============================================
-- Empleados: 5 nuevos (IDs 3-7)
-- Clientes: 6 nuevos (IDs 3-8)
-- Productos: 8 nuevos (IDs 5-12)
-- Trámites: 6 nuevos
-- Ventas: 4 nuevas (IDs 2-5)
-- Detalles: 8 líneas de detalle
-- Pagos: 4 nuevos

