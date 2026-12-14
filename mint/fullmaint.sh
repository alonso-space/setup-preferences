#!/bin/bash

# =============================================
# Mantenimiento automático seguro - Linux Mint
# Ejecutar y dejar trabajando solo
# =============================================

set -e

START_TIME=$(date +%s)

echo "============================================="
echo " Mantenimiento del Sistema - $(date)"
echo " ver 1.0.0"
echo "============================================="
echo ""

# ------------------------------
# Firewall (UFW)
# ------------------------------
check_firewall() {
    echo "[Firewall] Verificando UFW..."

    if ! command -v ufw &> /dev/null; then
        echo "[Firewall] UFW no instalado. Instalando..."
        sudo apt update
        sudo apt install -y ufw
    fi

    if ! sudo ufw status | grep -q "Status: active"; then
        echo "[Firewall] Activando firewall..."
        sudo ufw --force enable
    else
        echo "[Firewall] Firewall ya está activo."
    fi

    echo "[Firewall] OK"
    echo ""
}

# ------------------------------
# Sistema (APT)
# ------------------------------
update_system() {
    echo "[Sistema] Buscando actualizaciones disponibles..."
    sudo apt update

    echo "[Sistema] Paquetes pendientes:"
    sudo apt list --upgradable 2>/dev/null || true
    echo ""

    echo "[Sistema] Actualizando paquetes..."
    sudo apt upgrade -y

    echo "[Sistema] Eliminando paquetes innecesarios..."
    sudo apt autoremove -y

    echo "[Sistema] Limpiando caché APT..."
    sudo apt autoclean -y
    sudo apt clean

    echo "[Sistema] Actualización completada."
    echo ""
}

# ------------------------------
# Limpieza de cachés seguras
# ------------------------------
clean_cache() {
    echo "[Limpieza] Limpiando cachés seguras..."

    rm -rf ~/.cache/thumbnails/* 2>/dev/null || true
    rm -rf ~/.cache/pip/* 2>/dev/null || true
    rm -rf ~/.npm/* 2>/dev/null || true

    echo "[Limpieza] Cachés limpiadas."
    echo ""
}

# ------------------------------
# Limpieza de logs viejos
# ------------------------------
clean_logs() {
    echo "[Logs] Revisando uso de journal..."

    journalctl --disk-usage || true
    echo ""

    echo "[Logs] Conservando solo últimos 14 días..."
    sudo journalctl --vacuum-time=14d || true

    echo "[Logs] Limpieza de logs completada."
    echo ""
}

# ------------------------------
# Flatpak (si existe)
# ------------------------------
clean_flatpak() {
    if command -v flatpak &> /dev/null; then
        echo "[Flatpak] Eliminando paquetes no usados..."
        flatpak uninstall --unused -y || true
        echo "[Flatpak] Limpieza completada."
        echo ""
    fi
}

# ------------------------------
# ClamAV
# ------------------------------
scan_clamav() {
    echo "[ClamAV] Iniciando revisión antivirus..."

    if ! command -v clamscan &> /dev/null; then
        echo "[ClamAV] Instalando ClamAV..."
        sudo apt update
        sudo apt install -y clamav clamav-freshclam
    fi

    echo "[ClamAV] Actualizando definiciones..."
    sudo systemctl stop clamav-freshclam 2>/dev/null || true
    sudo freshclam || true
    sudo systemctl start clamav-freshclam 2>/dev/null || true

    LOG_DIR="$HOME/clamav/logs"
    QUARANTINE_DIR="$HOME/clamav/quarantine"

    mkdir -p "$LOG_DIR"
    mkdir -p "$QUARANTINE_DIR"

    chmod 700 "$LOG_DIR" "$QUARANTINE_DIR"

    LOG_FILE="$LOG_DIR/scan-$(date +'%Y-%m-%d_%H-%M-%S').log"

    DIRECTORIES=(
        "$HOME/Downloads"
        "$HOME/Documents"
        "$HOME/Desktop"
    )

    echo "[ClamAV] Carpetas a revisar:"
    printf '%s\n' "${DIRECTORIES[@]}"
    echo ""

    for DIR in "${DIRECTORIES[@]}"; do
        if [ -d "$DIR" ]; then
            echo "[ClamAV] Escaneando: $DIR"

            clamscan -r \
                --exclude-dir="node_modules" \
                --exclude-dir=".cache" \
                --exclude-dir=".local/share/Trash" \
                --move="$QUARANTINE_DIR" \
                --log="$LOG_FILE" \
                "$DIR" || true
        fi
    done

    echo "[ClamAV] Escaneo finalizado."
    echo "[ClamAV] Cuarentena: $QUARANTINE_DIR"
    echo "[ClamAV] Log: $LOG_FILE"
    echo ""
}

# ------------------------------
# Espacio en disco
# ------------------------------
disk_summary() {
    echo "[Disco] Estado actual:"
    df -h /
    echo ""

    echo "[Disco] Carpetas más pesadas del HOME:"
    du -sh "$HOME"/* 2>/dev/null | sort -h || true
    echo ""
}

# ------------------------------
# Recordatorio útil
# ------------------------------
backup_reminder() {
    echo "[Recordatorio]"
    echo "Revisa backups importantes y archivos críticos."
    echo ""
}

# ------------------------------
# Resumen final
# ------------------------------
final_summary() {
    END_TIME=$(date +%s)
    DURATION=$((END_TIME - START_TIME))

    echo "============================================="
    echo " Mantenimiento completado - $(date)"
    echo " Tiempo total: ${DURATION} segundos"
    echo "============================================="
    echo ""
    echo "Revisa especialmente:"
    echo "- Paquetes actualizados"
    echo "- Resultado de ClamAV"
    echo "- Espacio en disco"
    echo "- Archivos en cuarentena"
    echo ""
}

# ------------------------------
# Principal
# ------------------------------
main() {
    check_firewall
    update_system
    clean_cache
    clean_logs
    clean_flatpak
    scan_clamav
    disk_summary
    backup_reminder
    final_summary
}

main