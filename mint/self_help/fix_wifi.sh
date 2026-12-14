#!/bin/bash

echo "[1] Estado de bloqueo actual:"
echo "rfkill list"
rfkill list

echo ""
echo "[2] Desbloqueando WiFi y Bluetooth..."
sudo rfkill unblock all

echo ""
echo "[3] Estado después del desbloqueo:"
echo "rfkill list"
rfkill list

echo ""
echo "[4] Reiniciando NetworkManager..."
sudo systemctl restart NetworkManager

echo ""
echo "Listo. Red reiniciada."