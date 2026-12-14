#!/bin/bash

set -e

SIZE="4G"
SWAPFILE="/swapfile"

if [ -e "$SWAPFILE" ]; then
    echo "Ya existe $SWAPFILE, no se hace nada."
    exit 0
fi

sudo fallocate -l $SIZE $SWAPFILE
sudo chmod 600 $SWAPFILE
sudo mkswap $SWAPFILE
sudo swapon $SWAPFILE

grep -q '^/swapfile ' /etc/fstab || echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab