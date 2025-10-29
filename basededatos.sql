-- Crear base de datos
CREATE DATABASE bd_agentr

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
    FOREIGN KEY (idCliente) REFERENCES Clientes(idCliente),
    FOREIGN KEY (idEmpleado) REFERENCES Empleados(idEmpleado)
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
    FOREIGN KEY (idCliente) REFERENCES Clientes(idCliente),
    FOREIGN KEY (idEmpleado) REFERENCES Empleados(idEmpleado)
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
    FOREIGN KEY (idVenta) REFERENCES Ventas(idVenta),
    FOREIGN KEY (idProducto) REFERENCES Productos(idProducto)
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
    FOREIGN KEY (idVenta) REFERENCES Ventas(idVenta)
);

-- ============================================
-- DATOS DE EJEMPLO
-- ============================================

-- Empleados
INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
VALUES
('María', 'López', 'Cajera', '5555-1234', STR_TO_DATE('12/02/2023', '%d/%m/%Y'), 3500.00),
('José', 'Ramírez', 'Encargado de Trámites', '5555-5678', STR_TO_DATE('05/05/2022', '%d/%m/%Y'), 4000.00);

-- Clientes
INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
VALUES
('Ana', 'González', '5555-8765', 'ana.g@gmail.com', 'Zona 1, Cobán'),
('Carlos', 'Méndez', '5555-4321', 'cmendez@hotmail.com', 'Barrio El Centro');

-- Productos
INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
VALUES
('Cuaderno universitario', '100 hojas, rayado', 18.50, 50, 'Papelería'),
('Lapicero azul', 'Tinta azul, marca Bic', 2.50, 200, 'Papelería'),
('Tijeras escolares', 'Punta roma', 12.00, 30, 'Papelería'),
('Libro de Matemáticas', 'Nivel básico', 55.00, 15, 'Librería');

-- Trámites
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
VALUES
('SAT', 'Impresión de constancia RTU', 10.00, STR_TO_DATE('02/10/2025', '%d/%m/%Y'), 1, 2),
('RENAP', 'Solicitud de partida de nacimiento', 25.00, STR_TO_DATE('03/10/2025', '%d/%m/%Y'), 2, 2);

-- Venta de ejemplo
INSERT INTO Ventas (idCliente, idEmpleado, fechaVenta, total)
VALUES (1, 1, STR_TO_DATE('04/10/2025', '%d/%m/%Y'), 0.00);

-- Detalle de venta
INSERT INTO DetalleVenta (idVenta, idProducto, cantidad, precioUnitario)
VALUES 
(1, 1, 2, 18.50),
(1, 2, 3, 2.50);

-- Actualizar total de la venta
UPDATE Ventas 
SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 1)
WHERE idVenta = 1;

-- Pago
INSERT INTO Pagos (idVenta, monto, metodoPago, fechaPago)
VALUES (1, 44.50, 'Efectivo', STR_TO_DATE('04/10/2025', '%d/%m/%Y'));

-- ============================================
-- MÁS DATOS PARA PROBAR
-- ============================================

-- Más Empleados
INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
VALUES
('Carlos Alberto', 'Herrera Méndez', 'Supervisor', '5555-1111', STR_TO_DATE('01/03/2023', '%d/%m/%Y'), 4500.00),
('Laura Beatriz', 'Torres García', 'Cajera', '5555-2222', STR_TO_DATE('15/06/2023', '%d/%m/%Y'), 3600.00),
('Fernando Antonio', 'Rivera Martínez', 'Encargado de Inventario', '5555-3333', STR_TO_DATE('10/09/2022', '%d/%m/%Y'), 3800.00),
('Patricia Elena', 'Santos Pérez', 'Coordinadora de Trámites', '5555-4444', STR_TO_DATE('20/11/2023', '%d/%m/%Y'), 4200.00),
('Miguel Ángel', 'Córdoba Sánchez', 'Gerente', '5555-5555', STR_TO_DATE('05/01/2022', '%d/%m/%Y'), 5500.00);

-- Más Clientes
INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
VALUES
('Julio César', 'Mendoza López', '5555-6666', 'juliocesarmendoza@gmail.com', 'Barrio Centro, Cobán'),
('María Isabel', 'Vega Díaz', '5555-7777', 'marisavegadiaz@hotmail.com', 'Zona 10'),
('Pedro Luis', 'Morales Sánchez', '5555-8888', 'pedroluismorales@gmail.com', 'Barrio San Francisco'),
('Carmen Rosa', 'Fuentes Gutiérrez', '5555-9999', 'carmenrosa@gmail.com', 'Colonia Santa Elena'),
('Manuel Alejandro', 'Barrios Morales', '5555-0000', 'manuelbarrios@gmail.com', 'Barrio El Calvario'),
('Julia Alejandra', 'Hernández Villatoro', '5555-1212', 'juliaalexandra@gmail.com', 'Zona 12');

-- Más Productos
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

-- Más Trámites (usando IDs correctos)
-- Empleados: 1=María, 2=José, 3=Carlos, 4=Laura, 5=Fernando, 6=Patricia, 7=Miguel
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
VALUES
('SAT', 'Declaración tributaria', 75.00, STR_TO_DATE('01/11/2025', '%d/%m/%Y'), 3, 6),
('RENAP', 'Solicitud de DPI', 30.00, STR_TO_DATE('02/11/2025', '%d/%m/%Y'), 4, 6),
('MINEDUC', 'Legalización de título', 20.00, STR_TO_DATE('03/11/2025', '%d/%m/%Y'), 5, 2),
('CGC', 'Expedición de certificado', 45.00, STR_TO_DATE('04/11/2025', '%d/%m/%Y'), 6, 6),
('SAT', 'Consulta tributaria', 50.00, STR_TO_DATE('05/11/2025', '%d/%m/%Y'), 7, 2),
('RENAP', 'Copia certificada de acta', 35.00, STR_TO_DATE('05/11/2025', '%d/%m/%Y'), 8, 6);

-- Más Ventas
INSERT INTO Ventas (idCliente, idEmpleado, fechaVenta, total)
VALUES
(3, 3, STR_TO_DATE('01/11/2025', '%d/%m/%Y'), 0.00),
(4, 3, STR_TO_DATE('02/11/2025', '%d/%m/%Y'), 0.00),
(5, 4, STR_TO_DATE('03/11/2025', '%d/%m/%Y'), 0.00),
(6, 3, STR_TO_DATE('04/11/2025', '%d/%m/%Y'), 0.00);

-- Detalles de Ventas
-- Productos: 5=Regla, 6=Marcador, 7=Libro Español, 8=Correcto, 9=Calculadora, 10=Carpeta, 11=Resaltador, 12=Clip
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

-- Actualizar totales de ventas
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 2) WHERE idVenta = 2;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 3) WHERE idVenta = 3;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 4) WHERE idVenta = 4;
UPDATE Ventas SET total = (SELECT SUM(subtotal) FROM DetalleVenta WHERE idVenta = 5) WHERE idVenta = 5;

-- Pagos de las ventas
INSERT INTO Pagos (idVenta, monto, metodoPago, fechaPago)
VALUES
(2, 34.50, 'Efectivo', STR_TO_DATE('01/11/2025', '%d/%m/%Y')),
(3, 95.50, 'Tarjeta', STR_TO_DATE('02/11/2025', '%d/%m/%Y')),
(4, 150.00, 'Transferencia', STR_TO_DATE('03/11/2025', '%d/%m/%Y')),
(5, 150.00, 'Efectivo', STR_TO_DATE('04/11/2025', '%d/%m/%Y'));