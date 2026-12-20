#!/bin/bash
# install.sh - Core Package Manager per JDWorld OS
clear
# Fallback automatico se $1 non viene passato ma lo script è lanciato dalla cartella estratta
SRC_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"

rivela_pm(){
    if command -v pacman &>/dev/null; then
        PKGS="pacman"
        DISTROS="Arch Linux"
    elif command -v apt &>/dev/null; then
        PKGS="apt"
        DISTROS="Debian/Ubuntu"
    else
        echo -e "${redb}[☠️] ERRORE: Package Manager non supportato da JÐWØ®LÐ ØS.${reset}"
        exit 1
    fi
    export PKGS DISTROS
}

rivela_pm
echo "📦 Installazione del JDWorld OS Package Manager Universale su base $DISTROS..."

JDW_PKG_ROOT_DIR="/usr/share/jdworldos/jdwos-pm"
JDW_PKG_MOD_DIR="$JDW_PKG_ROOT_DIR/modules"

JDW_PKG_DB_ROOT_DIR="/usr/share/jdworldos/jdwos-pkg/database"

JDW_PKG_DB_ALIAS_DIR="$JDW_PKG_DB_ROOT_DIR/jdwos-alias"
JDW_PKG_DB_JDWOS_DIR="$JDW_PKG_DB_ROOT_DIR/jdwos-tui"
JDW_PKG_DB_FF_DIR="$JDW_PKG_DB_ROOT_DIR/jdwos-ff-stm"
JDW_PKG_DB_PM_DIR="$JDW_PKG_DB_ROOT_DIR/jdwos-pm"

# 1. INSTALLAZIONE DIPENDENZE DI SISTEMA
echo -e "${orange}[*] Sincronizzazione delle dipendenze di sistema...${reset}"
case "$PKGS" in
    pacman)
        sudo pacman -S --needed --noconfirm kdialog git
        ;;
    apt)
        sudo apt-get update -y && sudo apt-get install -y kdialog git
        ;;
esac

echo -e "${green}[✓] Dipendenze verificate. Procedo con il trasferimento dei moduli...${reset}"

# 2. CREAZIONE STRUTTURA DIRECTORY
sudo mkdir -p /usr/share/jdworldos/jdwos-pkg/installed
sudo mkdir -p /usr/share/jdworldos/jdwos-pkg/uninstall.d
sudo mkdir -p "$JDW_PKG_MOD_DIR"
sudo mkdir -p "$JDW_PKG_DB_ALIAS_DIR"/{system,user}
sudo mkdir -p "$JDW_PKG_DB_JDWOS_DIR"/{system,user}
sudo mkdir -p "$JDW_PKG_DB_FF_DIR"
sudo mkdir -p "$JDW_PKG_DB_PM_DIR"/{system,user}

# 3. COPIA MODULI BINARI E DISPATCHER PRINCIPALE (main.sh)
if [ -d "$SRC_DIR/jdwos/modules" ] && [ "$(ls -A "$SRC_DIR/jdwos/modules")" ]; then
    sudo cp -r "$SRC_DIR/jdwos/modules/"* "$JDW_PKG_MOD_DIR/"
    sudo chmod +x "$JDW_PKG_MOD_DIR"/jdw-*
fi

# Gestisce main.sh sia se si trova in jdwos/ sia se era dentro modules/
if [ -f "$SRC_DIR/jdwos/main.sh" ]; then
    sudo cp "$SRC_DIR/jdwos/main.sh" "$JDW_PKG_ROOT_DIR/main.sh"
elif [ -f "$JDW_PKG_MOD_DIR/main.sh" ]; then
    sudo mv "$JDW_PKG_MOD_DIR/main.sh" "$JDW_PKG_ROOT_DIR/main.sh"
fi

sudo chmod +x "$JDW_PKG_ROOT_DIR/main.sh"
sudo ln -sf "$JDW_PKG_ROOT_DIR/main.sh" /usr/bin/jdwos

# 4. COPIA RICORSIVA DEL DATABASE HELP E ALIAS (cerca sia in jdwos/database che nella root)
if [ -d "$SRC_DIR/jdwos/database" ] && [ "$(ls -A "$SRC_DIR/jdwos/database")" ]; then
    sudo cp -r "$SRC_DIR/jdwos/database/"* "$JDW_PKG_DB_ROOT_DIR/"
elif [ -d "$SRC_DIR/database" ] && [ "$(ls -A "$SRC_DIR/database")" ]; then
    sudo cp -r "$SRC_DIR/database/"* "$JDW_PKG_DB_ROOT_DIR/"
fi
[ -d "$SRC_DIR/jdwos/database/jdwos-pm" ] && sudo cp "$SRC_DIR/jdwos/database/jdwos-pm/"* "$JDW_PKG_DB_ROOT_DIR/jdwos-tui/"
sudo chmod -R 755 "$JDW_PKG_DB_ROOT_DIR"

# 5. REGISTRAZIONE METADATI E DISINSTALLATORE
if [ -f "$SRC_DIR/jdw-package.info" ]; then
    sudo cp "$SRC_DIR/jdw-package.info" /usr/share/jdworldos/jdwos-pkg/installed/jdwos-pm
fi

if [ -f "$SRC_DIR/remove.sh" ]; then
    sudo cp "$SRC_DIR/remove.sh" "/usr/share/jdworldos/jdwos-pkg/uninstall.d/jdwos-pm-remove.sh"
    sudo chmod +x "/usr/share/jdworldos/jdwos-pkg/uninstall.d/jdwos-pm-remove.sh"
fi

# 6. INSTALLAZIONE LIBRERIE CONDIVISE TRAMITE IL NUOVO DISPATCHER
sudo /usr/bin/jdwos install jdwos-corelib

clear

source "/usr/share/jdworldos/jdwos-lib/jdwos-hfcore.sh" 2>/dev/null
source "/usr/share/jdworldos/jdwos-lib/jdwos-icore.sh" 2>/dev/null
source "/usr/share/jdworldos/jdwos-lib/jdwos-rgb.sh" 2>/dev/null

echo "=================================================================="
echo " ✅ JÐWØ®LÐ ØS META-PKG SELECTOR: Seleziona la tua Edizione"
echo "=================================================================="
echo ""
sleep 2

# Configurazione: inserisci qui user/repo e il nome esatto dell'asset
GITHUB_REPO="JDWorld/jdwos-repo"
ASSET_NAME="jdwos-meta-pkg"


echo "Scaricamento di $ASSET_NAME da https://github.com/$GITHUB_REPO..."

# 1. Scarica l'asset dalla release più recente usando GitHub API
curl -L -o "$ASSET_NAME" "https://github.com/$GITHUB_REPO/releases/latest/download/$ASSET_NAME.jdw"

if [ ! -f "$ASSET_NAME" ]; then
    echo "Errore: file non trovato o errore di download."
    exit 1
fi

# 2. Installa il pacchetto locale con pacman
echo "Installazione del pacchetto..."
sudo jdwos install  "$ASSET_NAME"

# 3. Pulizia: rimuove il file scaricato dopo l'installazione
echo "Pulizia del file scaricato..."
#rm -f "$ASSET_NAME"


# 5. Copia le icone in pixmaps per l'ambiente grafico
if [ -d "$SRC_DIR/icone" ] && [ "$(ls -A "$SRC_DIR/icone")" ]; then
    sudo cp "$SRC_DIR/icone/"* /usr/share/pixmaps/
fi

clear
rivela_distro
PKG="JDWOS-PM_666"
print_jdw_bar "$red"
centra_testo "$(print_rgr "======= 🔥  JÐWØ®LÐ ØS: PACKAGE MANAGER E META-PACKAGE SELECTOR  🔥 =======")"
print_jdw_bar "$red"
jdw_header_dinamico
print_jdw_bar "$red"
echo ""
echo " ✅ JÐWØ®LÐ ØS Package Manager installato con successo!"
echo " ⚙️ Comando TTY: jdwos help per mostrare i comandi del JÐWØ®LÐ ØS Package Manager"
print_jdw_bar "$redd"
echo " ✅  JDWorld OS: META-PKG SELECTOR - Installato e pronto all'uso!"
echo " ⚙️ Comando TTY: jdwos meta-pkg per avviare il META-PKG SELECTOR"
echo ""
print_jdw_bar "$red"
jdw_url_dinamico

sudo rm -rf jdwos-meta-pkg

cd .. \
