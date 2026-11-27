#!/bin/bash

# Directorio absoluto donde se encuentra el script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

clear

# Mensages de errores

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

# Verificar si eres root

if [[ $EUID -ne 0 ]]; then
    echo -e "\n$ERROR El script ${WARNING}SOLO${RESET} se puede ejecutar en modo root!! "
    echo -e "$NOTE Usa: sudo <file.sh>\n"
    exit 1
fi

# Traps


# Creación de las funciones 

function show_banner {

    # Detectar que sistema y versión es
    clear

    # Colors
    local BLUE='\033[1;34m'
    local CYAN='\033[1;36m'
    local WHITE='\033[1;37m'
    local GRAY='\033[0;37m'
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
    echo -e "  ${CYAN}[ STATUS ]${RESET}  ${GREEN}READY TO DEPLOY${RESET}"

    echo ""

    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
    echo ""
    
}

function package {

    # Actualizar e instalar dependencias
    read -p "${BLUE}${BLACK}[+]${RESET} Deseas actualizar los paquetes (Y/n)? " update
    
    case $update in
        y|Y)
            echo "Iniciando actualización..."
            pacman -Syu --noconfirm >/dev/null 2>&1
            ;;
        n|N)
            echo "Omitiendo actualización..."
            ;;
        *)
            echo "Respuesta no válida."
            ;;
        esac

    clear

}

# Variables 
# Obtener el usuario que ejecutó el script
target_user="${SUDO_USER:-root}"
target_home=$(getent passwd "$target_user" | cut -d: -f6)

function check_folders() {

    # Obtener el usuario que ejecutó el script
    local target_user="${SUDO_USER:-root}"
    local target_home

    echo -e "${MAGENTA}${BLACK}[*]${RESET} Revisando los directorios:\n"

    target_home=$(getent passwd "$target_user" | cut -d: -f6)

    # Comprobar que hemos encontrado su HOME
    if [[ -z "$target_home" ]]; then
        echo -e "${ERROR} No se pudo detectar el directorio personal."
        return 1
    fi

    # Directorios que queremos comprobar
    local dirs=(
        "$target_home/Desktop"
        "$target_home/Documents"
        "$target_home/Downloads"
        "$target_home/Images"
    )

    # Comprobar y crear directorios
    for dir in "${dirs[@]}"; do

        if [[ -d "$dir" ]]; then
            echo -e "${OK} El directorio existe: $dir"

        else
            echo -e "${ERROR} No existe el directorio: $dir"
            echo -e "${CAT} Creando el directorio: $dir"

            if mkdir -p "$dir"; then
                chown "$target_user:$(id -gn "$target_user")" "$dir"
                echo -e "${OK} Directorio creado correctamente: $dir"
            else
                echo -e "${ERROR} No se pudo crear: $dir"
            fi
        fi

    done

}

function check_apps {

    # Revisar paquetes si están instalados, en caso de que NO se instala automáticamente

    if pacman -Qq | grep -qw '^pulseaudio$'; then
        echo "$ERROR PulseAudio está detectado y instalado."
        exit 1
    fi

    echo -e "\n${BLACK}${MAGENTA}[*]${RESET} Instalando las dependecias necesarias:\n"

    if pacman -Q base-devel &> /dev/null; then
        echo "${OK} ${BLACK}base-devel${RESET} Ya está instalado."
    else
        echo "$NOTE Instalando base-devel.........."

        if pacman -S --noconfirm base-devel &> /dev/null; then
            echo "${OK} ${BLACK}base-devel${RESET} ha sido instalado correctamente." 
        else
            echo "$ERROR base-devel No se ha podía encontrar la instalación."  
            echo "$ACTION Por favor instala base-devel manual mente antes de volver a ejecutar el script... Saliendo" 
            exit 1
        fi
    fi

    if pacman -Q alacritty &> /dev/null; then
        echo "${OK} ${BLACK}alacritty${RESET} Ya está instalado."
    else
        echo "$NOTE Instalando alacritty.........."

        if sudo pacman -S --noconfirm alacritty &> /dev/null; then
            echo "${OK} ${BLACK}alacritty${RESET} ha sido instalado correctamente." 
        else
            echo "$ERROR alacritty No se ha podía encontrar la instalación."  
            echo "$ACTION Por favor instala alacritty manual mente antes de volver a ejecutar el script... Saliendo" 
            exit 1
        fi
    fi

    if pacman -Q gtk3 &> /dev/null; then
        echo "${OK} ${BLACK}gtk3${RESET} Ya está instalado."
    else
        echo "$NOTE Instalando gtk3.........."

        if sudo pacman -S --noconfirm gtk3 &> /dev/null; then
            echo "${OK} ${BLACK}gtk3${RESET} ha sido instalado correctamente." 
        else
            echo "$ERROR gtk3 No se ha podía encontrar la instalación."  
            echo "$ACTION Por favor instala gtk3 manual mente antes de volver a ejecutar el script... Saliendo" 
            exit 1
        fi
    fi

    if pacman -Q rofi &> /dev/null; then
        echo "${OK} ${BLACK}rofi${RESET} Ya está instalado."
    else
        echo "$NOTE Instalando rofi.........."

        if sudo pacman -S --noconfirm rofi &> /dev/null; then
            echo "${OK} ${BLACK}rofi${RESET} ha sido instalado correctamente." 
        else
            echo "$ERROR rofi No se ha podía encontrar la instalación."  
            echo "$ACTION Por favor instala rofi manual mente antes de volver a ejecutar el script... Saliendo" 
            exit 1
        fi
    fi

    if pacman -Q lightdm &> /dev/null; then
        echo "${OK} ${BLACK}lightdm${RESET} Ya está instalado."
    else
        echo "$NOTE Instalando lightdm.........."

        if sudo pacman -S --noconfirm lightdm &> /dev/null; then
            echo "${OK} ${BLACK}lightdm${RESET} ha sido instalado correctamente." 
        else
            echo "$ERROR lightdm No se ha podía encontrar la instalación."  
            echo "$ACTION Por favor instala lightdm manual mente antes de volver a ejecutar el script... Saliendo" 
            exit 1
        fi
    fi

    if pacman -Q ttf-hack-nerd &> /dev/null; then
        echo "${OK} ${BLACK}ttf-hack-nerd${RESET} Ya está instalado."
    else
        echo "$NOTE Instalando ttf-hack-nerd.........."

        if sudo pacman -S --noconfirm ttf-hack-nerd &> /dev/null; then
            echo "${OK} ${BLACK}ttf-hack-nerd${RESET} ha sido instalado correctamente." 
        else
            echo "$ERROR ttf-hack-nerd No se ha podía encontrar la instalación."  
            echo "$ACTION Por favor instala ttf-hack-nerd manual mente antes de volver a ejecutar el script... Saliendo" 
            exit 1
        fi
    fi

    if pacman -Q zsh &> /dev/null; then
        echo "${OK} ${BLACK}zsh${RESET} Ya está instalado."
    else
        echo "$NOTE Instalando ttf-hack-nerd.........."

        if sudo pacman -S --noconfirm zsh; then
            echo "${OK} ${BLACK}zsh${RESET} ha sido instalado correctamente." 
        else
            echo "$ERROR zsh No se ha podía encontrar la instalación."  
            echo -e "$CAT Por favor instala zsh mente antes de volver a ejecutar el script... Saliendo" 
            exit 1
        fi
    fi

    if [[ -d "$target_home/.oh-my-zsh/custom/themes/powerlevel10k/" ]]; then
        echo "${OK} ${BLACK}Powerlevel10k${RESET} Ya está instalado"
    elif grep -i "powerlevel10k" "$target_home/.zshrc" 2>/dev/null; then
        echo "Powerlevel10k configurado, pero comprueba su instalación"
    else
        echo -e "$INFO ${BLACK}Oh-my-zsh${RESET} no detectado"
        echo -e "$CAT Iniciando instalación de Oh-my-zsh"
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    fi

    if [[ -d "$target_home/powerlevel10k" ]]; then
        echo -e "${OK} ${BLACK}oh-my-zsh${RESET} Ya está instalado\n"
        echo "${NOTE} Oh-my-zsh configurado, pero comprueba su instalación"
    else
        echo -e "\n$INFO ${BLACK}PowerLevel10k${RESET} no detectado"
        echo -e "$CAT Iniciando instalación de Powerlevel10k"
        git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/powerlevel10k
        echo 'source ~/powerlevel10k/powerlevel10k.zsh-theme' >>~/.zshrc
    fi

}

function install_configs() {

    local CONFIG_SOURCE="$SCRIPT_DIR/conf/config"
    local CONFIG_DEST="$TARGET_HOME/.config"

    local configs=(
        alacritty
        gtk-3.0
        i3
        polybar
        rofi
        vim
    )

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Instalando configuraciones:\n"

    mkdir -p "$CONFIG_DEST"

    for config in "${configs[@]}"; do

        local SOURCE_DIR="$CONFIG_SOURCE/$config"
        local DEST_DIR="$CONFIG_DEST/$config"

        if [[ -d "$DEST_DIR" ]]; then
            echo -e "${WARN} Ya existe la configuración de ${BLACK}${config}${RESET}."
            echo -e "${NOTE} Omitiendo...\n"
            continue
        fi

        echo -e "${ACTION} Instalando ${config}..."

        if cp -a "$SOURCE_DIR" "$CONFIG_DEST/"; then
            chown -R "$target_user:$(id -gn "$target_user")" "$DEST_DIR"
            echo -e "${OK} Configuración de ${config} instalada."
        else
            echo -e "${ERROR} Error al instalar ${config}."
        fi

    done

}

function install_fonts() {
    local CONFIG_SOURCE="$SCRIPT_DIR/conf/fonts"
    local CONFIG_DEST="/usr/share/fonts"
    local installed=0
    local errors=0

    local configs=(
        HackNerdFont
    )

    echo -e "${MAGENTA}${BLACK}[*]${RESET} Instalando fuentes:\n"

    if [[ $EUID -ne 0 ]]; then
        echo -e "${ERROR} Esta función necesita permisos de root."
        return 1
    fi

    for config in "${configs[@]}"; do
        local SOURCE_DIR="$CONFIG_SOURCE/$config"
        local DEST_DIR="$CONFIG_DEST/$config"

        echo -e "${CAT} Instalando ${config}..."

        if [[ ! -d "$SOURCE_DIR" ]]; then
            echo -e "${ERROR} No se encuentra: $SOURCE_DIR"
            ((errors++))
            continue
        fi

        if [[ -e "$DEST_DIR" || -L "$DEST_DIR" ]]; then
            echo -e "${WARN} Ya existe ${config}."
            echo -e "${NOTE} Omitiendo...\n"
            continue
        fi

        if cp -a -- "$SOURCE_DIR" "$DEST_DIR"; then
            chown -R root:root "$DEST_DIR"
            echo -e "${OK} Fuente ${config} instalada."
            ((installed++))
        else
            echo -e "${ERROR} Error al instalar ${config}."
            ((errors++))
        fi
    done

    if (( installed > 0 )); then
        if fc-cache -f; then
            echo -e "${OK} Caché de fuentes actualizada."
        else
            echo -e "${ERROR} No se pudo actualizar la caché."
            ((errors++))
        fi
    fi

    return $(( errors > 0 ))
}

function install_lightdm() {
    local CONFIG_SOURCE="$SCRIPT_DIR/conf/etc"
    local CONFIG_DEST="/etc"
    local SOURCE_DIR="$CONFIG_SOURCE/lightdm"
    local DEST_DIR="$CONFIG_DEST/lightdm"

    echo -e "${MAGENTA}${BLACK}[*]${RESET} Instalando configuración de LightDM:\n"

    if [[ $EUID -ne 0 ]]; then
        echo -e "${ERROR} Esta función necesita permisos de root."
        return 1
    fi

    if [[ ! -d "$SOURCE_DIR" ]]; then
        echo -e "${ERROR} No se encuentra: $SOURCE_DIR"
        return 1
    fi

    if [[ -e "$DEST_DIR" || -L "$DEST_DIR" ]]; then
        echo -e "${WARN} La configuración de LightDM ya existe."
        echo -e "${NOTE} Omitiendo...\n"
        return 0
    fi

    echo -e "${ACTION} Instalando LightDM..."

    if cp -a -- "$SOURCE_DIR" "$DEST_DIR"; then
        chown -R root:root "$DEST_DIR"
        echo -e "${OK} Configuración de LightDM instalada."
        return 0
    else
        echo -e "${ERROR} Error al instalar LightDM."
        return 1
    fi
}
function install_powerlevel10k() {
    local USER_HOME
    local P10K_SOURCE="$SCRIPT_DIR/conf/powerlevel10k"
    local P10K_DEST
    local P10K_CONFIG

    echo -e "${MAGENTA}${BLACK}[*]${RESET} Comprobando Powerlevel10k...\n"

    USER_HOME="$(getent passwd "$target_user" | cut -d: -f6)"

    if [[ -z "$USER_HOME" || ! -d "$USER_HOME" ]]; then
        echo -e "${ERROR} No se pudo obtener el HOME de $target_user."
        return 1
    fi

    local P10K_PATHS=(
        "$USER_HOME/powerlevel10k/powerlevel10k.zsh-theme"
        "$USER_HOME/.oh-my-zsh/custom/themes/powerlevel10k/powerlevel10k.zsh-theme"
    )

    P10K_CONFIG="$USER_HOME/.p10k.zsh"

    # Comprobar las instalaciones existentes
    for theme in "${P10K_PATHS[@]}"; do
        if [[ -f "$theme" ]]; then
            echo -e "${OK} Powerlevel10k ya está instalado."
            echo -e "${NOTE} Se conserva la instalación existente.\n"
            return 0
        fi
    done

    # Comprobar origen
    if [[ ! -f "$P10K_SOURCE/powerlevel10k.zsh-theme" ]]; then
        echo -e "${ERROR} No se encuentra el repositorio de Powerlevel10k."
        return 1
    fi

    # Instalar en Oh My Zsh si no existe
    P10K_DEST="$USER_HOME/.oh-my-zsh/custom/themes/powerlevel10k"

    if [[ -e "$P10K_DEST" || -L "$P10K_DEST" ]]; then
        echo -e "${WARN} El destino ya existe, aunque no se ha encontrado el tema."
        echo -e "${NOTE} No se sobrescribirá.\n"
        return 0
    fi

    echo -e "${ACTION} Instalando Powerlevel10k..."

    if cp -a -- "$P10K_SOURCE" "$P10K_DEST"; then
        chown -R "$target_user:$(id -gn "$target_user")" "$P10K_DEST"
        echo -e "${OK} Powerlevel10k instalado."

        if [[ -f "$P10K_CONFIG" ]]; then
            echo -e "${OK} Configuración personalizada conservada."
        else
            echo -e "${WARN} No existe .p10k.zsh."
            echo -e "${NOTE} No se generará ninguna configuración automáticamente."
        fi
    else
        echo -e "${ERROR} Error al instalar Powerlevel10k."
        return 1
    fi
}

function install_root_configs() {
    local CONFIG_SOURCE="$SCRIPT_DIR/conf/root"
    local errors=0

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Comprobando configuraciones de root...\n"

    if [[ $EUID -ne 0 ]]; then
        echo -e "${ERROR} Esta función necesita permisos de root."
        return 1
    fi

    if [[ ! -d "$CONFIG_SOURCE" ]]; then
        echo -e "${ERROR} No existe $CONFIG_SOURCE"
        return 1
    fi

    # =========================
    # Vim principal de root
    # =========================

    local SOURCE_MAIN="$CONFIG_SOURCE/vimrc"
    local DEST_MAIN="/root/.vimrc"

    if [[ -f "$SOURCE_MAIN" ]]; then

        if [[ -e "$DEST_MAIN" || -L "$DEST_MAIN" ]]; then
            echo -e "${WARN} /root/.vimrc ya existe."
            echo -e "${NOTE} Omitiendo...\n"
        else
            if cp -- "$SOURCE_MAIN" "$DEST_MAIN"; then
                chown root:root "$DEST_MAIN"
                echo -e "${OK} /root/.vimrc instalado."
            else
                echo -e "${ERROR} Error instalando /root/.vimrc."
                errors=$((errors + 1))
            fi
        fi
    else
        echo -e "${WARN} No existe $SOURCE_MAIN"
    fi

    # =========================
    # Vim alternativo de root
    # =========================

    local SOURCE_VIM="$CONFIG_SOURCE/vim/vimrc"
    local DEST_VIM="/root/.vim/vimrc"

    if [[ -f "$SOURCE_VIM" ]]; then

        if [[ -e "$DEST_VIM" || -L "$DEST_VIM" ]]; then
            echo -e "${WARN} /root/.vim/vimrc ya existe."
            echo -e "${NOTE} Omitiendo...\n"
        else
            if mkdir -p /root/.vim &&
               cp -- "$SOURCE_VIM" "$DEST_VIM"; then

                chown root:root "$DEST_VIM"
                echo -e "${OK} /root/.vim/vimrc instalado."
            else
                echo -e "${ERROR} Error instalando /root/.vim/vimrc."
                errors=$((errors + 1))
            fi
        fi
    else
        echo -e "${WARN} No existe $SOURCE_VIM"
    fi

    if (( errors > 0 )); then
        echo -e "\n${ERROR} Se produjeron errores al instalar Vim de root."
        return 1
    fi

    echo -e "${OK} Comprobación de configuraciones de root finalizada."
    return 0
}

function install_gtk_theme() {
    local CONFIG_SOURCE="$SCRIPT_DIR/conf/usr/themes"
    local CONFIG_DEST="/usr/share/themes"
    local THEME="Kali-Arch-Blue"

    local SOURCE_DIR="$CONFIG_SOURCE/$THEME"
    local DEST_DIR="$CONFIG_DEST/$THEME"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Comprobando tema GTK...\n"

    if [[ $EUID -ne 0 ]]; then
        echo -e "${ERROR} Esta función necesita permisos de root."
        return 1
    fi

    if [[ ! -d "$SOURCE_DIR" ]]; then
        echo -e "${ERROR} No se encuentra el tema: $SOURCE_DIR"
        return 1
    fi

    if [[ -e "$DEST_DIR" || -L "$DEST_DIR" ]]; then
        echo -e "${WARN} El tema ${THEME} ya existe."
        echo -e "${NOTE} Omitiendo para conservar la configuración actual.\n"
        return 0
    fi

    echo -e "${ACTION} Instalando ${THEME}..."

    if cp -a -- "$SOURCE_DIR" "$DEST_DIR"; then
        chown -R root:root "$DEST_DIR"
        echo -e "${OK} Tema ${THEME} instalado correctamente."
        return 0
    else
        echo -e "${ERROR} Error al instalar ${THEME}."
        return 1
    fi
}

function install_wallpaper() {
    local USER_HOME
    USER_HOME="$(getent passwd "$target_user" | cut -d: -f6)"

    local SOURCE="$SCRIPT_DIR/conf/wallpaper/cyber_city.png"
    local DEST_DIR="$USER_HOME/Images"
    local DEST="$DEST_DIR/cyber_city.png"

    echo -e "${MAGENTA}${BLACK}[*]${RESET} Comprobando wallpaper...\n"

    if [[ ! -f "$SOURCE" ]]; then
        echo -e "${ERROR} No se encuentra el wallpaper: $SOURCE"
        return 1
    fi

    if [[ -e "$DEST" || -L "$DEST" ]]; then
        echo -e "${WARN} El wallpaper ya existe: $DEST"
        echo -e "${NOTE} Omitiendo para conservar el archivo actual.\n"
        return 0
    fi

    mkdir -p "$DEST_DIR"

    if cp -a -- "$SOURCE" "$DEST"; then
        chown "$target_user:$(id -gn "$target_user")" "$DEST"
        echo -e "${OK} Wallpaper instalado correctamente."
        return 0
    else
        echo -e "${ERROR} No se pudo instalar el wallpaper."
        return 1
    fi
}

function install_zshrc() {
    local SOURCE="$SCRIPT_DIR/conf/.zshrc"
    local USER_HOME
    USER_HOME="$(getent passwd "$target_user" | cut -d: -f6)"
    local DEST="$USER_HOME/.zshrc"

    echo -e "\n${MAGENTA}${BLACK}[*]${RESET} Comprobando .zshrc...\n"

    if [[ ! -f "$SOURCE" ]]; then
        echo -e "${ERROR} No se encuentra: $SOURCE"
        return 1
    fi

    if [[ -e "$DEST" || -L "$DEST" ]]; then
        echo -e "${WARN} .zshrc ya existe."
        echo -e "${NOTE} Omitiendo para conservar la configuración actual.\n"
        return 0
    fi

    if cp -a -- "$SOURCE" "$DEST"; then
        chown "$target_user:$(id -gn "$target_user")" "$DEST"
        echo -e "${OK} .zshrc instalado correctamente."
        return 0
    else
        echo -e "${ERROR} No se pudo instalar .zshrc."
        return 1
    fi
}

show_banner
package
check_folders
check_apps
install_configs
install_fonts
install_lightdm
install_powerlevel10k
install_root_configs
install_gtk_theme
install_wallpaper
install_zshrc