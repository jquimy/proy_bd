import mysql.connector
from config import DB_CONFIG

def ejecutar_query(query):
    """
    Ejecuta la query en la base de datos y devuelve los resultados con información de columnas.
    """
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    try:
        cursor.execute(query)
        
        # Verificar si es una consulta que modifica datos (INSERT, UPDATE, DELETE)
        query_upper = query.upper().strip()
        if query_upper.startswith(('INSERT', 'UPDATE', 'DELETE')):
            # Confirmar la transacción para operaciones que modifican datos
            conn.commit()
            
            # Obtener información sobre las filas afectadas
            filas_afectadas = cursor.rowcount
            
            return {
                'columnas': [],
                'datos': [],
                'total_registros': 0,
                'filas_afectadas': filas_afectadas,
                'operacion': query_upper.split()[0]
            }
        else:
            # Para consultas SELECT, obtener resultados
            resultados = cursor.fetchall()
            
            # Obtener información de las columnas
            columnas = [desc[0] for desc in cursor.description] if cursor.description else []
            
            # Si hay resultados, devolver con información de columnas
            if resultados and columnas:
                return {
                    'columnas': columnas,
                    'datos': resultados,
                    'total_registros': len(resultados)
                }
            else:
                return {
                    'columnas': columnas,
                    'datos': resultados,
                    'total_registros': 0
                }
            
    except Exception as e:
        # En caso de error, hacer rollback
        conn.rollback()
        return {
            'error': f"Error en la consulta: {e}",
            'columnas': [],
            'datos': [],
            'total_registros': 0
        }
    finally:
        cursor.close()
        conn.close()

def obtener_estructura_tabla(nombre_tabla):
    """
    Obtiene la estructura de una tabla específica.
    """
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    try:
        cursor.execute(f"DESCRIBE {nombre_tabla}")
        estructura = cursor.fetchall()
        return estructura
    except Exception as e:
        return f"Error obteniendo estructura de tabla: {e}"
    finally:
        cursor.close()
        conn.close()

def listar_tablas():
    """
    Lista todas las tablas disponibles en la base de datos.
    """
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    try:
        cursor.execute("SHOW TABLES")
        tablas = cursor.fetchall()
        return [tabla[0] for tabla in tablas]
    except Exception as e:
        return f"Error listando tablas: {e}"
    finally:
        cursor.close()
        conn.close()

