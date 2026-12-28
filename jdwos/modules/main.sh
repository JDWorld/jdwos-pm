#!/usr/bin/env bash
# ==============================================================================
# 🛸 JÐWØ®LÐ ØS - UNIFIED PACKAGE MANAGER DISPATCHER
# Uso: jdwos <comando> [opzioni/pacchetto]
# ==============================================================================
clear
# Iniezione immediata della libreria condivisa centralizzata di Jack
source "/usr/share/jdworldos/jdwos-lib/jdwos-hfcore.sh" 2>/dev/null
source "/usr/share/jdworldos/jdwos-lib/jdwos-icore.sh" 2>/dev/null
source "/usr/share/jdworldos/jdwos-lib/jdwos-rgb.sh" 2>/dev/null
#PM_DIR="/home/mr_jack/Progetti/JDW-Packages/jdwos-pm/jdwos/module/"
PM_DIR="/usr/share/jdworldos/jdwos-pm/modules/"
#JDW_PKG_DIR="/usr/share/jdworldos/jdwos-ic666"
#JDW_IC666_TUI_DIR="$JDW_PKG_DIR/modules/jdwos-help"

#BIN_DIR="/usr/bin"
JDW_ROOT="/usr/share/jdworldos"
SUBCMD="$1"

if [ -z "$SUBCMD" ]; then
    exec "$PM_DIR/jdw-help"
fi

shift

case "$SUBCMD" in
    install|in|-i|-S|setup)
        exec "$PM_DIR/jdw-install" "$@"
        ;;
    update|upgrade|up|-Sy)
        exec "$PM_DIR/jdw-install" "$@"
        ;;
    update-all|upgrade-all|up-all|-Syu)
        if [ "$EUID" -ne 0 ]; then
            echo -e "${redb}[JÐWØ®LÐ ØS]${reset} Errore: esegui 'sudo jdwos update-all' con i permessi di root.\e[0m"
            exit 1
        fi

        print_jdw_bar "$red"
        titolo_lista=$(print_rgr " ☠️ JÐWØ®LÐ ØS - AGGIORNAMENTO GLOBALE PACCHETTI (.JDW) ☠️ ")
        centra_testo "$titolo_lista"
        print_jdw_bar "$red"

        # 1. Aggiorna prima le librerie core e il PM stesso se presenti
        for core_pkg in "jdwos-corelib" "jdwos-pm"; do
            if [ -d "$JDW_ROOT/$core_pkg" ]; then
                echo -e "\n\e[1;33m⚡ Aggiornamento componente core: $core_pkg...\e[0m"
                "$PM_DIR/jdw-install" "$core_pkg"
            fi
        done

        # 2. Scansiona tutti gli altri pacchetti installati escludendo core e meta-pacchetti
        for pkg_path in "$JDW_ROOT"/*; do
            [ -d "$pkg_path" ] || continue
            pkg_name=$(basename "$pkg_path")

            case "$pkg_name" in
                jdwos-pm|jdwos-corelib|jdwos-lib|jdwos-meta-*)
                    continue
                    ;;
                *)
                    echo -e "${orange}[JÐWØ®LÐ ØS]⬇️ Verifica e aggiornamento: $pkg_name...${reset} "
                    "$PM_DIR/jdw-install" "$pkg_name"
                    ;;
            esac
        done

        echo -e "${green} ✅ Aggiornamento globale JÐWØ®LÐ ØS completato!${reset}"
        ;;
    remove|uninstall|rm|-r|-Rs)
        exec "$PM_DIR/jdw-remove" "$@"
        ;;
    list|ls|-l)
        exec "$PM_DIR/jdw-list" "$@"
        ;;
    list-all|lc|cloud|-Sl)
        exec "$PM_DIR/jdw-list-cloud" "$@"
        ;;
    search|s|find|-Ss)
        exec "$PM_DIR/jdw-search" "$@"
        ;;
    info|show|-view)
        exec "$PM_DIR/jdw-info" "$@"
        ;;
    help|-h|--help-pm)
        exec "$PM_DIR/jdw-help" "$@"
        ;;
#    666|--help-666|-h666)
#    exec "$JDW_IC666_TUI_DIR/ic666-help" "$@"
#        ;;
    alias|option|-opz)
        exec "$PM_DIR/jdw-alias" "$@"
        ;;
    *)
        # ==============================================================================
        # 🚀 AUTO-RILEVAMENTO DINAMICO DELLE TUI E TOOL JDW (jdw-<comando>)
        # ==============================================================================
        # 1. Cerca prima dentro l'Hub TUI e tutte le sue sub-sub-folder (es. jdwos-help/jdw-666)
        FOUND_SCRIPT=$(find /usr/share/jdworldos/jdwos-ic666/modules -type f \( -name "jdw-$SUBCMD" -o -name "jdw-$SUBCMD.sh" \) -executable 2>/dev/null | head -n 1)

        # 2. Se non è una TUI dell'hub, cerca nelle altre App in /usr/share/jdworldos (es. jdwos-ff-stm/help/...)
        if [ -z "$FOUND_SCRIPT" ]; then
            FOUND_SCRIPT=$(find /usr/share/jdworldos -type f \( -name "jdw-$SUBCMD" -o -name "jdw-$SUBCMD.sh" \) -executable 2>/dev/null | head -n 1)
        fi

        # 3. Fallback finale sui symlink in /usr/bin (solo se non sono link rotti)
        if [ -z "$FOUND_SCRIPT" ] && [ -x "/usr/bin/jdw-$SUBCMD" ]; then
            FOUND_SCRIPT="/usr/bin/jdw-$SUBCMD"
        fi

        # 4. Esecuzione o errore
        if [ -n "$FOUND_SCRIPT" ]; then
            exec "$FOUND_SCRIPT" "$@"
        else
            echo -e "\e[1;31m[!] Comando non trovato:\e[0m 'jdw-$SUBCMD'"
            echo -e "Usa \e[1;32mjdwos help\e[0m per i comandi del Package Manager."
            exit 1
        fi
        ;;
esac
