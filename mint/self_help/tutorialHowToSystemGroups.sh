#!/bin/bash

GROUP="xampphtdocs"
TARGET="/opt/lampp/htdocs"

echo "== Tutorial: configuración de permisos compartidos sobre $TARGET =="

echo "1) Verificar/crear grupo '$GROUP'"
echo "   ->: sudo groupadd $GROUP  # (si no existe)"

echo "2) Añadir usuarios al grupo; ejemplo: $USER y daemon"
echo "   ->: sudo usermod -aG $GROUP $USER"
echo "   ->: sudo usermod -aG $GROUP daemon"

echo "3) Cambiar grupo del directorio $TARGET recursivamente"
echo "   ->: sudo chgrp -R $GROUP \"$TARGET\""

echo "4) Carpetas en 2775 (setGID) y archivos en 664 (sin ejecución)"
echo "   ->: sudo find \"$TARGET\" -type d -exec chmod 2775 {} +"
echo "   ->: sudo find \"$TARGET\" -type f -exec chmod 664 {} +"

echo "5) Listar permisos del directorio"
echo "   ->: ls -ld \"$TARGET\""
echo "   ->: find \"$TARGET\" -maxdepth 1 -type d -print -exec ls -ld {} \\;"

echo "== FIN del tutorial =="
