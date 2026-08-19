#!/bin/bash
# setup.sh - Aprovisionamiento del entorno del proyecto
set -e

echo ">>> Actualizando el sistema..."
sudo apt update && sudo apt upgrade -y

echo ">>> Instalando utilidades base..."
sudo apt install -y curl git ca-certificates nano python3-venv python3-pip

echo ">>> Instalando Docker..."
sudo apt install -y docker.io docker-compose-v2

echo ">>> Configurando Docker..."
sudo usermod -aG docker "$USER"

echo ">>> Instalando Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

echo ">>> Verificando Ollama..."
ollama --version

echo ">>> Verificando Docker..."
docker --version
docker compose version

echo ">>> Entorno preparado correctamente."
