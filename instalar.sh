#!/bin/sh
# Instala o comando "fumacel" em ~/.local/bin
set -e
command -v python3 >/dev/null || { echo "Instale o Python 3 antes."; exit 1; }
command -v adb >/dev/null || echo "Aviso: o adb não foi encontrado. No Ubuntu/Debian: sudo apt install adb"
mkdir -p "$HOME/.local/bin"
install -m 755 "$(dirname "$0")/fumacel" "$HOME/.local/bin/fumacel"
echo "Pronto! Rode: fumacel"
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) echo "Adicione ~/.local/bin ao seu PATH." ;; esac
