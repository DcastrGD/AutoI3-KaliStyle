
#!/usr/bin/env bash

# ============================================================
# AutoI3-KaliStyle
# Arch Linux - i3 Modern Edition
# Version: 1.0.0
# ============================================================

set -o pipefail

# ============================================================
# 1. VARIABLES GENERALES
# ============================================================

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

target_user="${SUDO_USER:-root}"
target_home="$(getent passwd "$target_user" | cut -d: -f6)"

# ============================================================
# 2. COLORES Y MENSAJES
# ============================================================

if [[ -t 1 ]]; then
    OK="$(tput setaf 2)[OK]$(tput sgr0)"
    ERROR="$(tput setaf 1)[ERROR]$(tput sgr0)"
    NOTE="$(tput setaf 3)[NOTE]$(tput sgr0)"
    INFO="$(tput setaf 4)[INFO]$(tput sgr0)"
    WARN="$(tput setaf 1)[WARN]$(tput sgr0)"
    CAT="$(tput setaf 6)[ACTION]$(tput sgr0)"

    MAGENTA="$(tput setaf 5)"
    ORANGE="$(tput setaf 214)"
    WARNING="$(tput setaf 1)"
    YELLOW="$(tput setaf 3)"
    GREEN="$(tput setaf 2)"
    BLUE="$(tput setaf 4)"
    SKY_BLUE="$(tput setaf 6)"
    RESET="$(tput sgr0)"
    BLACK="$(tput bold)"
else
    OK="[OK]"
    ERROR="[ERROR]"
    NOTE="[NOTE]"
    INFO="[INFO]"
    WARN="[WARN]"
    CAT="[ACTION]"

    MAGENTA=""
    ORANGE=""
    WARNING=""
    YELLOW=""
    GREEN=""
    BLUE=""
    SKY_BLUE=""
    RESET=""
    BLACK=""
fi

# ============================================================
# 3. COMPROBACIONES INICIALES
# ============================================================

if [[ $EUID -ne 0 ]]; then
    echo -e "\n$ERROR El script ${WARNING}SOLO${RESET} se puede ejecutar como root."
    echo -e "$NOTE Usa: sudo $0\n"
    exit 1
fi

if [[ -z "$target_home" || ! -d "$target_home" ]]; then
    echo -e "$ERROR No se pudo detectar el HOME de $target_user."
    exit 1
fi

if ! id "$target_user" &>/dev/null; then
    echo -e "$ERROR El usuario $target_user no existe."
    exit 1
fi

TARGET_GROUP="$(id -gn "$target_user")"

# ============================================================
# 4. BANNER
# ============================================================

show_banner() {

    clear 2>/dev/null || true

    local BLUE='\033[1;34m'
    local CYAN='\033[1;36m'
    local GREEN='\033[1;32m'
    local RESET='\033[0m'

    echo -e "${CYAN}"

    cat << "EOF"
       /\          ARCH LINUX
      /  \         i3 MODERN EDITION
     /    \        ENVIRONMENT INSTALLER
    /      \
   /   ,,   \
  /   |  |   \
 /_-''    ''-_\
EOF

    echo -e "${RESET}${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo ""

    echo -e "  ${CYAN}[ SYSTEM ]${RESET}  Arch Linux"
    echo -e "  ${CYAN}[ DESKTOP ]${RESET} i3 Window Manager"
    echo -e "  ${CYAN}[ VERSION ]${RESET} 1.0.0"
    echo -e "  ${CYAN}[ USER ]${RESET}    $target_user"
    echo -e "  ${CYAN}[ STATUS ]${RESET}  ${GREEN}READY TO DEPLOY${RESET}"

    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo ""
}

# ============================================================
# 5. ACTUALIZACIÓN DEL SISTEMA
# ============================================================

package() {

    local update

    echo -e "${BLUE}${BLACK}[+]${RESET} ¿Deseas actualizar los paquetes (y/N)? "
    read -r update

    case "$update" in

        y|Y)
            echo -e "${NOTE} Actualizando el sistema..."

            if pacman -Syu --noconfirm; then
                echo -e "${OK} Sistema actualizado."
            else
                echo -e "${ERROR} No se pudo actualizar el sistema."
                return 1
            fi
            ;;

        n|N|"")
            echo -e "${NOTE} Se omite la actualización."
            ;;

        *)
            echo -e "${WARN} Respuesta no válida. Se omite la actualización."
            ;;
    esac
}

# ============================================================
# 6. COMPROBAR DIRECTORIOS PERSONALES
# ============================================================

check_folders() {

    local dirs=(
        "$target_home/Desktop"
        "$target_home/Documents"
        "$target_home/Downloads"
        "$target_home/Images"
    )

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Revisando directorios:\n"

    for dir in "${dirs[@]}"; do

        if [[ -d "$dir" ]]; then
            echo -e "${OK} Directorio existente: $dir"
            continue
        fi

        echo -e "${NOTE} Creando directorio: $dir"

        if mkdir -p -- "$dir" &&
           chown "$target_user:$TARGET_GROUP" "$dir"; then

            echo -e "${OK} Directorio creado: $dir"
        else
            echo -e "${ERROR} No se pudo crear: $dir"
            return 1
        fi

    done
}

# ============================================================
# 7. INSTALACIÓN DE PAQUETES
# ============================================================

install_packages() {

    local packages=(
        base-devel
        alacritty
        gtk3
        polybar
        rofi
        lightdm
        ttf-hack-nerd
        zsh
        git
        bat
        lsd
        curl
    )

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Comprobando dependencias:\n"

    local missing_packages=()
    local package

    for package in "${packages[@]}"; do

        if pacman -Qq "$package" &>/dev/null; then
            echo -e "${OK} ${BLACK}${package}${RESET} Ya instalado."
        else
            echo -e "${NOTE} ${BLACK}${package}${RESET} No detectado."
            missing_packages+=("$package")
        fi

    done

    if ((${#missing_packages[@]} == 0)); then
        echo -e "\n${OK} Todas las dependencias están instaladas."
        return 0
    fi

    echo -e "\n${NOTE} Instalando dependencias pendientes..."

    if pacman -S --needed --noconfirm "${missing_packages[@]}"; then
        echo -e "${OK} Dependencias instaladas correctamente."
    else
        echo -e "${ERROR} Error instalando dependencias."
        return 1
    fi
}

# ============================================================
# 8. SISTEMA SHA256
# ============================================================

get_hash() {

    local path="$1"

    if [[ -L "$path" ]]; then

        printf 'L:%s' "$(readlink -- "$path")" | sha256sum |
            awk '{print $1}'

    elif [[ -f "$path" ]]; then

        sha256sum "$path" | awk '{print $1}'

    elif [[ -d "$path" ]]; then

        (
            cd -- "$path" || exit 1

            while IFS= read -r -d '' file; do

                if [[ -L "$file" ]]; then

                    printf 'L:%s:%s\n' \
                        "$file" "$(readlink -- "$file")"

                elif [[ -f "$file" ]]; then

                    printf 'F:%s:' "$file"
                    sha256sum "$file" | awk '{print $1}'

                fi

            done < <(
                find . \( -type f -o -type l \) -print0 |
                    sort -z
            )

        ) | sha256sum | awk '{print $1}'

    else
        return 1
    fi
}

# ============================================================
# 9. INSTALADOR GENÉRICO DE ARCHIVOS Y DIRECTORIOS
# ============================================================

sync_path() {

    local source="$1"
    local destination="$2"
    local owner="${3:-root}"
    local group="${4:-root}"

    local source_hash
    local destination_hash
    local backup
    local temp

    echo -e "\n${INFO} Comprobando: $destination"

    # Comprobar origen

    if [[ ! -e "$source" && ! -L "$source" ]]; then
        echo -e "${ERROR} No existe el origen: $source"
        return 1
    fi

    # Calcular hash del origen

    source_hash="$(get_hash "$source")" || {
        echo -e "${ERROR} No se pudo calcular el hash del origen."
        return 1
    }

    # Crear directorio padre

    if ! mkdir -p -- "$(dirname "$destination")"; then
        echo -e "${ERROR} No se pudo crear el directorio de destino."
        return 1
    fi

    # Comprobar si el destino existe

    if [[ -e "$destination" || -L "$destination" ]]; then

        destination_hash="$(get_hash "$destination")" || {
            echo -e "${ERROR} No se pudo calcular el hash del destino."
            return 1
        }

        # Comparar hashes

        if [[ "$source_hash" == "$destination_hash" ]]; then

            echo -e "${OK} Contenido idéntico. No se necesitan cambios."
            return 0
        fi

        echo -e "${WARN} Se han detectado diferencias."

        # Crear backup con fecha y hora

        backup="${destination}.backup.$(date +%Y%m%d-%H%M%S).$$"

        if ! cp -a -- "$destination" "$backup"; then
            echo -e "${ERROR} No se pudo crear el backup."
            return 1
        fi

        echo -e "${OK} Backup creado: $backup"

    fi

    # Preparar instalación temporal

    temp="${destination}.install.$$"

    rm -rf -- "$temp"

    if ! cp -a -- "$source" "$temp"; then
        echo -e "${ERROR} No se pudo preparar la instalación."
        rm -rf -- "$temp"
        return 1
    fi

    # Asignar propietario

    if ! chown -R -- "$owner:$group" "$temp"; then
        echo -e "${ERROR} No se pudieron establecer los permisos."
        rm -rf -- "$temp"
        return 1
    fi

    # Reemplazar destino

    if [[ -e "$destination" || -L "$destination" ]]; then
        if ! rm -rf -- "$destination"; then
            echo -e "${ERROR} No se pudo retirar el destino anterior."
            rm -rf -- "$temp"
            return 1
        fi
    fi

    if ! mv -- "$temp" "$destination"; then
        echo -e "${ERROR} No se pudo instalar la configuración."

        # Intentar restaurar backup

        if [[ -e "$backup" || -L "$backup" ]]; then
            cp -a -- "$backup" "$destination"
            echo -e "${WARN} Se ha intentado restaurar el backup."
        fi

        rm -rf -- "$temp"
        return 1
    fi

    # Verificación final

    destination_hash="$(get_hash "$destination")" || return 1

    if [[ "$source_hash" == "$destination_hash" ]]; then
        echo -e "${OK} Instalación verificada correctamente."
        return 0
    fi

    echo -e "${ERROR} El hash final no coincide con el origen."
    return 1
}

# ============================================================
# 10. OH MY ZSH
# ============================================================

check_ohmyzsh() {

    local ohmyzsh_dir="$target_home/.oh-my-zsh"
    local installer

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Comprobando Oh My Zsh:\n"

    if [[ -f "$ohmyzsh_dir/oh-my-zsh.sh" ]]; then
        echo -e "${OK} Oh My Zsh ya está instalado."
        return 0
    fi

    echo -e "${INFO} Oh My Zsh no detectado."
    echo -e "${CAT} Iniciando instalación..."

    installer="$(
        curl -fsSL \
        https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh
    )" || {
        echo -e "${ERROR} No se pudo descargar el instalador."
        return 1
    }

    if ! printf '%s\n' "$installer" |
        runuser -u "$target_user" -- env \
            HOME="$target_home" \
            RUNZSH=no \
            CHSH=no \
            KEEP_ZSHRC=yes \
            sh; then

        echo -e "${ERROR} Falló la instalación de Oh My Zsh."
        return 1
    fi

    if [[ -f "$ohmyzsh_dir/oh-my-zsh.sh" ]]; then
        echo -e "${OK} Oh My Zsh instalado correctamente."
    else
        echo -e "${ERROR} No se encontró la instalación."
        return 1
    fi
}

# ============================================================
# 11. CONFIGURACIONES DE ~/.CONFIG
# ============================================================

install_configs() {

    local CONFIG_SOURCE="$SCRIPT_DIR/conf/config"
    local CONFIG_DEST="$target_home/.config"

    local configs=(
        alacritty
        gtk-3.0
        i3
        polybar
        rofi
        vim
    )

    local config
    local errors=0

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Instalando configuraciones:\n"

    mkdir -p "$CONFIG_DEST" || return 1

    for config in "${configs[@]}"; do

        local source_dir="$CONFIG_SOURCE/$config"
        local dest_dir="$CONFIG_DEST/$config"

        echo -e "\n${CAT} Configuración: $config"

        if ! sync_path "$source_dir" "$dest_dir" \
            "$target_user" "$TARGET_GROUP"; then

            ((errors++))
        fi

    done

    if (( errors > 0 )); then
        echo -e "${ERROR} Se produjeron errores en las configuraciones."
        return 1
    fi

    echo -e "\n${OK} Configuraciones instaladas correctamente."
}

# ============================================================
# 12. FUENTES
# ============================================================

install_fonts() {

    local source="$SCRIPT_DIR/conf/fonts/HackNerdFont"
    local destination="/usr/share/fonts/HackNerdFont"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Instalando fuentes:\n"

    sync_path "$source" "$destination" root root || return 1

    if fc-cache -f; then
        echo -e "${OK} Caché de fuentes actualizada."
    else
        echo -e "${ERROR} No se pudo actualizar la caché."
        return 1
    fi
}

# ============================================================
# 13. LIGHTDM
# ============================================================

install_lightdm() {

    local source="$SCRIPT_DIR/conf/etc/lightdm"
    local destination="/etc/lightdm"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Instalando LightDM:\n"

    sync_path "$source" "$destination" root root
}

# ============================================================
# 14. POWERLEVEL10K
# ============================================================

check_powerlevel10k() {

    local theme_dir="$target_home/.oh-my-zsh/custom/themes/powerlevel10k"
    local local_source="$SCRIPT_DIR/conf/powerlevel10k"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Comprobando Powerlevel10k:\n"

    if [[ ! -f "$target_home/.oh-my-zsh/oh-my-zsh.sh" ]]; then
        echo -e "${ERROR} Oh My Zsh no está instalado."
        return 1
    fi

    mkdir -p "$(dirname "$theme_dir")" || return 1

    # Preferir la copia incluida en el proyecto

    if [[ -d "$local_source" ]]; then

        sync_path "$local_source" "$theme_dir" \
            "$target_user" "$TARGET_GROUP" || return 1

    # Si no existe, descargar desde GitHub

    elif [[ ! -d "$theme_dir" ]]; then

        echo -e "${NOTE} Powerlevel10k no detectado."
        echo -e "${CAT} Clonando repositorio..."

        if ! runuser -u "$target_user" -- git clone \
            --depth=1 \
            https://github.com/romkatv/powerlevel10k.git \
            "$theme_dir"; then

            echo -e "${ERROR} No se pudo instalar Powerlevel10k."
            return 1
        fi

    else
        echo -e "${OK} Powerlevel10k ya está instalado."
    fi

    if [[ -f "$theme_dir/powerlevel10k.zsh-theme" ]]; then
        echo -e "${OK} Tema Powerlevel10k disponible."
    else
        echo -e "${ERROR} No se encuentra el archivo del tema."
        return 1
    fi
}

# ============================================================
# 15. CONFIGURACIONES DE ROOT
# ============================================================

install_root_configs() {

    local CONFIG_SOURCE="$SCRIPT_DIR/conf/root"
    local errors=0

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Configuraciones de root:\n"

    local source_main="$CONFIG_SOURCE/vimrc"
    local dest_main="/root/.vimrc"

    local source_vim="$CONFIG_SOURCE/vim/vimrc"
    local dest_vim="/root/.vim/vimrc"

    if [[ -f "$source_main" ]]; then
        sync_path "$source_main" "$dest_main" root root || ((errors++))
    else
        echo -e "${WARN} No existe $source_main"
    fi

    if [[ -f "$source_vim" ]]; then
        sync_path "$source_vim" "$dest_vim" root root || ((errors++))
    else
        echo -e "${WARN} No existe $source_vim"
    fi

    (( errors == 0 )) || return 1

    echo -e "${OK} Configuraciones de root finalizadas."
}

# ============================================================
# 16. TEMA GTK
# ============================================================

install_gtk_theme() {

    local source="$SCRIPT_DIR/conf/usr/themes/Kali-Arch-Blue"
    local destination="/usr/share/themes/Kali-Arch-Blue"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Instalando tema GTK:\n"

    sync_path "$source" "$destination" root root
}

# ============================================================
# 17. WALLPAPER
# ============================================================

install_wallpaper() {

    local source="$SCRIPT_DIR/conf/wallpaper/cyber_city.png"
    local destination="$target_home/Images/cyber_city.png"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Instalando wallpaper:\n"

    sync_path "$source" "$destination" \
        "$target_user" "$TARGET_GROUP"
}

# ============================================================
# 18. ZSHRC
# ============================================================

install_zsh_configs() {

    local source="$SCRIPT_DIR/conf/zsh"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Instalando configuración Zsh:\n"

    sync_path "$source/.zshrc" \
        "$target_home/.zshrc" \
        "$target_user" "$TARGET_GROUP" || return 1

    sync_path "$source/.p10k.zsh" \
        "$target_home/.p10k.zsh" \
        "$target_user" "$TARGET_GROUP" || return 1

    echo -e "${OK} Configuración Zsh instalada."
}

# ============================================================
# 19. EJECUCIÓN PRINCIPAL
# ============================================================

main() {

    show_banner

    package || return 1

    check_folders || return 1

    install_packages || return 1

    check_ohmyzsh || return 1

    install_configs || return 1

    install_fonts || return 1

    install_lightdm || return 1

    install_zsh_configs || return 1

    check_powerlevel10k || return 1

    install_root_configs || return 1

    install_gtk_theme || return 1

    install_wallpaper || return 1

    echo ""
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo -e "${OK} AutoI3-KaliStyle instalado correctamente."
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo ""

    echo -e "${INFO} Usuario configurado: $target_user"
    echo -e "${INFO} Directorio personal: $target_home"
    echo ""
    echo -e "${NOTE} Reinicia la sesión para aplicar los cambios."
}

# ============================================================
# 20. INICIO
# ============================================================

main "$@"
