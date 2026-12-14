#!/bin/bash

echo "== Custom GRUB =="

# ADVERTENCIA: con dual boot, el otro sistema desaparecerá del menú de arranque
read -rp "Escribe SI para continuar: " answer
[ "$answer" = "SI" ] || exit 1
sudo cp /etc/default/grub "/etc/default/grub.bak-$(date +%F-%H%M%S)" || exit 1

# -----------------------------

# 1. OS-PROBER (variable)

# -----------------------------

echo "[1/3] Revisando os-prober..."

if grep -q "^GRUB_DISABLE_OS_PROBER=true" /etc/default/grub; then
echo "✔ os-prober ya desactivado (variable)"
else
if grep -q "^GRUB_DISABLE_OS_PROBER" /etc/default/grub; then
sudo sed -i 's/^GRUB_DISABLE_OS_PROBER=.*/GRUB_DISABLE_OS_PROBER=true/' /etc/default/grub
echo "✔ os-prober actualizado a disabled"
else
echo "GRUB_DISABLE_OS_PROBER=true" | sudo tee -a /etc/default/grub > /dev/null
echo "✔ os-prober añadido y desactivado"
fi
fi

# -----------------------------

# 2. OS-PROBER (script real)

# -----------------------------

echo "[2/3] Revisando script os-prober..."

if [ -f /etc/grub.d/30_os-prober ]; then
if [ ! -x /etc/grub.d/30_os-prober ]; then
echo "✔ script os-prober ya desactivado"
else
sudo chmod -x /etc/grub.d/30_os-prober
echo "✔ script os-prober desactivado (chmod -x)"
fi
else
echo "✔ script os-prober no existe"
fi

# -----------------------------

# 3. QUIET SPLASH (correcto)

# -----------------------------

echo "[3/3] Revisando quiet splash..."

if grep -q '^GRUB_CMDLINE_LINUX_DEFAULT=""' /etc/default/grub; then
echo "✔ quiet splash ya eliminado"
else
sudo sed -i 's/^GRUB_CMDLINE_LINUX_DEFAULT=.*/GRUB_CMDLINE_LINUX_DEFAULT=""/' /etc/default/grub
echo "✔ quiet splash eliminado correctamente"
fi

# -----------------------------

# 4. Aplicar cambios

# -----------------------------

echo "Actualizando GRUB..."
sudo update-grub

echo "== Listo =="
