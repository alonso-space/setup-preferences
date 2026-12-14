#!/bin/bash

# Mostrar mensaje de bienvenida
echo "¡Bienvenido al tutorial de Git!"
echo "Este script te guiará paso a paso en el proceso de clonar un repositorio, trabajar en él y subir tus cambios a GitHub."
echo

# Clonar el repositorio
echo "Paso 1: Clonar el repositorio"
echo "Para clonar un repositorio, utiliza el siguiente comando:"
echo "git clone https://github.com/usuario/nombre-del-repo.git"
echo "Este comando crea una copia local del repositorio en tu máquina."
echo

# Acceder al directorio del repositorio
echo "Paso 2: Acceder al directorio del repositorio"
echo "Una vez clonado el repositorio, navega al directorio del proyecto con:"
echo "cd nombre-del-repo"
echo "Ahora estás listo para trabajar en el proyecto."
echo

# Verificar el estado del repositorio
echo "Paso 3: Verificar el estado del repositorio"
echo "Para ver los archivos modificados o nuevos, utiliza:"
echo "git status"
echo "Este comando muestra los cambios que no han sido confirmados."
echo

# Agregar cambios al área de preparación
echo "Paso 4: Agregar cambios al área de preparación"
echo "Para agregar todos los cambios al área de preparación, utiliza:"
echo "git add -A"
echo "Este comando agrega todos los archivos modificados y nuevos al área de preparación (También confirma las eliminaciones)."
echo

# Confirmar los cambios
echo "Paso 5: Confirmar los cambios"
echo "Una vez que los cambios estén en el área de preparación, confírmalos con:"
echo "git commit -m 'Descripción de los cambios'"
echo "Este comando guarda los cambios en el historial del repositorio con un mensaje descriptivo."
echo

# Subir los cambios al repositorio remoto
echo "Paso 6: Subir los cambios al repositorio remoto"
echo "Para subir tus cambios al repositorio remoto en GitHub, utiliza:"
echo "git push origin main"
echo "Este comando envía tus commits a la rama principal del repositorio remoto."
echo

# Sincronizar con el repositorio remoto
echo "Paso 7: Sincronizar con el repositorio remoto"
echo "Si otros colaboradores han realizado cambios, es recomendable sincronizar tu repositorio local con:"
echo "git pull origin main"
echo "Este comando descarga y fusiona los cambios del repositorio remoto con tu copia local."
echo

# Sobrescribir cambios locales con el remoto
echo "Paso 8: Forzar sincronización sobrescribiendo cambios locales"
echo "Si NO te importa perder tus cambios locales y quieres dejar tu repositorio EXACTAMENTE igual al remoto, usa:"
echo "git fetch origin"
echo "git reset --hard origin/main"
echo "git clean -fd"
echo
echo "¿Qué hace cada comando?"
echo "- git fetch origin -> Descarga los cambios del remoto."
echo "- git reset --hard origin/main -> Sobrescribe archivos modificados locales."
echo "- git clean -fd -> Elimina archivos y carpetas no rastreados."
echo
echo "ADVERTENCIA: Estos comandos eliminan cambios locales permanentemente."
echo

# Mensaje final
echo "¡Felicidades! Has completado el tutorial de Git."
echo "Ahora sabes cómo clonar un repositorio, trabajar en él y subir tus cambios a GitHub."