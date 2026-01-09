#!/bin/bash

echo "--- INICIANDO PROTOCOLO DEVOPS ---"

# 1. Crear una carpeta segura para logs
echo "[1] Creando carpeta de seguridad..."
mkdir -p reportes_sistema

# 2. Guardar la fecha y uso de RAM en un archivo
echo "[2] Guardando métricas de memoria..."
date > reportes_sistema/estado.txt
free -h >> reportes_sistema/estado.txt

# 3. Buscar si hay procesos 'python' corriendo (simulacro)
echo "[3] Buscando procesos sospechosos..."
ps aux | grep "python" > reportes_sistema/procesos_python.log

# 4. Confirmación final
echo "--- ¡MISIÓN CUMPLIDA, MIKE! ---"
echo "Tus reportes están listos en la carpeta 'reportes_sistema'."
