-- ============================================
-- SCRIPT COMPLETO PARA CREAR BASE DE DATOS
-- Base de datos: bd_agentr
-- Versión: 2.0 - Completo con todos los datos
-- ============================================

-- Eliminar base de datos si existe
DROP DATABASE IF EXISTS bd_agentr;

-- Crear base de datos
CREATE DATABASE bd_agentr;

-- Usar la base de datos
USE bd_agentr;

-- ============================================
-- TABLA: Empleados
-- ============================================
CREATE TABLE Empleados (
    idEmpleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    puesto VARCHAR(100),
    telefono VARCHAR(15),
    fechaContratacion DATE,
    salario DECIMAL(10,2)
);

-- ============================================
-- TABLA: Clientes
-- ============================================
CREATE TABLE Clientes (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(15),
    correo VARCHAR(100),
    direccion VARCHAR(200)
);

-- ============================================
-- TABLA: Productos (papelería, librería, etc.)
-- ============================================
CREATE TABLE Productos (
    idProducto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200),
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    categoria ENUM('Papelería','Librería','Oficina','Otros') DEFAULT 'Papelería'
);

-- ============================================
-- TABLA: Trámites (SAT, CGC, MINEDUC, RENAP)
-- ============================================
CREATE TABLE Tramites (
    idTramite INT AUTO_INCREMENT PRIMARY KEY,
    tipo ENUM('SAT','CGC','MINEDUC','RENAP') NOT NULL,
    descripcion VARCHAR(200),
    precio DECIMAL(10,2) NOT NULL,
    fechaRegistro DATE NOT NULL,
    idCliente INT,
    idEmpleado INT,
    FOREIGN KEY (idCliente) REFERENCES Clientes(idCliente) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (idEmpleado) REFERENCES Empleados(idEmpleado) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ============================================
-- TABLA: Ventas
-- ============================================
CREATE TABLE Ventas (
    idVenta INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT,
    idEmpleado INT,
    fechaVenta DATE NOT NULL,
    total DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (idCliente) REFERENCES Clientes(idCliente) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (idEmpleado) REFERENCES Empleados(idEmpleado) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ============================================
-- TABLA: Detalle de Venta
-- ============================================
CREATE TABLE DetalleVenta (
    idDetalle INT AUTO_INCREMENT PRIMARY KEY,
    idVenta INT,
    idProducto INT,
    cantidad INT NOT NULL,
    precioUnitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) GENERATED ALWAYS AS (cantidad * precioUnitario) STORED,
    FOREIGN KEY (idVenta) REFERENCES Ventas(idVenta) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (idProducto) REFERENCES Productos(idProducto) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ============================================
-- TABLA: Pagos
-- ============================================
CREATE TABLE Pagos (
    idPago INT AUTO_INCREMENT PRIMARY KEY,
    idVenta INT,
    monto DECIMAL(10,2) NOT NULL,
    metodoPago ENUM('Efectivo','Tarjeta','Transferencia') DEFAULT 'Efectivo',
    fechaPago DATE NOT NULL,
    FOREIGN KEY (idVenta) REFERENCES Ventas(idVenta) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ============================================
-- INSERTAR DATOS: EMPLEADOS (7 empleados)
-- ============================================
INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario) VALUES
('María', 'López', 'Cajera', '5555-1234', '2023-02-12', 3500.00),
('José', 'Ramírez', 'Encargado de Trámites', '5555-5678', '2022-05-05', 4000.00),
('Carlos Alberto', 'Herrera Méndez', 'Supervisor', '5555-1111', '2023-03-01', 4500.00),
('Laura Beatriz', 'Torres García', 'Cajera', '5555-2222', '2023-06-15', 3600.00),
('Fernando Antonio', 'Rivera Martínez', 'Encargado de Inventario', '5555-3333', '2022-09-10', 3800.00),
('Patricia Elena', 'Santos Pérez', 'Coordinadora de Trámites', '5555-4444', '2023-11-20', 4200.00),
('Miguel Ángel', 'Córdoba Sánchez', 'Gerente', '5555-5555', '2022-01-05', 5500.00);

-- ============================================
-- INSERTAR DATOS: CLIENTES (8 clientes)
-- ============================================
INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion) VALUES
('Ana', 'González', '5555-8765', 'ana.g@gmail.com', 'Zona 1, Cobán'),
('Carlos', 'Méndez', '5555-4321', 'cmendez@hotmail.com', 'Barrio El Centro'),
('Julio César', 'Mendoza López', '5555-6666', 'juliocesarmendoza@gmail.com', 'Barrio Centro, Cobán'),
('María Isabel', 'Vega Díaz', '5555-7777', 'marisavegadiaz@hotmail.com', 'Zona 10'),
('Pedro Luis', 'Morales Sánchez', '5555-8888', 'pedroluismorales@gmail.com', 'Barrio San Francisco'),
('Carmen Rosa', 'Fuentes Gutiérrez', '5555-9999', 'carmenrosa@gmail.com', 'Colonia Santa Elena'),
('Manuel Alejandro', 'Barrios Morales', '5555-0000', 'manuelbarrios@gmail.com', 'Barrio El Calvario'),
('Julia Alejandra', 'Hernández Villatoro', '5555-1212', 'juliaalexandra@gmail.com', 'Zona 12');

-- ============================================
-- INSERTAR DATOS: PRODUCTOS (12 productos)
-- ============================================
INSERT INTO Productos (nombre, descripcion, precio, stock, categoria) VALUES
('Cuaderno universitario', '100 hojas, rayado', 18.50, 50, 'Papelería'),
('Lapicero azul', 'Tinta azul, marca Bic', 2.50, 200, 'Papelería'),
('Tijeras escolares', 'Punta roma', 12.00, 30, 'Papelería'),
('Libro de Matemáticas', 'Nivel básico', 55.00, 15, 'Librería'),
('Regla de 30 cm', 'Transparente con marcas en centímetros y pulgadas', 5.50, 80, 'Papelería'),
('Marcador permanente azul', 'Punta fina indeleble azul', 9.00, 60, 'Papelería'),
('Libro de Español', 'Nivel intermedio, gramática y lectura', 58.00, 10, 'Librería'),
('Correcto líquido', 'Líquido corrector blanco', 15.00, 40, 'Papelería'),
('Calculadora científica', 'Funciones avanzadas con pantalla LCD', 120.00, 12, 'Oficina'),
('Carpeta de 3 anillos', 'Azul tamaño carta', 25.00, 35, 'Oficina'),
('Resaltador amarillo', 'Marcador fluorescente punta gruesa', 7.50, 90, 'Papelería'),
('Clip metálico', 'Pinzas de metal tamaño mediano 100 unidades', 12.00, 150, 'Oficina');

-- ============================================
-- INSERTAR DATOS: TRÁMITES (8 trámites)
-- ============================================
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado) VALUES
('SAT', 'Impresión de constancia RTU', 10.00, '2025-10-02', 1, 2),
('RENAP', 'Solicitud de partida de nacimiento', 25.00, '2025-10-03', 2, 2),
('SAT', 'Declaración tributaria', 75.00, '2025-11-01', 3, 6),
('RENAP', 'Solicitud de DPI', 30.00, '2025-11-02', 4, 6),
('MINEDUC', 'Legalización de título', 20.00, '2025-11-03', 5, 2),
('CGC', 'Expedición de certificado', 45.00, '2025-11-04', 6, 6),
('SAT', 'Consulta tributaria', 50.00, '2025-11-05', 7, 2),
('RENAP', 'Copia certificada de acta', 35.00, '2025-11-05', 8, 6);

-- ============================================
-- INSERTAR DATOS: VENTAS (5 ventas)
-- ============================================
INSERT INTO Ventas (idCliente, idEmpleado, fechaVenta, total) VALUES
(1, 1, '2025-10-04', 0.00),  -- Venta 1: Ana con María
(3, 3, '2025-11-01', 0.00),  -- Venta 2: Julio César con Carlos Alberto
(4, 3, '2025-11-02', 0.00),  -- Venta 3: María Isabel con Carlos Alberto
(5, 4, '2025-11-03', 0.00),  -- Venta 4: Pedro Luis con Laura Beatriz
(6, 3, '2025-11-04', 0.00);  -- Venta 5: Carmen Rosa con Carlos Alberto

-- ============================================
-- INSERTAR DATOS: DETALLE DE VENTAS (13 líneas)
-- ============================================
INSERT INTO DetalleVenta (idVenta, idProducto, cantidad, precioUnitario) VALUES
-- Detalles para Venta 1 (Ana)
(1, 1, 2, 18.50),  -- 2 Cuadernos
(1, 2, 3, 2.50),   -- 3 Lapiceros

-- Detalles para Venta 2 (Julio César)
(2, 5, 3, 5.50),   -- 3 Reglas
(2, 6, 2, 9.00),   -- 2 Marcadores azul

-- Detalles para Venta 3 (María Isabel)
(3, 7, 1, 58.00),  -- 1 Libro de Español
(3, 11, 5, 7.50),  -- 5 Resaltadores amarillos

-- Detalles para Venta 4 (Pedro Luis)
(4, 8, 2, 15.00),  -- 2 Correcto líquido
(4, 12, 10, 12.00), -- 10 Clips metálicos

-- Detalles para Venta 5 (Carmen Rosa)
(5, 9, 1, 120.00), -- 1 Calculadora científica
(5, 11, 4, 7.50);  -- 4 Resaltadores amarillos

-- ============================================
-- ACTUALIZAR TOTALES DE VENTAS
-- ============================================
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 1) WHERE idVenta = 1;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 2) WHERE idVenta = 2;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 3) WHERE idVenta = 3;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 4) WHERE idVenta = 4;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 5) WHERE idVenta = 5;

-- ============================================
-- INSERTAR DATOS: PAGOS (5 pagos)
-- ============================================
INSERT INTO Pagos (idVenta, monto, metodoPago, fechaPago) VALUES
(1, 44.50, 'Efectivo', '2025-10-04'),
(2, 34.50, 'Efectivo', '2025-11-01'),
(3, 95.50, 'Tarjeta', '2025-11-02'),
(4, 150.00, 'Transferencia', '2025-11-03'),
(5, 150.00, 'Efectivo', '2025-11-04');

-- ============================================
-- VERIFICACIÓN FINAL
-- ============================================
SELECT '=== BASE DE DATOS CREADA EXITOSAMENTE ===' AS mensaje;

SELECT 'Empleados:' AS tabla, COUNT(*) AS total FROM Empleados
UNION ALL
SELECT 'Clientes:', COUNT(*) FROM Clientes
UNION ALL
SELECT 'Productos:', COUNT(*) FROM Productos
UNION ALL
SELECT 'Trámites:', COUNT(*) FROM Tramites
UNION ALL
SELECT 'Ventas:', COUNT(*) FROM Ventas
UNION ALL
SELECT 'Detalles:', COUNT(*) FROM DetalleVenta
UNION ALL
SELECT 'Pagos:', COUNT(*) FROM Pagos;

SELECT '=== LEE ESTAS INSTRUCCIONES ===' AS mensaje;
SELECT '1. Abre MySQL Workbench' AS paso;
SELECT '2. Abre este archivo: bd_agentr_completo.sql' AS paso;
SELECT '3. Ejecuta TODO el archivo (Ctrl+Shift+Enter)' AS paso;
SELECT '4. Espera a que termine sin errores' AS paso;
SELECT '5. Ya puedes usar la aplicación Python' AS paso;

-- ============================================
-- FIN DEL SCRIPT
-- ============================================

