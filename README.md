# 🚀 Me Encuentro Bien Bot

Este bot está configurado para ejecutarse como un servicio de usuario.

## Instalación en Ubuntu 24
Ubuntu 24.04 viene con Python 3.12 por defecto. Para usar la versión 3.10 (más compatible con librerías antiguas de Telegram), instalamos el repositorio `deadsnakes`:

```bash
sudo add-apt-repository ppa:deadsnakes/ppa
sudo apt update
sudo apt install python3.10 python3.10-venv -y

# Entrar al directorio del proyecto
cd ~/workspace/me-encuentro-bien-bot/

# Crear venv con Python 3.10
python3.10 -m venv venv

# Instalar dependencias del proyecto
./venv/bin/python3 -m pip install --upgrade pip
./venv/bin/python3 -m pip install -r requirements.txt

# Entrar al directorio del proyecto
cd ~/workspace/me-encuentro-bien-bot/

# Borrar venv anterior si existiera y crear el nuevo con Python 3.10
rm -rf venv
python3.10 -m venv venv

# Instalar dependencias del proyecto
./venv/bin/python3 -m pip install --upgrade pip
./venv/bin/python3 -m pip install -r requirements.txt

chmod +x ~/workspace/me-encuentro-bien-bot/meencuentrobien.sh

mkdir -p ~/.config/systemd/user/
cat <<EOF > ~/.config/systemd/user/meencuentrobien.service
[Unit]
Description=Servicio Me Encuentro Bien Bot
After=network.target

[Service]
ExecStart=%h/workspace/me-encuentro-bien-bot/meencuentrobien.sh
Restart=on-failure
RestartSec=5
WorkingDirectory=%h/workspace/me-encuentro-bien-bot/

[Install]
WantedBy=default.target
EOF

systemctl --user daemon-reload
systemctl --user enable meencuentrobien.service
systemctl --user start meencuentrobien.service
journalctl --user -u meencuentrobien.service --since today
```

## Docker build (no need)

``bash
docker build --tag germanramos/meencuentrobien .
docker run -d -e TELEGRAM_TOKEN=XXXXXX germanramos/meencuentrobien
``

## Config and Environment vars
See meecnuentrobien.sh

