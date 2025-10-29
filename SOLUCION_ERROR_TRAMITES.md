# Solución al Error de Trámites

## ❌ El Error

```
Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails
```

Esto pasa porque los ID de clientes y empleados no existen en las tablas.

## ✅ Solución

Hay **3 opciones**:

### Opción 1: Ejecutar todo el archivo `basededatos.sql` de nuevo

1. Ve a MySQL Workbench
2. Ejecuta todo el archivo `basededatos.sql` desde el inicio
3. Esto creará la base de datos con todos los datos correctamente
4. Ya no tendrás el error

### Opción 2: Ejecutar el archivo nuevo `insertar_mas_datos.sql`

Este archivo tiene el orden correcto:

1. Abre `insertar_mas_datos.sql` en MySQL Workbench
2. Ejecuta todo el archivo
3. Los datos se insertarán en el orden correcto

### Opción 3: Ejecutar en partes (manual)

Si ya tienes la base de datos creada, ejecuta en este orden:

**PASO 1:** Empleados nuevos (generan IDs 3-7)
```sql
INSERT INTO Empleados (nombre, apellido, puesto, telefono, fechaContratacion, salario)
VALUES
('Carlos Alberto', 'Herrera Méndez', 'Supervisor', '5555-1111', '2023-03-01', 4500.00),
('Laura Beatriz', 'Torres García', 'Cajera', '5555-2222', '2023-06-15', 3600.00),
('Fernando Antonio', 'Rivera Martínez', 'Encargado de Inventario', '5555-3333', '2022-09-10', 3800.00),
('Patricia Elena', 'Santos Pérez', 'Coordinadora de Trámites', '5555-4444', '2023-11-20', 4200.00),
('Miguel Ángel', 'Córdoba Sánchez', 'Gerente', '5555-5555', '2022-01-05', 5500.00);
```

**PASO 2:** Clientes nuevos (generan IDs 3-8)
```sql
INSERT INTO Clientes (nombre, apellido, telefono, correo, direccion)
VALUES
('Julio César', 'Mendoza López', '5555-6666', 'juliocesarmendoza@gmail.com', 'Barrio Centro, Cobán'),
('María Isabel', 'Vega Díaz', '5555-7777', 'marisavegadiaz@hotmail.com', 'Zona 10'),
('Pedro Luis', 'Morales Sánchez', '5555-8888', 'pedroluismorales@gmail.com', 'Barrio San Francisco'),
('Carmen Rosa', 'Fuentes Gutiérrez', '5555-9999', 'carmenrosa@gmail.com', 'Colonia Santa Elena'),
('Manuel Alejandro', 'Barrios Morales', '5555-0000', 'manuelbarrios@gmail.com', 'Barrio El Calvario'),
('Julia Alejandra', 'Hernández Villatoro', '5555-1212', 'juliaalexandra@gmail.com', 'Zona 12');
```

**PASO 3:** Ahora SÍ insertar trámites
```sql
INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado)
VALUES
('SAT', 'Declaración tributaria', 75.00, '2025-11-01', 3, 6),
('RENAP', 'Solicitud de DPI', 30.00, '2025-11-02', 4, 6),
('MINEDUC', 'Legalización de título', 20.00, '2025-11-03', 5, 2),
('CGC', 'Expedición de certificado', 45.00, '2025-11-04', 6, 6),
('SAT', 'Consulta tributaria', 50.00, '2025-11-05', 7, 2),
('RENAP', 'Copia certificada de acta', 35.00, '2025-11-05', 8, 6);
```

## 📋 Mapeo de IDs

### Empleados:
- ID 1: María López
- ID 2: José Ramírez
- ID 3: Carlos Alberto Herrera Méndez
- ID 4: Laura Beatriz Torres García
- ID 5: Fernando Antonio Rivera Martínez
- ID 6: Patricia Elena Santos Pérez
- ID 7: Miguel Ángel Córdoba Sánchez

### Clientes:
- ID 1: Ana González
- ID 2: Carlos Méndez
- ID 3: Julio César Mendoza López
- ID 4: María Isabel Vega Díaz
- ID 5: Pedro Luis Morales Sánchez
- ID 6: Carmen Rosa Fuentes Gutiérrez
- ID 7: Manuel Alejandro Barrios Morales
- ID 8: Julia Alejandra Hernández Villatoro

## 🎯 Recomendación

**La opción más fácil es la Opción 2**: usar el archivo `insertar_mas_datos.sql`

Simplemente:
1. Abre `insertar_mas_datos.sql` en MySQL Workbench
2. Selecciona "bases dedatos" como base activa
3. Ejecuta todo el archivo (CTRL+ENTER)

¡Listo! Ya tienes todos los datos insertados correctamente.

