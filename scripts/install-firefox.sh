
#!/bin/bash
set -e

echo "================================"
echo "     INSTALANDO FIREFOX"
echo "================================"

sudo apt update
sudo apt install -y firefox-esr

echo ""
echo "Firefox instalado!"
echo "Versao:"
firefox-esr --version

