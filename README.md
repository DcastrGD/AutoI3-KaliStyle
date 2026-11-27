<p align="center">
  <img src="https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white" alt="Arch Linux"/>
  <img src="https://img.shields.io/badge/i3wm-367BF0?style=for-the-badge&logo=i3&logoColor=white" alt="i3wm"/>
  <img src="https://img.shields.io/badge/Shell_Script-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white" alt="Bash"/>
  <img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge" alt="License"/>
</p>

<h1 align="center">
  <br>
  🔷 AutoI3 — Kali Style
  <br>
</h1>

<h4 align="center">Entorno <b>i3wm</b> con estética Kali Linux para Arch Linux — instalación completamente automatizada.</h4>

<p align="center">
  <a href="#-capturas">Capturas</a> •
  <a href="#-características">Características</a> •
  <a href="#️-stack-de-software">Stack</a> •
  <a href="#-requisitos">Requisitos</a> •
  <a href="#-instalación">Instalación</a> •
  <a href="#️-atajos-de-teclado">Atajos</a> •
  <a href="#-estructura-del-proyecto">Estructura</a> •
  <a href="#-personalización">Personalización</a> •
  <a href="#-créditos">Créditos</a>
</p>

<p align="center">
  <a href="README.md">🇪🇸 Español</a> •
  <a href="README-EN.md">🇬🇧 English</a>
</p>

---

## 📸 Capturas

### Escritorio
> Polybar + wallpaper cyberpunk + i3 con gaps
<p align="center">
  <img src="Img/desktop.png" alt="Desktop" width="90%"/>
</p>

### Lanzador de Aplicaciones (Rofi)
> Tema Kali Dark Blue con bordes redondeados y búsqueda fuzzy
<p align="center">
  <img src="Img/rofi.png" alt="Rofi Launcher" width="90%"/>
</p>

### Terminal (Alacritty + Zsh)
> Powerlevel10k con lsd, bat y fastfetch
<p align="center">
  <img src="Img/terminal.png" alt="Terminal" width="90%"/>
</p>

### Terminal — Programas y Ranger
> Tiling con terminal, ranger y vim en acción
<p align="center">
  <img src="Img/terminal_programs.png" alt="Terminal Programs" width="90%"/>
</p>

### Terminal Root
> Prompt personalizado para root con colores diferenciados
<p align="center">
  <img src="Img/root_terminal.png" alt="Root Terminal" width="90%"/>
</p>

### Pantalla de Login (LightDM)
> Greeter GTK personalizado con logo de Arch Linux
<p align="center">
  <img src="Img/login.png" alt="Login Screen" width="90%"/>
</p>

### Pantalla de Bloqueo (i3lock)
> Lock screen con reloj, fecha y branding "ARCH LINUX"
<p align="center">
  <img src="Img/login_safe.png" alt="Lock Screen" width="90%"/>
</p>

---

## ✨ Características

- 🎨 **Paleta de colores Kali Linux** unificada en todo el entorno (`#252E35`, `#367BF0`, `#49AEE6`)
- 🪟 **i3wm con gaps** — bordes mínimos de 2px con colores azul/cyan para ventanas activas
- 📊 **Polybar** completo con módulos: CPU, RAM, temperatura, red, audio, batería y reloj
- 🚀 **Rofi** como lanzador con tema dark-blue, iconos Papirus-Dark y búsqueda fuzzy
- 💻 **Alacritty** como terminal con transparencia, cursor beam animado y paleta Kali completa
- 🐚 **Zsh + Powerlevel10k** con syntax highlighting, autosuggestions y aliases (`ls → lsd`, `cat → bat`)
- 🔒 **i3lock** personalizado con reloj circular, fecha e indicador "ARCH LINUX"
- 🔐 **LightDM** con greeter GTK personalizado y logo de Arch
- 🎭 **Tema GTK** `Kali-Arch-Blue` con iconos Papirus-Dark y cursor Breeze
- ✍️ **Vim** configurado con números de línea, indentación inteligente y colores transparentes
- ⏱️ **Bloqueo automático** tras 5 minutos de inactividad
- 📦 **Instalación en un solo comando** — el script se encarga de todo

---

## 🛠️ Stack de Software

| Componente | Software | Versión |
|:--|:--|:--|
| **Window Manager** | i3wm | 4.25+ |
| **Barra de estado** | Polybar | — |
| **Lanzador** | Rofi | — |
| **Terminal** | Alacritty | 0.17+ |
| **Shell** | Zsh + Oh My Zsh | 5.9+ |
| **Prompt** | Powerlevel10k | — |
| **Fuente** | Hack Nerd Font | — |
| **Display Manager** | LightDM + GTK Greeter | — |
| **Lock Screen** | i3lock-color | — |
| **Tema GTK** | Kali-Arch-Blue | Custom |
| **Iconos** | Papirus-Dark | — |
| **Cursor** | Breeze (24px) | — |
| **Wallpaper** | Cyber City (feh) | — |

---

## 📋 Requisitos

- **Arch Linux** (instalación base con `pacman`)
- Conexión a internet (para instalar paquetes y Oh My Zsh)
- Ejecutar como **root** (`sudo`)

> [!IMPORTANT]
> El script **no es compatible con PulseAudio**. Si lo tienes instalado, el script se detendrá. Se recomienda usar **PipeWire** como servidor de audio.

---

## 🚀 Instalación

### 1. Clonar el repositorio

```bash
git clone https://github.com/tu-usuario/AutoI3-KaliStyle.git
cd AutoI3-KaliStyle
```

### 2. Dar permisos de ejecución

```bash
chmod +x AutoInstall.sh
```

### 3. Ejecutar como root

```bash
sudo ./AutoInstall.sh
```

El script realizará automáticamente:

1. ✅ Actualización de paquetes del sistema (opcional)
2. ✅ Creación de directorios (`Desktop`, `Documents`, `Downloads`, `Images`)
3. ✅ Instalación de dependencias (`alacritty`, `gtk3`, `rofi`, `lightdm`, `ttf-hack-nerd`, `zsh`)
4. ✅ Instalación de **Oh My Zsh** y **Powerlevel10k**
5. ✅ Copia de configuraciones (i3, Polybar, Rofi, Alacritty, Vim, GTK)
6. ✅ Instalación de fuentes Hack Nerd Font
7. ✅ Configuración de LightDM
8. ✅ Configuración de root (Vim + prompt)
9. ✅ Instalación del tema GTK `Kali-Arch-Blue`
10. ✅ Instalación del wallpaper

> [!NOTE]
> El script **no sobrescribe** configuraciones existentes. Si ya tienes una configuración para algún componente, será omitida.

---

## ⌨️ Atajos de Teclado

### General

| Atajo | Acción |
|:--|:--|
| `Super + Return` | Abrir terminal (Alacritty) |
| `Super + D` | Lanzador de aplicaciones (Rofi) |
| `Super + Tab` | Cambiar entre ventanas (Rofi) |
| `Super + Shift + Q` | Cerrar ventana activa |
| `Super + F` | Pantalla completa |
| `Super + Shift + E` | Salir de i3 |
| `Super + Shift + R` | Reiniciar i3 |
| `Super + Shift + C` | Recargar configuración |

### Navegación

| Atajo | Acción |
|:--|:--|
| `Super + ←↓↑→` | Cambiar foco entre ventanas |
| `Super + Shift + ←↓↑→` | Mover ventana |
| `Super + H` | Split horizontal |
| `Super + V` | Split vertical |
| `Super + 1-0` | Cambiar workspace |
| `Super + Shift + 1-0` | Mover ventana a workspace |

### Layouts

| Atajo | Acción |
|:--|:--|
| `Super + S` | Layout stacking |
| `Super + W` | Layout tabbed |
| `Super + E` | Layout toggle split |
| `Super + Shift + Space` | Toggle floating |
| `Super + R` | Modo resize |

---

## 📁 Estructura del Proyecto

```
AutoI3-KaliStyle/
├── 📜 AutoInstall.sh          # Script de instalación principal
├── 📄 README.md
├── 🖼️ Img/                    # Capturas de pantalla
│   ├── desktop.png
│   ├── login.png
│   ├── login_safe.png
│   ├── rofi.png
│   ├── root_terminal.png
│   ├── terminal.png
│   └── terminal_programs.png
└── ⚙️ conf/                   # Archivos de configuración
    ├── .zshrc                  # Configuración de Zsh
    ├── config/
    │   ├── alacritty/          # Tema y config de Alacritty
    │   ├── gtk-3.0/            # Tema GTK (Papirus-Dark, Breeze)
    │   ├── i3/                 # Config de i3 + lock.sh
    │   ├── polybar/            # Polybar Kali theme + launcher
    │   ├── rofi/               # Tema dark-blue para Rofi
    │   └── vim/                # Configuración de Vim
    ├── etc/
    │   └── lightdm/            # Configuración de LightDM
    ├── fonts/
    │   └── HackNerdFont/       # Fuentes Hack Nerd Font (12 variantes)
    ├── powerlevel10k/          # Tema Powerlevel10k completo
    ├── root/                   # Configs de root (vimrc + bashrc)
    ├── usr/
    │   └── themes/
    │       └── Kali-Arch-Blue/ # Tema GTK personalizado
    └── wallpaper/
        └── cyber_city.png      # Wallpaper cyberpunk
```

---

## 🎨 Personalización

### Paleta de Colores

La paleta está unificada en todos los componentes. Para modificarla, edita estos archivos:

| Color | Hex | Uso |
|:--|:--|:--|
| 🔵 Background | `#252E35` | Fondo principal |
| ⚫ Background Dark | `#1F2229` | Fondo secundario |
| 🔷 Blue | `#367BF0` | Acentos, bordes activos |
| 🔹 Cyan | `#49AEE6` | Indicadores, resaltados |
| ⚪ White | `#E6E6E6` | Texto principal |
| 🩶 Gray | `#A5ABB3` | Texto secundario |
| 🔴 Red | `#D41919` | Errores, urgentes |
| 🟢 Green | `#5EBDAB` | Éxito, batería |
| 🟡 Yellow | `#FEA44C` | Advertencias |
| 🟣 Magenta | `#9755B3` | Opciones |

### Archivos clave para personalizar

| Qué cambiar | Archivo |
|:--|:--|
| Gaps, atajos, colores de ventana | `conf/config/i3/config` |
| Módulos de la barra | `conf/config/polybar/config.ini` |
| Estilo del lanzador | `conf/config/rofi/config.rasi` |
| Colores y fuente del terminal | `conf/config/alacritty/alacritty.toml` |
| Prompt y plugins de Zsh | `conf/.zshrc` |
| Wallpaper | `conf/wallpaper/` + `conf/config/i3/config` (línea `feh`) |
| Lock screen | `conf/config/i3/lock.sh` |

---

## ⚠️ Notas Importantes

- El script requiere **permisos de root** para instalar paquetes, fuentes y temas del sistema.
- **No compatible con PulseAudio** — el script detecta si está instalado y se detiene.
- Las configuraciones existentes **no se sobrescriben** — para forzar la reinstalación, elimina manualmente el directorio de destino.
- La resolución por defecto está configurada en **1920×1080** (`xrandr` en la config de i3). Modifícala según tu pantalla.
- El bloqueo automático se activa tras **5 minutos** de inactividad (configurable en `i3/config`).

---

## 🤝 Contribuir

Las contribuciones son bienvenidas. Para cambios grandes, abre un **issue** primero para discutir lo que te gustaría cambiar.

1. Fork del proyecto
2. Crea tu rama (`git checkout -b feature/mi-mejora`)
3. Commit de tus cambios (`git commit -m 'feat: añadir mi mejora'`)
4. Push a la rama (`git push origin feature/mi-mejora`)
5. Abre un Pull Request

---

## 📝 Créditos

- **[i3wm](https://i3wm.org/)** — Tiling window manager
- **[Polybar](https://github.com/polybar/polybar)** — Barra de estado
- **[Rofi](https://github.com/davatorium/rofi)** — Lanzador de aplicaciones
- **[Alacritty](https://github.com/alacritty/alacritty)** — Terminal GPU-accelerated
- **[Powerlevel10k](https://github.com/romkatv/powerlevel10k)** — Tema para Zsh
- **[Hack Nerd Font](https://github.com/ryanoasis/nerd-fonts)** — Fuente con iconos
- Wallpaper *Cyber City* — Arte digital cyberpunk

---

<p align="center">
  Hecho con 💙 para Arch Linux
</p>
