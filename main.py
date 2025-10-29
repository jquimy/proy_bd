import flet as ft
from groq_cliente import generar_consulta
from database import ejecutar_query

def main(page: ft.Page):
    page.title = "Agente IA Base de Datos - Groq"
    page.padding = 20

    # Componentes de la interfaz
    input_pregunta = ft.TextField(
        label="Pregunta en lenguaje natural", 
        expand=True,
        multiline=True,
        min_lines=2,
        hint_text="Ejemplo: ¿Cuántos usuarios hay registrados?"
    )
    
    btn_consultar = ft.ElevatedButton("Consultar")
    
    # Área de resultados
    sql_display = ft.Container(
        content=ft.Text("", selectable=True),
        padding=10,
        visible=False
    )
    
    resultados_container = ft.Container(
        content=ft.Column(
            scroll=ft.ScrollMode.AUTO,
            expand=True
        ),
        padding=10,
        expand=True
    )
    
    loading_indicator = ft.ProgressRing(visible=False)
    status_text = ft.Text("")

    def consultar_click(e):
        pregunta = input_pregunta.value.strip()
        if not pregunta:
            status_text.value = "Por favor, ingresa una pregunta"
            page.update()
            return

        # Limpiar resultados anteriores
        resultados_container.content.controls.clear()
        sql_display.visible = False
        loading_indicator.visible = True
        btn_consultar.disabled = True
        status_text.value = "Generando consulta SQL..."
        page.update()

        try:
            # Generar query SQL con Groq
            sql_query = generar_consulta(pregunta)
            
            # Mostrar la consulta SQL generada
            sql_display.content.value = f"Consulta SQL generada:\n{sql_query}"
            sql_display.visible = True
            status_text.value = "Ejecutando consulta en la base de datos..."
            page.update()

            # Ejecutar query en DB
            resultado_query = ejecutar_query(sql_query)

            # Mostrar resultados
            if 'error' in resultado_query:
                status_text.value = "Error en la consulta"
                error_msg = resultado_query['error']
                
                # Verificar si es un error de columna inexistente
                if "Unknown column" in error_msg or "doesn't exist" in error_msg or "Unknown table" in error_msg:
                    resultados_container.content.controls.append(
                        ft.Text("Error: Columna o tabla no encontrada")
                    )
                    resultados_container.content.controls.append(
                        ft.Text("Sugerencia: Verifica que el nombre de la columna sea correcto")
                    )
                    
                    # Sugerencias específicas para la base de datos
                    sugerencias = ft.Text("Sugerencias comunes:\n" +
                                        "- Para empleados: fechaContratacion (no fecha_contratacion)\n" +
                                        "- Para productos: categoria debe ser 'Papelería', 'Librería', 'Oficina' o 'Otros'\n" +
                                        "- Para trámites: tipo debe ser 'SAT', 'CGC', 'MINEDUC' o 'RENAP'\n" +
                                        "- Para pagos: metodoPago debe ser 'Efectivo', 'Tarjeta' o 'Transferencia'\n" +
                                        "- Para consultas con nombres: usa JOIN con las tablas relacionadas\n" +
                                        "- Para trámites: necesitas los IDs de cliente y empleado")
                    resultados_container.content.controls.append(sugerencias)
                    
                    # Intentar mostrar la estructura de la tabla para ayudar
                    try:
                        # Extraer nombre de tabla del error o de la consulta
                        tabla_nombre = "tabla"
                        if "FROM" in sql_query.upper():
                            tabla_nombre = sql_query.split("FROM")[1].split()[0].strip()
                        elif "INTO" in sql_query.upper():
                            tabla_nombre = sql_query.split("INTO")[1].split()[0].strip()
                        elif "UPDATE" in sql_query.upper():
                            tabla_nombre = sql_query.split("UPDATE")[1].split()[0].strip()
                        
                        # Mostrar estructura de la tabla
                        from database import obtener_estructura_tabla
                        estructura = obtener_estructura_tabla(tabla_nombre)
                        if isinstance(estructura, list):
                            resultados_container.content.controls.append(
                                ft.Text(f"Columnas disponibles en la tabla '{tabla_nombre}':", size=14)
                            )
                            columnas_texto = ", ".join([campo[0] for campo in estructura])
                            resultados_container.content.controls.append(
                                ft.Text(columnas_texto)
                            )
                    except:
                        pass
                else:
                    resultados_container.content.controls.append(
                        ft.Text(error_msg)
                    )
            elif 'filas_afectadas' in resultado_query:
                # Es una operación que modifica datos (INSERT, UPDATE, DELETE)
                operacion = resultado_query['operacion']
                filas_afectadas = resultado_query['filas_afectadas']
                
                if operacion == 'INSERT':
                    status_text.value = f"Registro insertado exitosamente ({filas_afectadas} fila afectada)"
                elif operacion == 'UPDATE':
                    status_text.value = f"Registro actualizado exitosamente ({filas_afectadas} filas afectadas)"
                elif operacion == 'DELETE':
                    status_text.value = f"Registro eliminado exitosamente ({filas_afectadas} filas afectadas)"
                
                # Mostrar confirmación
                resultados_container.content.controls.append(
                    ft.Text(f"La operación {operacion} se ejecutó correctamente en la base de datos.")
                )
                
                # Si es INSERT o UPDATE, mostrar los datos y la tabla actualizada
                if operacion == 'INSERT':
                    # Mostrar los datos que se insertaron
                    resultados_container.content.controls.append(
                        ft.Text("Datos insertados:", size=16)
                    )
                    
                    # Extraer los valores del INSERT para mostrarlos
                    try:
                        # Buscar la parte VALUES en la consulta
                        if 'VALUES' in sql_query.upper():
                            valores_part = sql_query.split('VALUES')[1].strip()
                            valores_part = valores_part.strip('()')
                            valores = [v.strip().strip("'\"") for v in valores_part.split(',')]
                            
                            # Crear una tabla simple para mostrar los datos insertados
                            tabla_insert = ft.DataTable(
                                columns=[
                                    ft.DataColumn(label=ft.Text("Campo")),
                                    ft.DataColumn(label=ft.Text("Valor"))
                                ],
                                rows=[]
                            )
                            
                            # Obtener nombres de columnas del INSERT
                            columnas_part = sql_query.split('(')[1].split(')')[0]
                            columnas = [c.strip() for c in columnas_part.split(',')]
                            
                            # Crear filas con campo y valor
                            for i, columna in enumerate(columnas):
                                valor = valores[i] if i < len(valores) else "N/A"
                                tabla_insert.rows.append(
                                    ft.DataRow(cells=[
                                        ft.DataCell(ft.Text(columna)),
                                        ft.DataCell(ft.Text(valor))
                                    ])
                                )
                            
                            # Envolver la tabla en un contenedor con scroll
                            tabla_insert_container = ft.Container(
                                content=ft.Row(
                                    [tabla_insert],
                                    scroll=ft.ScrollMode.AUTO
                                ),
                                padding=5
                            )
                            resultados_container.content.controls.append(tabla_insert_container)
                            
                            # Obtener el nombre de la tabla del INSERT
                            tabla_nombre = sql_query.split('INTO')[1].split('(')[0].strip()
                            
                            # Mostrar la tabla actualizada
                            resultados_container.content.controls.append(
                                ft.Text(f"Tabla '{tabla_nombre}' actualizada:", size=16)
                            )
                            
                            # Ejecutar SELECT para mostrar la tabla actualizada
                            consulta_select = f"SELECT * FROM {tabla_nombre}"
                            resultado_actualizado = ejecutar_query(consulta_select)
                            
                            if 'error' not in resultado_actualizado and resultado_actualizado['total_registros'] > 0:
                                # Crear tabla con todos los registros
                                tabla_completa = ft.DataTable(
                                    columns=[],
                                    rows=[]
                                )
                                
                                # Crear columnas
                                for columna in resultado_actualizado['columnas']:
                                    tabla_completa.columns.append(
                                        ft.DataColumn(label=ft.Text(columna))
                                    )
                                
                                # Agregar filas
                                for fila in resultado_actualizado['datos']:
                                    celdas = []
                                    for valor in fila:
                                        valor_formateado = "NULL" if valor is None else str(valor)
                                        celdas.append(ft.DataCell(ft.Text(valor_formateado)))
                                    tabla_completa.rows.append(ft.DataRow(cells=celdas))
                                
                                # Envolver la tabla completa en un contenedor con scroll
                                tabla_completa_container = ft.Container(
                                    content=ft.Row(
                                        [tabla_completa],
                                        scroll=ft.ScrollMode.AUTO
                                    ),
                                    padding=5
                                )
                                resultados_container.content.controls.append(tabla_completa_container)
                                
                                # Información adicional
                                info_actualizada = ft.Container(
                                    content=ft.Row([
                                        ft.Text(f"Total de registros en la tabla: {resultado_actualizado['total_registros']}"),
                                        ft.Text(f"Columnas: {len(resultado_actualizado['columnas'])}")
                                    ], spacing=20),
                                    padding=10
                                )
                                resultados_container.content.controls.append(info_actualizada)
                            else:
                                resultados_container.content.controls.append(
                                    ft.Text("No se pudo mostrar la tabla actualizada.")
                                )
                                
                    except Exception as e:
                        resultados_container.content.controls.append(
                            ft.Text(f"No se pudieron mostrar los detalles del registro insertado. Error: {str(e)}")
                        )
                
                elif operacion == 'UPDATE':
                    # Para UPDATE, mostrar la tabla actualizada
                    try:
                        # Intentar extraer el nombre de la tabla del UPDATE
                        if 'UPDATE' in sql_query.upper():
                            tabla_nombre = sql_query.split('UPDATE')[1].split('SET')[0].strip()
                            
                            # Mostrar la tabla actualizada
                            resultados_container.content.controls.append(
                                ft.Text(f"Tabla '{tabla_nombre}' actualizada:", size=16)
                            )
                            
                            # Ejecutar SELECT para mostrar la tabla actualizada
                            consulta_select = f"SELECT * FROM {tabla_nombre}"
                            resultado_actualizado = ejecutar_query(consulta_select)
                            
                            if 'error' not in resultado_actualizado and resultado_actualizado['total_registros'] > 0:
                                # Crear tabla con todos los registros
                                tabla_completa = ft.DataTable(
                                    columns=[],
                                    rows=[]
                                )
                                
                                # Crear columnas
                                for columna in resultado_actualizado['columnas']:
                                    tabla_completa.columns.append(
                                        ft.DataColumn(label=ft.Text(columna))
                                    )
                                
                                # Agregar filas
                                for fila in resultado_actualizado['datos']:
                                    celdas = []
                                    for valor in fila:
                                        valor_formateado = "NULL" if valor is None else str(valor)
                                        celdas.append(ft.DataCell(ft.Text(valor_formateado)))
                                    tabla_completa.rows.append(ft.DataRow(cells=celdas))
                                
                                # Envolver la tabla completa en un contenedor con scroll
                                tabla_completa_container = ft.Container(
                                    content=ft.Row(
                                        [tabla_completa],
                                        scroll=ft.ScrollMode.AUTO
                                    ),
                                    padding=5
                                )
                                resultados_container.content.controls.append(tabla_completa_container)
                                
                                # Información adicional
                                info_actualizada = ft.Container(
                                    content=ft.Row([
                                        ft.Text(f"Total de registros en la tabla: {resultado_actualizado['total_registros']}"),
                                        ft.Text(f"Columnas: {len(resultado_actualizado['columnas'])}")
                                    ], spacing=20),
                                    padding=10
                                )
                                resultados_container.content.controls.append(info_actualizada)
                            else:
                                resultados_container.content.controls.append(
                                    ft.Text("No se pudo mostrar la tabla actualizada.")
                                )
                    except Exception as e:
                        resultados_container.content.controls.append(
                            ft.Text(f"No se pudo mostrar la tabla actualizada. Error: {str(e)}")
                        )
                        
            elif resultado_query['total_registros'] > 0:
                status_text.value = f"Consulta ejecutada exitosamente - {resultado_query['total_registros']} registros encontrados"
                
                # Crear tabla de resultados con nombres de columnas reales
                tabla = ft.DataTable(
                    columns=[],
                    rows=[]
                )
                
                # Crear columnas con nombres reales
                for columna in resultado_query['columnas']:
                    tabla.columns.append(
                        ft.DataColumn(
                            label=ft.Text(columna)
                        )
                    )
                
                # Agregar filas de datos
                for fila in resultado_query['datos']:
                    celdas = []
                    for valor in fila:
                        # Formatear valores None como "NULL"
                        valor_formateado = "NULL" if valor is None else str(valor)
                        celdas.append(ft.DataCell(ft.Text(valor_formateado)))
                    tabla.rows.append(ft.DataRow(cells=celdas))
                
                # Envolver la tabla en un contenedor con scroll
                tabla_container = ft.Container(
                    content=ft.Row(
                        [tabla],
                        scroll=ft.ScrollMode.AUTO
                    ),
                    padding=5
                )
                resultados_container.content.controls.append(tabla_container)
                
                # Agregar información adicional
                info_adicional = ft.Container(
                    content=ft.Row([
                        ft.Text(f"Total de registros: {resultado_query['total_registros']}"),
                        ft.Text(f"Columnas: {len(resultado_query['columnas'])}")
                    ], spacing=20),
                    padding=10
                )
                resultados_container.content.controls.append(info_adicional)
                
            else:
                status_text.value = "No se encontraron resultados"
                resultados_container.content.controls.append(
                    ft.Text("No se encontraron registros que coincidan con la consulta.")
                )

        except Exception as e:
            status_text.value = "Error inesperado"
            resultados_container.content.controls.append(
                ft.Text(f"Error: {str(e)}")
            )
        
        finally:
            loading_indicator.visible = False
            btn_consultar.disabled = False
            page.update()

    btn_consultar.on_click = consultar_click

    # Layout principal
    page.add(
        ft.Container(
            content=ft.Column([
                ft.Text("Agente IA para Base de Datos", size=24),
                ft.Divider(),
                input_pregunta,
                ft.Row([
                    btn_consultar,
                    loading_indicator,
                    status_text
                ]),
                ft.Divider(),
                sql_display,
                ft.Text("Resultados:", size=16),
                ft.Container(
                    content=resultados_container,
                    expand=True
                )
            ], spacing=10),
            expand=True
        )
    )

ft.app(target=main)
