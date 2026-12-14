#!/bin/bash

echo "========================================"
echo "  GUIA COMPLETA: MONTAJE SMB (CIFS)"
echo "========================================"
echo ""

echo "IMPORTANTE: no escribas la clave en el comando, queda en el historial."
echo "mount la pedirá. Para automatizar usa -o credentials=/ruta/archivo (chmod 600)"
echo ""

echo "[1] Crear punto de montaje local:"
echo "sudo mkdir -p /mnt/discoObjetivo"
echo ""

echo "[2] Montaje básico SMB:"
echo "sudo mount -t cifs //10.0.0.1/discoObjetivo /mnt/discoObjetivo \\"
echo "-o username=USUARIO,uid=\$(id -u),gid=\$(id -g)"
echo ""

echo "[3] Con dominio (red escolar/empresa):"
echo "sudo mount -t cifs //10.0.0.1/discoObjetivo /mnt/discoObjetivo \\"
echo "-o username=USUARIO,domain=DOMINIO,uid=\$(id -u),gid=\$(id -g)"
echo ""

echo "[4] Formato Windows DOMAIN\\USER:"
echo "sudo mount -t cifs //10.0.0.1/discoObjetivo /mnt/discoObjetivo \\"
echo "-o username=DOMINIO\\\\USUARIO,uid=\$(id -u),gid=\$(id -g)"
echo ""

echo "[5] Forzar versión SMB (si falla acceso):"
echo "-o vers=3.0"
echo "-o vers=2.1"
echo ""

echo "[6] PERMISOS IMPORTANTES (CLAVE):"
echo "uid=\$(id -u)  -> te da propiedad de los archivos"
echo "gid=\$(id -g)  -> te da grupo correcto"
echo "file_mode=0644 -> archivos (dueño escribe, el resto solo lee)"
echo "dir_mode=0755  -> carpetas (dueño escribe, el resto entra y lee)"
echo ""

echo "Ejemplo con permisos completos:"
echo "sudo mount -t cifs //10.0.0.1/discoObjetivo /mnt/discoObjetivo \\"
echo "-o username=USUARIO,vers=3.0,uid=\$(id -u),gid=\$(id -g),file_mode=0644,dir_mode=0755"
echo ""

echo "[7] Verificar montaje:"
echo "ls -la /mnt/discoObjetivo"
echo ""

echo "[8] Desmontar:"
echo "sudo umount /mnt/discoObjetivo"
echo ""

echo "========================================"
echo "PROBLEMAS COMUNES:"
echo "- Permission denied -> usuario/dominio incorrecto o sin acceso"
echo "- Fallo de montaje -> SMB version incorrecta"
echo "- Archivos sin permisos -> falta file_mode/dir_mode"
echo "========================================"