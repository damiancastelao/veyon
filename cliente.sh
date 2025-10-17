#!/bin/bash

# descargar paquete veyon cliente
wget https://github.com/veyon/veyon/releases/download/v4.9.7/veyon_4.9.7.0-debian.12_amd64.deb

# instalamos libreria vnc
sudo apt-get install libvncserver1 -y

# instalamos paquete veyon cliente
sudo dpkg -i veyon_4.9.7.0-debian.12_amd64.deb
sudo apt-get install -f -y

# copiamos clave publica equipo profe con scp
scp damian@10.0.7.253:./veyon/Aula07-2025_public_key.pem .

# importamos clave publica
sudo veyon-cli authkeys import Aula07/public Aula07-2025_public_key.pem

# configuramos veyon para que use la clave importada
sudo veyon-cli config set Aula07 Aula07-2025_public_key.pem

# traemos configuracion
scp damian@10.0.7.253:./veyon/veyon_config.conf .
# copiamos configuracion
sudo veyon-cli config import veyon_config.conf

# habilitamos y arrancamos servicio veyon
sudo veyon-service start &


