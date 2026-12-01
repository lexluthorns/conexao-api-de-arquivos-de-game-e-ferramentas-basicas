
#!/bin/bash
set -u

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

executar() {
    local arquivo="$PROJECT_DIR/$1"

    if [ ! -f "$arquivo" ]; then
        echo "Erro: arquivo não encontrado: $1"
        return
    fi

    echo ""
    echo "Executando $1..."
    echo ""

    bash "$arquivo"

    echo ""
    read -rp "Pressione ENTER para voltar ao menu..."
}

while true; do
    clear

    echo "======================================"
    echo "       CHROME LINUX SETUP"
    echo "======================================"
    echo ""
    echo " [1] Instalacao basica + Java 21"
    echo " [2] Instalar ferramentas basicas"
    echo " [3] Instalar Java 21"
    echo " [4] Instalar Steam"
    echo " [5] Baixar servidor Paper"
    echo " [6] Iniciar servidor Paper"
    echo " [7] Configurar Git"
    echo " [8] Configurar SSH"
    echo " [9] Instalar Firefox"
    echo " [0] Sair"
    echo ""
    echo "======================================"

    read -rp "Selecione uma opcao: " opcao

    case "$opcao" in
        1) executar "install.sh" ;;
        2) executar "scripts/install-base.sh" ;;
        3) executar "scripts/install-java.sh" ;;
        4)
            echo ""
            echo "Verificando disponibilidade do Steam..."
            sudo apt update

            candidato=$(apt-cache policy steam-installer |
                awk '/Candidate:/ {print $2}')

            if [ "$candidato" = "(none)" ] || [ -z "$candidato" ]; then
                echo "Steam indisponivel nas fontes APT atuais."
                echo "Verifique se contrib esta habilitado."
                read -rp "Pressione ENTER para voltar..."
            else
                executar "scripts/install-steam.sh"
            fi
            ;;
        5) executar "scripts/download-paper.sh" ;;
        6) executar "servers/paper/start.sh" ;;
        7) executar "scripts/setup-git.sh" ;;
        8) executar "scripts/setup-ssh.sh" ;;
        9) executar "scripts/install-firefox.sh" ;;
        0)
            echo "Saindo do Chrome Linux Setup..."
            exit 0
            ;;
        *)
            echo "Opcao invalida!"
            sleep 1
            ;;
    esac
done
