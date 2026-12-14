#!/bin/bash

echo "============================================="
echo "  Tutorial: Cómo agregar una carpeta al PATH"
echo "============================================="
echo ""

echo "1 Decide la carpeta que quieres agregar al PATH."
echo "   Ejemplo: ~/bin"
echo ""

echo "2 Crea la carpeta si no exista:"
echo "   mkdir -p ~/bin"
echo ""

echo "3 Edita tu archivo de configuración para que sea permanente:"
echo "   Dependiendo de tu shell, puede ser ~/.profile, ~/.bashrc, ~/.zshrc, etc."
echo "   Puedes usar nano, code (VSCode) u otro editor."
echo "   nano ~/.bashrc  # o ~/.profile"
echo ""
echo "   Agrega al final del archivo la siguiente línea:"
echo '   export PATH="$HOME/bin:$PATH"'
echo ""
echo "   Esto pone tu carpeta al inicio del PATH."
echo ""

echo "4 Aplica los cambios sin cerrar la sesión:"
echo '   source ~/.bashrc'
echo ""

echo "5 Verifica que se haya agregado correctamente:"
echo '   echo $PATH'
echo ""
echo "   Deberías ver tu carpeta listada en el PATH."
echo ""

echo "6 Ahora puedes poner scripts ejecutables en esa carpeta:"
echo "   Mover un script existente a la carpeta (recomendable sin extensión si tiene shebang):"
echo "   mv mi_script.sh ~/bin/mi_script"
echo "   Dentro de la carpeta objetivo:"
echo "   chmod +x ~/bin/mi_script"
echo "   Y ejecutarlos desde cualquier lugar:"
echo "   mi_script"
echo ""

echo " Fin del tutorial"
echo "============================================="
