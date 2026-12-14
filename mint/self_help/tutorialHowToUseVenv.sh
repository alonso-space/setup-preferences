#!/bin/bash

# --- Configuración y Variables ---
PROJECT_NAME="mi_proyecto_ejemplo"
VENV_NAME="venv"
PACKAGE_NAME="arcade"
PYTHON_CMD="python3"

echo "=========================================================="
echo "        TUTORIAL INTERACTIVO: USO DE ENTORNOS VIRTUALES (VENV)"
echo "=========================================================="
echo "Este script SOLO imprime los comandos. Debe COPIAR y PEGAR cada comando."
echo "----------------------------------------------------------"

# 1. Preparación del Proyecto
echo "PASO 1: CREAR LA CARPETA RAÍZ DEL PROYECTO"
echo "  Comando para ejecutar:"
echo "    mkdir $PROJECT_NAME"
echo "    cd $PROJECT_NAME"
echo "  "

# 2. Creación del Entorno Virtual (Con mención de la convención)
echo "PASO 2: CREAR EL ENTORNOS VIRTUAL"
echo "  La convención de la comunidad de Python es siempre nombrar la carpeta"
echo "  del entorno virtual como '$VENV_NAME', independientemente del nombre del proyecto."
echo "  Comando para ejecutar (se crea la carpeta '$VENV_NAME' en la raíz):"
echo "    $PYTHON_CMD -m venv $VENV_NAME"
echo "  "

# 3. Activación del Entorno
echo "PASO 3: ACTIVAR EL ENTORNOS VIRTUAL (ENTRAR EN EL AISLAMIENTO)"
echo "  Al ejecutar esto, el prefijo '($VENV_NAME)' aparecerá en su terminal."
echo "  Comando para ejecutar:"
echo "    source $VENV_NAME/bin/activate"
echo "  "

# 4. Instalación de un Paquete
echo "PASO 4: INSTALAR UN PAQUETE (Ej. $PACKAGE_NAME)"
echo "  El paquete se instala DENTRO del entorno '$VENV_NAME' y no toca el sistema global."
echo "  Comando para ejecutar:"
echo "    pip install $PACKAGE_NAME"
echo "  "

# 5. Desactivación del Entorno
echo "PASO 5: DESACTIVAR EL ENTORNOS VIRTUAL (SALIR DEL AISLAMIENTO)"
echo "  El prefijo '($VENV_NAME)' desaparecerá."
echo "  Comando para ejecutar:"
echo "    deactivate"
echo "  "

echo "=========================================================="
echo "            FIN DEL TUTORIAL - Ejecución manual"
echo "=========================================================="