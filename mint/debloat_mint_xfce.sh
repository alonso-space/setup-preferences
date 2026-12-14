#!/bin/bash

# ADVERTENCIA: borra aplicaciones y sus datos (contraseñas, marcadores, correos). No se puede deshacer
read -rp "Haz un respaldo antes. Escribe SI para continuar: " answer
[ "$answer" = "SI" ] || exit 1

echo "Iniciando limpieza de aplicaciones..."

sudo apt purge -y firefox
sudo apt purge -y thunderbird
sudo apt purge -y transmission-gtk
sudo apt purge -y celluloid
sudo apt purge -y hypnotix
sudo apt purge -y rhythmbox
sudo apt purge -y 'libreoffice*'
sudo apt purge -y element-desktop
sudo apt purge -y webapp-manager
sudo apt purge -y drawing

echo "Eliminando dependencias innecesarias..."
sudo apt autoremove -y

echo "Eliminando configuraciones de usuario..."

rm -rf ~/.mozilla
rm -rf ~/.thunderbird
rm -rf ~/.config/libreoffice
rm -rf ~/.local/share/rhythmbox
rm -rf ~/.config/transmission
rm -rf ~/.config/celluloid
rm -rf ~/.config/hypnotix
rm -rf ~/.config/Element
rm -rf ~/.config/drawing

echo "Limpieza finalizada."