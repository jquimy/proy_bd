-- ============================================
-- INSERTAR TRÁMITES (PASO A PASO)
-- Ejecuta esto DESPUÉS de haber insertado empleados y clientes
-- ============================================

-- PASO 1: Primero veamos los IDs que tenemos
SELECT '=== CLIENTES ===' AS info;
SELECT idCliente, nombre, apellido FROM Clientes ORDER BY idCliente;

SELECT '=== EMPLEADOS ===' AS info;
SELECT idEmpleado, nombre, apellido FROM Empleados ORDER BY idEmpleado;

-- PASO 2: Inserta los trámites usando las SUBCONSULTAS
-- Esto obtendrá los IDs automáticamente usando los nombres

-- Trámite 1: Julio César con Patricia Elena
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
SELECT 'SAT', 'Declaración tributaria', 75.00, '2025-11-01', 
       c.idCliente, e.idEmpleado
FROM Clientes c, Empleados e
WHERE c.nombre = 'Julio César' AND c.apellido = 'Mendoza López'
  AND e.nombre = 'Patricia Elena' AND e.apellido = 'Santos Pérez'
LIMIT 1;

-- Trámite 2: María Isabel con Patricia Elena
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
SELECT 'RENAP', 'Solicitud de DPI', 30.00, '2025-11-02', 
       c.idCliente, e.idEmpleado
FROM Clientes c, Empleados e
WHERE c.nombre = 'María Isabel' AND c.apellido = 'Vega Díaz'
  AND e.nombre = 'Patricia Elena' AND e.apellido = 'Santos Pérez'
LIMIT 1;

-- Trámite 3: Pedro Luis con José Ramírez
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
SELECT 'MINEDUC', 'Legalización de título', 20.00, '2025-11-03', 
       c.idCliente, e.idEmpleado
FROM Clientes c, Empleados e
WHERE c.nombre = 'Pedro Luis' AND c.apellido = 'Morales Sánchez'
  AND e.nombre = 'José' AND e.apellido = 'Ramírez'
LIMIT 1;

-- Trámite 4: Carmen Rosa con Patricia Elena
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
SELECT 'CGC', 'Expedición de certificado', 45.00, '2025-11-04', 
       c.idCliente, e.idEmpleado
FROM Clientes c, Empleados e
WHERE c.nombre = 'Carmen Rosa' AND c.apellido = 'Fuentes Gutiérrez'
  AND e.nombre = 'Patricia Elena' AND e.apellido = 'Santos Pérez'
LIMIT 1;

-- Trámite 5: Manuel Alejandro con José Ramírez
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
SELECT 'SAT', 'Consulta tributaria', 50.00, '2025-11-05', 
       c.idCliente, e.idEmpleado
FROM Clientes c, Empleados e
WHERE c.nombre = 'Manuel Alejandro' AND c.apellido = 'Barrios Morales'
  AND e.nombre = 'José' AND e.apellido = 'Ramírez'
LIMIT 1;

-- Trámite 6: Julia Alejandra con Patricia Elena
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
SELECT 'RENAP', 'Copia certificada de acta', 35.00, '2025-11-05', 
       c.idCliente, e.idEmpleado
FROM Clientes c, Empleados e
WHERE c.nombre = 'Julia Alejandra' AND c.apellido = 'Hernández Villatoro'
  AND e.nombre = 'Patricia Elena' AND e.apellido = 'Santos Pérez'
LIMIT 1;

-- PASO 3: Verifica que se insertaron
SELECT '=== TRÁMITES INSERTADOS ===' AS info;
SELECT t.idTramite, t.tipo, t.descripcion, c.nombre, c.apellido, e.nombre, e.apellido
FROM Tramites t
JOIN Clientes c ON t.idCliente = c.idCliente
JOIN Empleados e ON t.idEmpleado = e.idEmpleado
ORDER BY t.fechaRegistro;

