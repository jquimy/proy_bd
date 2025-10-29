import time
from groq import Groq
from config import GROQ_API_KEY
from database import obtener_estructura_tabla

client = Groq(api_key=GROQ_API_KEY)

def generar_consulta(pregunta, reintentos=3, espera=2):
    """
    Genera una consulta SQL usando Groq API.
    Maneja errores y saturación del modelo.
    """
    # Detectar operaciones y obtener estructura de tabla
    estructura_tabla = ""
    nombre_tabla = ""
    
    # Detectar operaciones que necesitan estructura de tabla
    operaciones = ['agregar', 'insertar', 'añadir', 'crear', 'nuevo', 'actualizar', 'modificar', 'cambiar', 'eliminar', 'borrar']
    if any(palabra in pregunta.lower() for palabra in operaciones):
        # Mapeo de palabras comunes a nombres de tablas reales
        mapeo_tablas = {
            'cliente': 'Clientes',
            'clientes': 'Clientes', 
            'empleado': 'Empleados',
            'empleados': 'Empleados',
            'producto': 'Productos',
            'productos': 'Productos',
            'tramite': 'Tramites',
            'tramites': 'Tramites',
            'venta': 'Ventas',
            'ventas': 'Ventas',
            'pago': 'Pagos',
            'pagos': 'Pagos'
        }
        
        # Intentar detectar el nombre de la tabla
        palabras = pregunta.lower().split()
        for i, palabra in enumerate(palabras):
            if palabra in ['tabla', 'en', 'del', 'de'] and i + 1 < len(palabras):
                nombre_tabla = palabras[i + 1]
                break
        
        # Si no se encontró con palabras clave, buscar patrones comunes
        if not nombre_tabla:
            for palabra_clave, tabla_real in mapeo_tablas.items():
                if palabra_clave in pregunta.lower():
                    nombre_tabla = tabla_real
                    break
        
        # Obtener estructura de la tabla
        if nombre_tabla:
            try:
                estructura = obtener_estructura_tabla(nombre_tabla)
                if isinstance(estructura, list):
                    estructura_tabla = f"\nEstructura de la tabla '{nombre_tabla}':\n"
                    for campo in estructura:
                        estructura_tabla += f"- {campo[0]} ({campo[1]}) - {'NULL' if campo[2] == 'YES' else 'NOT NULL'}\n"
            except:
                pass
    
    prompt = f"""
    Eres un asistente experto en SQL para MySQL especializado en el sistema de papelería/librería "bd_agentr".
    Genera SOLO la consulta SQL correcta según esta solicitud:
    "{pregunta}"
    {estructura_tabla}
    
    INFORMACIÓN ESPECÍFICA DE LA BASE DE DATOS:
    - Tablas disponibles: Empleados, Clientes, Productos, Tramites, Ventas, DetalleVenta, Pagos
    - Empleados: idEmpleado, nombre, apellido, puesto, telefono, fechaContratacion, salario
    - Clientes: idCliente, nombre, apellido, telefono, correo, direccion
    - Productos: idProducto, nombre, descripcion, precio, stock, categoria (ENUM: 'Papelería','Librería','Oficina','Otros')
    - Tramites: idTramite, tipo (ENUM: 'SAT','CGC','MINEDUC','RENAP'), descripcion, precio, fechaRegistro, idCliente, idEmpleado
    - Ventas: idVenta, idCliente, idEmpleado, fechaVenta, total
    - DetalleVenta: idDetalle, idVenta, idProducto, cantidad, precioUnitario, subtotal
    - Pagos: idPago, idVenta, monto, metodoPago (ENUM: 'Efectivo','Tarjeta','Transferencia'), fechaPago
    
    EJEMPLOS DE CONSULTAS CORRECTAS:
    
    INSERT completo:
    INSERT INTO Tramites (tipo, descripcion, precio, fechaRegistro, idCliente, idEmpleado) VALUES ('SAT', 'Declaración de impuestos', 150.00, '2024-01-15', 1, 1)
    
    SELECT con JOINs:
    SELECT Ventas.idVenta, Ventas.fechaVenta, Ventas.total, Clientes.nombre AS cliente_nombre, Clientes.apellido AS cliente_apellido, Empleados.nombre AS empleado_nombre, Empleados.apellido AS empleado_apellido FROM Ventas JOIN Clientes ON Ventas.idCliente = Clientes.idCliente JOIN Empleados ON Ventas.idEmpleado = Empleados.idEmpleado
    
    SELECT con GROUP BY:
    SELECT categoria, COUNT(idProducto) AS cantidad_productos FROM Productos GROUP BY categoria
    
    UPDATE de nombres (dos nombres y dos apellidos):
    -- Clientes
    UPDATE Clientes SET nombre='Lesther Isaac', apellido='Quim Yat' WHERE nombre='Lesther' AND apellido='Quim';
    -- Empleados
    UPDATE Empleados SET nombre='Luis Enrique', apellido='Cab Caal' WHERE nombre='Luis' AND apellido='Cab';
    
    Reglas importantes:
    - Para INSERT: SIEMPRE incluye la cláusula VALUES con todos los valores entre paréntesis
    - Para SELECT: usa SELECT columnas FROM tabla WHERE condiciones
    - Para UPDATE: usa UPDATE tabla SET columnas WHERE condiciones  
    - Para DELETE: usa DELETE FROM tabla WHERE condiciones
    - Usa comillas simples para strings: 'texto'
    - Nombres completos (aplica a cualquier tabla con columnas nombre y apellido, como Clientes y Empleados): cuando el texto incluya 3 o más palabras para una persona, divide en exactamente 2 nombres y 2 apellidos. Ejemplos:
      - "Luis Enrique Cab Caal" -> nombre='Luis Enrique', apellido='Cab Caal'
      - "Lesther Isaac Quim Yat" -> nombre='Lesther Isaac', apellido='Quim Yat'
      - Si hay solo 2 palabras: "David Bolañoz" -> nombre='David', apellido='Bolañoz'
    - Para UPDATE de nombres/apellidos en cualquier tabla (Clientes, Empleados): si el usuario dice "modifícame el nombre X por 'N1 N2' y apellidos 'A1 A2'", genera:
      UPDATE <Tabla> SET nombre='N1 N2', apellido='A1 A2' WHERE nombre='X';
      Si también da apellido original, úsalo en el WHERE: WHERE nombre='X' AND apellido='Y'.
    - Incluye TODOS los campos obligatorios (NOT NULL) de la tabla
    - La consulta INSERT debe ser COMPLETA: INSERT INTO tabla (col1, col2) VALUES ('valor1', 'valor2')
    - USA SOLO las columnas que existen en la estructura de la tabla mostrada arriba
    - Para fechas usa formato 'YYYY-MM-DD'
    - Para números decimales usa punto como separador: 5000.00
    - Para ENUMs usa exactamente los valores permitidos: 'Papelería', 'SAT', 'Efectivo', etc.
    - Si mencionas "fecha de contratación" usa fechaContratacion (sin guiones)
    - Si mencionas "puesto" o "cargo" usa puesto
    - Si mencionas "salario" o "sueldo" usa salario
    - Para trámites: necesitas idCliente e idEmpleado (usa números, no nombres)
    - Para consultas con nombres de personas, usa JOIN para obtener los IDs
    - IMPORTANTE: La consulta INSERT debe ser COMPLETA con todos los valores
    - Para consultas SELECT con múltiples tablas, usa JOIN explícito: SELECT t1.campo, t2.campo FROM tabla1 t1 JOIN tabla2 t2 ON t1.id = t2.id
    - No uses alias de una sola letra como 'V' para Ventas, usa nombres completos o alias descriptivos
    - No agregues explicaciones, comentarios ni texto adicional
    - Solo devuelve la consulta SQL pura y completa
    """

    for intento in range(reintentos):
        try:
            response = client.chat.completions.create(
                messages=[{"role": "user", "content": prompt}],
                model="llama-3.3-70b-versatile"  # o otro modelo disponible
            )
            sql_generado = response.choices[0].message.content.strip()
            
            # Limpiar el SQL generado (remover posibles explicaciones)
            lineas = sql_generado.split('\n')
            sql_limpio = ""
            for linea in lineas:
                linea = linea.strip()
                if linea.upper().startswith(("SELECT", "INSERT", "UPDATE", "DELETE", "CREATE", "ALTER", "DROP")):
                    sql_limpio = linea
                    break
            
            if not sql_limpio:
                sql_limpio = sql_generado
            
            # Validación: debe empezar con comandos SQL válidos
            if sql_limpio.upper().startswith(("SELECT", "INSERT", "UPDATE", "DELETE", "CREATE", "ALTER", "DROP")):
                # Validación adicional para INSERT
                if sql_limpio.upper().startswith("INSERT"):
                    if "VALUES" not in sql_limpio.upper():
                        # Intentar completar la consulta INSERT automáticamente
                        if "Tramites" in sql_limpio:
                            # Completar INSERT para Tramites
                            sql_limpio = sql_limpio + " VALUES ('SAT', 'Descripción del trámite', 100.00, '2024-01-01', 1, 1)"
                        elif "Clientes" in sql_limpio:
                            # Completar INSERT para Clientes
                            sql_limpio = sql_limpio + " VALUES ('Nombre', 'Apellido', '0000-0000', 'email@ejemplo.com', 'Dirección')"
                        elif "Empleados" in sql_limpio:
                            # Completar INSERT para Empleados
                            sql_limpio = sql_limpio + " VALUES ('Nombre', 'Apellido', 'Puesto', '0000-0000', '2024-01-01', 5000.00)"
                        elif "Productos" in sql_limpio:
                            # Completar INSERT para Productos
                            sql_limpio = sql_limpio + " VALUES ('Producto', 'Descripción', 10.00, 100, 'Papelería')"
                        else:
                            return f"-- Error: Consulta INSERT incompleta. Falta la cláusula VALUES. SQL generado: {sql_limpio}"
                    
                    if not sql_limpio.strip().endswith(")"):
                        return f"-- Error: Consulta INSERT incompleta. Falta cerrar paréntesis. SQL generado: {sql_limpio}"
                    # Verificar que tenga valores después de VALUES
                    if "VALUES" in sql_limpio.upper():
                        valores_part = sql_limpio.split("VALUES")[1].strip()
                        if not valores_part or valores_part == "":
                            return f"-- Error: Consulta INSERT incompleta. Falta valores después de VALUES. SQL generado: {sql_limpio}"
                        # Verificar que los valores estén entre paréntesis
                        if not valores_part.startswith("(") or not valores_part.endswith(")"):
                            return f"-- Error: Consulta INSERT incompleta. Los valores deben estar entre paréntesis. SQL generado: {sql_limpio}"
                
                # Validación adicional para SELECT
                if sql_limpio.upper().startswith("SELECT"):
                    if not sql_limpio.strip().endswith(";"):
                        # Completar consultas SELECT incompletas
                        if "ventas" in pregunta.lower() and "cliente" in pregunta.lower() and "empleado" in pregunta.lower():
                            # Completar SELECT para ventas con nombres
                            sql_limpio = "SELECT Ventas.idVenta, Ventas.fechaVenta, Ventas.total, Clientes.nombre AS cliente_nombre, Clientes.apellido AS cliente_apellido, Empleados.nombre AS empleado_nombre, Empleados.apellido AS empleado_apellido FROM Ventas JOIN Clientes ON Ventas.idCliente = Clientes.idCliente JOIN Empleados ON Ventas.idEmpleado = Empleados.idEmpleado"
                        elif "tramites" in pregunta.lower() and ("cliente" in pregunta.lower() or "empleado" in pregunta.lower()):
                            # Completar SELECT para trámites con nombres
                            sql_limpio = "SELECT Tramites.idTramite, Tramites.tipo, Tramites.descripcion, Tramites.precio, Tramites.fechaRegistro, Clientes.nombre AS cliente_nombre, Clientes.apellido AS cliente_apellido, Empleados.nombre AS empleado_nombre, Empleados.apellido AS empleado_apellido FROM Tramites JOIN Clientes ON Tramites.idCliente = Clientes.idCliente JOIN Empleados ON Tramites.idEmpleado = Empleados.idEmpleado"
                        elif "productos" in pregunta.lower() and "vendido" in pregunta.lower():
                            # Completar SELECT para productos vendidos
                            sql_limpio = "SELECT Productos.nombre, DetalleVenta.cantidad, DetalleVenta.precioUnitario FROM Productos JOIN DetalleVenta ON Productos.idProducto = DetalleVenta.idProducto"
                        elif "pagos" in pregunta.lower() and ("cliente" in pregunta.lower() or "empleado" in pregunta.lower()):
                            # Completar SELECT para pagos con nombres
                            sql_limpio = "SELECT Pagos.monto, Pagos.metodoPago, Pagos.fechaPago, Clientes.nombre AS cliente_nombre, Clientes.apellido AS cliente_apellido, Empleados.nombre AS empleado_nombre, Empleados.apellido AS empleado_apellido FROM Pagos JOIN Ventas ON Pagos.idVenta = Ventas.idVenta JOIN Clientes ON Ventas.idCliente = Clientes.idCliente JOIN Empleados ON Ventas.idEmpleado = Empleados.idEmpleado"
                        elif "categoria" in pregunta.lower() and "productos" in pregunta.lower():
                            # Completar SELECT para productos por categoría
                            sql_limpio = "SELECT categoria, COUNT(idProducto) AS cantidad_productos FROM Productos GROUP BY categoria"
                        elif not sql_limpio.strip().endswith("FROM"):
                            # Agregar FROM si falta
                            if "FROM" not in sql_limpio.upper():
                                sql_limpio = sql_limpio + " FROM Productos"
                
                return sql_limpio
            else:
                return f"-- SQL no generado correctamente. Respuesta del modelo: {sql_generado}"

        except Exception as e:
            if "503" in str(e) or "over capacity" in str(e):
                # espera exponencial antes de reintentar
                time.sleep(espera * (intento + 1))
            else:
                return f"-- Error generando SQL: {e}"

    return "-- No se pudo generar la consulta. Intenta más tarde."
