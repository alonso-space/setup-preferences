#!/bin/bash

echo "My own Bloat hehe. Date: 16.6.26"

sudo apt update && sudo apt upgrade -y

# utils and flash games
sudo apt install -y cava curl neofetch htop vlc nsnake bastet ninvaders moon-buggy greed pacman4console oneko qalc python3 python3-pip python3-venv openjdk-21-jdk

sudo update-alternatives --config java

# brave
# ADVERTENCIA: ejecuta un instalador descargado de internet, revísalo antes si tienes dudas
curl -fsS https://dl.brave.com/install.sh | sh

# flatpak + sober
sudo apt install -y flatpak
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak install -y --noninteractive flathub org.vinegarhq.Sober
flatpak install -y --noninteractive flathub io.mrarm.mcpelauncher

# git
sudo apt install -y git

read -p "Git user.name: " git_name
if [ -n "$git_name" ]; then
    git config --global user.name "$git_name"
fi

read -p "Git user.email: " git_email
if [ -n "$git_email" ]; then
    git config --global user.email "$git_email"
fi

# virtualbox
if getent group vboxusers > /dev/null; then
    sudo usermod -aG vboxusers "$USER"
fi

# nodejs
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.8/install.sh | bash
export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"
nvm install --lts