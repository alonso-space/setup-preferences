#!/bin/bash

echo "============================================="
echo "  Tutorial: Cambiar la propiedad de un archivo o directorio"
echo "============================================="
echo ""

echo "1. Identifica el archivo o directorio cuya propiedad deseas cambiar."
echo "   Ejemplo: /etc/lampp"
echo ""

echo "2. Verifica la propiedad actual del archivo o directorio:"
echo "   ls -l /etc/lampp"
echo "   Esto mostrará el propietario y grupo actuales."
echo ""

echo "3. Cambia la propiedad al usuario actual:"
echo "   sudo chown $(whoami):$(whoami) /etc/lampp"
echo "   Esto asignará tanto el propietario como el grupo a tu usuario."
echo ""

echo "4. Si el archivo o directorio contiene subdirectorios o archivos y deseas cambiar la propiedad de todos ellos, utiliza la opción '-R' para hacerlo recursivamente:"
echo "   sudo chown -R $(whoami):$(whoami) /etc/lampp"
echo "   Esto cambiará la propiedad de todos los archivos y subdirectorios dentro de /etc/lampp."
echo ""

echo "5. Verifica que la propiedad se haya cambiado correctamente:"
echo "   ls -l /etc/lampp"
echo "   Ahora deberías ver que tanto el propietario como el grupo son tu usuario."
echo ""

echo "6. Ten en cuenta que cambiar la propiedad de archivos del sistema puede afectar su funcionamiento."
echo "   Asegúrate de comprender las implicaciones antes de realizar cambios."
echo ""

echo "Fin del tutorial"
echo "============================================="
