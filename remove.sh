#!/bin/bash
# remove.sh - Script di disinstallazione specifico per jdwos-stm
TARGET_HOME="/home/${SUDO_USER}"

echo "==> Eliminazione file di sistema del PM (Root)..."
sudo rm -rf /usr/share/jdworldos/jdwos-pm
sudo rm -rf /usr/share/jdworldos/jdwos-pkg/database/jdwos-pm
sudo rm -rf /usr/share/jdworldos/jdwos-pkg/database/jdwos-alias
sudo rm -f /usr/bin/jdwos
sudo rm -f /usr/share/jdworldos/jdwos-pkg/modules
sudo rm -f /usr/share/jdworldos/jdwos-pkg/installed/jdwos-pm
sudo rm -f /usr/share/jdworldos/jdwos-pkg/uninstall.d/jdwos-pm-remove.sh
sudo rm -f /usr/share/jdworldos/jdwos-stm/menu.d/jdwos-pm-stm.txt


echo "==> Eliminazione file utente nella Home di ${SUDO_USER}..."
rm -f "${TARGET_HOME}/.local/share/jdwos-stm/menu.d/jdw-pm-stm.txt"


echo "✔️ Pulizia jdwos-pm-stm completata!"
