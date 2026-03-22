#!/bin/bash
echo "Limpieza"
sudo apt remove --purge virtualbox* -y
sudo apt autoremove -y
sudo apt update
echo "Instalar dependencias y versión oficial"
sudo apt install -y build-essential linux-headers-$(uname -r) dkms
# Descargar la versión oficial (ajustar el link si sale una nueva versión)
wget https://download.virtualbox.org/virtualbox/7.2.6/virtualbox-7.2_7.2.6-167814~Ubuntu~$(lsb_release -cs)_amd64.deb -O vbox.deb
sudo dpkg -i vbox.deb
sudo apt install -f -y
rm vbox.deb
echo "VirtualBox reinstalado."
