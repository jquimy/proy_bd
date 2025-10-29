-- ============================================
-- SCRIPT INTELIGENTE: Usa los IDs correctos automáticamente
-- ============================================

-- PASO 1: Insertar empleados (MySQL asignará IDs automáticamente)
INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
SELECT 'Carlos Alberto', 'Herrera Méndez', 'Supervisor', '5555-1111', '2023-03-01', 4500.00
WHERE NOT EXISTS (SELECT 1 FROM Empleados WHERE nombre = 'Carlos Alberto' AND apellido = 'Herrera Méndez');

INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
SELECT 'Laura Beatriz', 'Torres García', 'Cajera', '5555-2222', '2023-06-15', 3600.00
WHERE NOT EXISTS (SELECT 1 FROM Empleados WHERE nombre = 'Laura Beatriz' AND apellido = 'Torres García');

INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
SELECT 'Fernando Antonio', 'Rivera Martínez', 'Encargado de Inventario', '5555-3333', '2022-09-10', 3800.00
WHERE NOT EXISTS (SELECT 1 FROM Empleados WHERE nombre = 'Fernando Antonio' AND apellido = 'Rivera Martínez');

INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
SELECT 'Patricia Elena', 'Santos Pérez', 'Coordinadora de Trámites', '5555-4444', '2023-11-20', 4200.00
WHERE NOT EXISTS (SELECT 1 FROM Empleados WHERE nombre = 'Patricia Elena' AND apellido = 'Santos Pérez');

INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
SELECT 'Miguel Ángel', 'Córdoba Sánchez', 'Gerente', '5555-5555', '2022-01-05', 5500.00
WHERE NOT EXISTS (SELECT 1 FROM Empleados WHERE nombre = 'Miguel Ángel' AND apellido = 'Córdoba Sánchez');

-- PASO 2: Insertar clientes
INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
SELECT 'Julio César', 'Mendoza López', '5555-6666', 'juliocesarmendoza@gmail.com', 'Barrio Centro, Cobán'
WHERE NOT EXISTS (SELECT 1 FROM Clientes WHERE nombre = 'Julio César' AND apellido = 'Mendoza López');

INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
SELECT 'María Isabel', 'Vega Díaz', '5555-7777', 'marisavegadiaz@hotmail.com', 'Zona 10'
WHERE NOT EXISTS (SELECT 1 FROM Clientes WHERE nombre = 'María Isabel' AND apellido = 'Vega Díaz');

INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
SELECT 'Pedro Luis', 'Morales Sánchez', '5555-8888', 'pedroluismorales@gmail.com', 'Barrio San Francisco'
WHERE NOT EXISTS (SELECT 1 FROM Clientes WHERE nombre = 'Pedro Luis' AND apellido = 'Morales Sánchez');

INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
SELECT 'Carmen Rosa', 'Fuentes Gutiérrez', '5555-9999', 'carmenrosa@gmail.com', 'Colonia Santa Elena'
WHERE NOT EXISTS (SELECT 1 FROM Clientes WHERE nombre = 'Carmen Rosa' AND apellido = 'Fuentes Gutiérrez');

INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
SELECT 'Manuel Alejandro', 'Barrios Morales', '5555-0000', 'manuelbarrios@gmail.com', 'Barrio El Calvario'
WHERE NOT EXISTS (SELECT 1 FROM Clientes WHERE nombre = 'Manuel Alejandro' AND apellido = 'Barrios Morales');

INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
SELECT 'Julia Alejandra', 'Hernández Villatoro', '5555-1212', 'juliaalexandra@gmail.com', 'Zona 12'
WHERE NOT EXISTS (SELECT 1 FROM Clientes WHERE nombre = 'Julia Alejandra' AND apellido = 'Hernández Villatoro');

-- PASO 3: Insertar productos
INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Regla de 30 cm', 'Transparente con marcas en centímetros y pulgadas', 5.50, 80, 'Papelería'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Regla de 30 cm');

INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Marcador permanente azul', 'Punta fina indeleble azul', 9.00, 60, 'Papelería'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Marcador permanente azul');

INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Libro de Español', 'Nivel intermedio, gramática y lectura', 58.00, 10, 'Librería'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Libro de Español');

INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Correcto líquido', 'Líquido corrector blanco', 15.00, 40, 'Papelería'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Correcto líquido');

INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Calculadora científica', 'Funciones avanzadas con pantalla LCD', 120.00, 12, 'Oficina'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Calculadora científica');

INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Carpeta de 3 anillos', 'Azul tamaño carta', 25.00, 35, 'Oficina'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Carpeta de 3 anillos');

INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Resaltador amarillo', 'Marcador fluorescente punta gruesa', 7.50, 90, 'Papelería'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Resaltador amarillo');

INSERT INTO Productos (nombre, descripcion, precio, stock, categoria)
SELECT 'Clip metálico', 'Pinzas de metal tamaño mediano 100 unidades', 12.00, 150, 'Oficina'
WHERE NOT EXISTS (SELECT 1 FROM Productos WHERE nombre = 'Clip metálico');

-- PASO 4: Obtener IDs y insertar trámites
-- Nota: Ejecuta estas consultas MANUALMENTE obteniendo los IDs primero

-- PRIMERO ejecuta esto para ver los IDs:
-- SELECT idCliente, nombre, apellido FROM Clientes WHERE nombre = 'Julio César';
-- SELECT idCliente, nombre, apellido FROM Clientes WHERE nombre = 'María Isabel';
-- SELECT idEmpleado, nombre, apellido FROM Empleados WHERE nombre = 'Patricia Elena';
-- SELECT idEmpleado, nombre, apellido FROM Empleados WHERE nombre = 'José';

-- Luego usa esos IDs aquí (ajusta los números después de idCliente= e idEmpleado=):
/*
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
SELECT 'SAT', 'Declaración tributaria', 75.00, '2025-11-01', 
       (SELECT idCliente FROM Clientes WHERE nombre = 'Julio César' LIMIT 1),
       (SELECT idEmpleado FROM Empleados WHERE nombre = 'Patricia Elena' LIMIT 1)
WHERE NOT EXISTS (
    SELECT 1 FROM Tramites 
    WHERE tipo = 'SAT' AND descripcion = 'Declaración tributaria' 
    AND precio = 75.00 AND fechaRegistro = '2025-11-01'
);
*/

-- Script manual más simple (ejecuta en el orden que aparece):
SELECT 'Ahora ejecuta el archivo insertar_trámites.sql' AS mensaje;

