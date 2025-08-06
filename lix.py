# generar_informe_lib.py
import os

def generar_informe_lib(nombre_archivo_salida="analisis_completo_lib.txt"):
    """
    Analiza la carpeta 'lib' y guarda un informe completo en un archivo de texto.
    El informe incluye el árbol de directorios y el contenido de cada archivo.
    """
    # --- 1. Definir rutas ---
    directorio_script = os.path.dirname(os.path.abspath(__file__))
    ruta_lib = os.path.join(directorio_script, 'lib')
    ruta_salida = os.path.join(directorio_script, nombre_archivo_salida)

    # --- 2. Verificar si la carpeta 'lib' existe ---
    if not os.path.isdir(ruta_lib):
        mensaje_error = f"Error: No se encontró la carpeta 'lib' en la ruta '{directorio_script}'"
        print(mensaje_error)
        print("Asegúrate de que el script está en el mismo directorio que la carpeta 'lib'.")
        # Opcional: escribir el error en el archivo de salida
        with open(ruta_salida, 'w', encoding='utf-8') as f:
            f.write(mensaje_error + "\n")
        return

    # Usamos un bloque 'with' para abrir el archivo de salida.
    # Se cerrará automáticamente al finalizar.
    # El modo 'w' (write) crea el archivo si no existe o lo sobrescribe si ya existe.
    with open(ruta_salida, 'w', encoding='utf-8') as f_salida:
        print(f"Generando informe en '{nombre_archivo_salida}'...")

        # --- 3. Generar y escribir el árbol de directorios y archivos ---
        f_salida.write("=" * 80 + "\n")
        f_salida.write(f" ÁRBOL DE DIRECTORIOS Y ARCHIVOS DE LA CARPETA: '{os.path.basename(ruta_lib)}'\n")
        f_salida.write("=" * 80 + "\n\n")

        rutas_de_archivos = []

        for raiz, directorios, archivos in os.walk(ruta_lib):
            nivel = raiz.replace(ruta_lib, '').count(os.sep)
            indentacion = ' ' * 4 * nivel
            
            # Escribir el nombre del directorio actual en el archivo
            f_salida.write(f"{indentacion}{os.path.basename(raiz)}/\n")

            sub_indentacion = ' ' * 4 * (nivel + 1)
            for archivo in sorted(archivos): # Usamos sorted() para un orden consistente
                f_salida.write(f"{sub_indentacion}|-- {archivo}\n")
                rutas_de_archivos.append(os.path.join(raiz, archivo))

        # --- 4. Escribir el contenido de cada archivo ---
        f_salida.write("\n\n" + "=" * 80 + "\n")
        f_salida.write(" CONTENIDO DE LOS ARCHIVOS ENCONTRADOS\n")
        f_salida.write("=" * 80 + "\n")

        if not rutas_de_archivos:
            f_salida.write("\nNo se encontraron archivos dentro de la carpeta 'lib'.\n")
        else:
            for ruta_archivo in sorted(rutas_de_archivos): # Usamos sorted() aquí también
                # Escribir un separador y el nombre del archivo
                f_salida.write(f"\n\n--- INICIO DEL CONTENIDO DE: {ruta_archivo} ---\n\n")
                
                try:
                    # Abrir cada archivo para leer su contenido
                    with open(ruta_archivo, 'r', encoding='utf-8', errors='ignore') as f_contenido:
                        contenido = f_contenido.read()
                        if contenido:
                            f_salida.write(contenido)
                        else:
                            f_salida.write("[Este archivo está vacío]")
                except Exception as e:
                    f_salida.write(f"[ERROR] No se pudo leer el archivo. Motivo: {e}")
                
                # Escribir el final del bloque de contenido
                f_salida.write(f"\n\n--- FIN DEL CONTENIDO DE: {ruta_archivo} ---")

    print(f"\n¡Análisis completado! El informe ha sido guardado en '{nombre_archivo_salida}'.")


# --- Punto de entrada principal del script ---
if __name__ == "__main__":
    generar_informe_lib()