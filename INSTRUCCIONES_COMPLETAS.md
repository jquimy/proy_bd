# 🔧 INSTRUCCIONES PARA AGREGAR DATOS

## ❌ El Problema
Estás intentando insertar trámites con IDs de clientes y empleados que no existen en tu base de datos.

## ✅ La Solución

Tienes **3 opciones**:

---

## 🎯 OPCIÓN 1: Todo desde CERO (RECOMENDADO)

**Si quieres empezar limpio:**

1. Elimina toda la base de datos:
   ```sql
   DROP DATABASE IF EXISTS bd_agentr;
   ```

2. Crea de nuevo la base desde cero:
   - Abre `basededatos.sql`
   - Ejecuta TODO el archivo
   - Ya tendrás todos los datos correctamente

---

## 🎯 OPCIÓN 2: Verificar IDs Primero

**Si ya tienes datos en tu base:**

### Paso 1: Verifica qué IDs existen

Ejecuta esto en MySQL Workbench:

```sql
SELECT idCliente, nombre, apellido FROM Clientes ORDER BY idCliente;
SELECT idEmpleado, nombre, apellido FROM Empleados ORDER BY idEmpleado;
```

### Paso 2: Ejecuta `insertar_trámites.sql`

Este archivo usa las SUBCONSULTAS automáticamente:
- Abre `insertar_trámites.sql`
- Ejecuta TODO el archivo
- Funciona sin conocer los IDs exactos

---

## 🎯 OPCIÓN 3: Manual (Si prefieres control total)

### Paso 1: Insertar empleados
Abre `insertar_mas_datos.sql` y ejecuta SOLO las líneas 7-13

### Paso 2: Insertar clientes
Abre `insertar_mas_datos.sql` y ejecuta SOLO las líneas 16-23

### Paso 3: Verificar IDs
```sql
SELECT idCliente, nombre, apellido FROM Clientes WHERE nombre LIKE '%Julio%' OR nombre LIKE '%María Isabel%';
SELECT idEmpleado, nombre, apellido FROM Empleados WHERE nombre LIKE '%Patricia%' OR nombre LIKE '%José%';
```

### Paso 4: Ejecutar `insertar_trámites.sql`
Este archivo usará los IDs correctos automáticamente

---

## 📝 Scripts Disponibles

| Archivo | Descripción |
|---------|-------------|
| `basededatos.sql` | Base completa con estructura y datos iniciales |
| `insertar_mas_datos.sql` | Más datos (usa IDs fijos) |
| `insertar_trámites.sql` | **USAR ESTE** - Usa subconsultas para obtener IDs automáticamente |
| `verificar_ids.sql` | Consultas para ver IDs actuales |
| `consultas_completas_datos.txt` | 100 consultas para probar el agente |

---

## 🚀 RECOMENDACIÓN FINAL

**Usa esta secuencia:**

1. Abre MySQL Workbench
2. Abre `insertar_datos_smart.sql`
3. Ejecuta TODO el archivo (incluye seguridad para no duplicar)
4. Abre `insertar_trámites.sql`
5. Ejecuta TODO ese archivo
6. ¡Listo! Ya tienes todos los datos

---

## ❓ ¿Qué hago si sigue dando error?

**Ejecuta esto para ver qué hay en tu base:**

```sql
-- Ver clientes
SELECT * FROM Clientes;

-- Ver empleados
SELECT * FROM Empleados;

-- Ver trámites actuales
SELECT * FROM Tramites;
```

Envíame el resultado y te ayudo a identificar el problema.

---

## ✅ Verificación Final

Después de insertar todo, ejecuta:

```sql
SELECT 
    t.idTramite,
    t.tipo,
    c.nombre AS cliente,
    e.nombre AS empleado
FROM Tramites t
JOIN Clientes c ON t.idCliente = c.idCliente
JOIN Empleados e ON t.idEmpleado = e.idEmpleado;
```

Si ves 8 trámites listados (2 originales + 6 nuevos), ¡todo está correcto!

