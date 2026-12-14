#!/bin/bash

echo "===================================================="
echo "   GUÍA: RESTAURAR KEYRING EN LINUX MINT"
echo "   (SOLO INSTRUCCIONES - NO EJECUTA NADA)"
echo "===================================================="
echo ""

echo "1) ABRIR TERMINAL Y ASEGURAR PAQUETES BASE"
echo "   Ejecuta:"
echo "   sudo apt install --reinstall gnome-keyring libpam-gnome-keyring seahorse"
echo ""

echo "2) CONFIGURAR INTEGRACIÓN CON LOGIN (PAM)"
echo "   Ejecuta:"
echo "   sudo pam-auth-update"
echo "   Luego marca: GNOME Keyring"
echo ""

echo "3) REINICIAR SESIÓN O EL PC"
echo "   Esto es obligatorio para aplicar cambios"
echo ""

echo "4) VERIFICAR KEYRING"
echo "   Ejecuta:"
echo "   seahorse"
echo "   Debe aparecer: 'Inicio de sesión'"
echo ""

echo "5) SI HAY PROBLEMAS (RESET CONTROLADO)"
echo "   Ejecuta SOLO si sigue fallando:"
echo "   ADVERTENCIA: borra TODAS las claves guardadas. Se mueven a un respaldo"
echo "   pkill gnome-keyring-daemon"
echo "   mv ~/.local/share/keyrings ~/.local/share/keyrings.bak"
echo ""

echo "6) CREAR KEYRING CORRECTO"
echo "   Al iniciar sesión:"
echo "   - Crear llavero 'Login'"
echo "   - Usar la MISMA contraseña del usuario"
echo ""

echo "7) VERIFICACIÓN FINAL"
echo "   Ejecuta:"
echo "   ps aux | grep keyring"
echo "   Debe aparecer gnome-keyring-daemon"
echo ""

echo "===================================================="
echo "   FIN DE LA GUÍA"
echo "===================================================="