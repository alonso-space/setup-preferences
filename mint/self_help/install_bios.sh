#!/bin/bash

echo "=============================================="
echo " INSTALAR GRUB EN MODO BIOS (Legacy)"
echo "=============================================="
echo

echo "1) Identifica el disco correcto:"
echo

echo "Comando:"
echo "  lsblk"
echo

lsblk

echo
echo "Busca el dispositivo COMPLETO donde está instalado el Linux objetivo (probablemente el q usas)."
echo
echo "Ejemplo:"
echo "  sda      29.7G  <- DISCO COMPLETO"
echo "  ├─sda1"
echo "  ├─sda2   <- bios_grub"
echo "  ├─sda3"
echo "  └─sda4"
echo

echo "IMPORTANTE:"
echo "  Usa el DISCO (/dev/sda)"
echo "  NO uses una partición (/dev/sda1, /dev/sda2, etc.)"
echo

echo "2) Instalar GRUB para BIOS/Legacy:"
echo

echo "  sudo grub-install --target=i386-pc --recheck /dev/sda"
echo

echo "Sustituye /dev/sda por tu disco si es distinto."
echo

echo "Ejemplos:"
echo "  /dev/sda"
echo "  /dev/sdb"
echo "  /dev/nvme0n1"
echo "  /dev/mmcblk0"
echo

echo "3) Regenerar la configuración:"
echo

echo "  sudo update-grub"
echo

echo "Antes de ejecutar nada, verifica dos veces"
echo "que has identificado el disco correcto."