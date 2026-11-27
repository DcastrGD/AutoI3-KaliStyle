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

<h4 align="center">A Kali Linux-themed <b>i3wm</b> environment for Arch Linux — fully automated installation.</h4>

<p align="center">
  <a href="#-screenshots">Screenshots</a> •
  <a href="#-features">Features</a> •
  <a href="#️-software-stack">Stack</a> •
  <a href="#-requirements">Requirements</a> •
  <a href="#-installation">Installation</a> •
  <a href="#️-keybindings">Keybindings</a> •
  <a href="#-project-structure">Structure</a> •
  <a href="#-customization">Customization</a> •
  <a href="#-credits">Credits</a>
</p>

<p align="center">
  <a href="README.md">🇪🇸 Español</a> •
  <a href="README-EN.md">🇬🇧 English</a>
</p>

---

## 📸 Screenshots

### Desktop
> Polybar + cyberpunk wallpaper + i3 with gaps
<p align="center">
  <img src="Img/desktop.png" alt="Desktop" width="90%"/>
</p>

### Application Launcher (Rofi)
> Kali Dark Blue theme with rounded borders and fuzzy search
<p align="center">
  <img src="Img/rofi.png" alt="Rofi Launcher" width="90%"/>
</p>

### Terminal (Alacritty + Zsh)
> Powerlevel10k with lsd, bat and fastfetch
<p align="center">
  <img src="Img/terminal.png" alt="Terminal" width="90%"/>
</p>

### Terminal — Programs & Ranger
> Tiling with terminal, ranger and vim in action
<p align="center">
  <img src="Img/terminal_programs.png" alt="Terminal Programs" width="90%"/>
</p>

### Root Terminal
> Custom root prompt with distinct color scheme
<p align="center">
  <img src="Img/root_terminal.png" alt="Root Terminal" width="90%"/>
</p>

### Login Screen (LightDM)
> Custom GTK greeter with Arch Linux logo
<p align="center">
  <img src="Img/login.png" alt="Login Screen" width="90%"/>
</p>

### Lock Screen (i3lock)
> Lock screen with clock, date and "ARCH LINUX" branding
<p align="center">
  <img src="Img/login_safe.png" alt="Lock Screen" width="90%"/>
</p>

---

## ✨ Features

- 🎨 **Unified Kali Linux color palette** across the entire environment (`#252E35`, `#367BF0`, `#49AEE6`)
- 🪟 **i3wm with gaps** — minimal 2px borders with blue/cyan colors for active windows
- 📊 **Full Polybar** with modules: CPU, RAM, temperature, network, audio, battery and clock
- 🚀 **Rofi** as launcher with dark-blue theme, Papirus-Dark icons and fuzzy search
- 💻 **Alacritty** as terminal with transparency, animated beam cursor and full Kali palette
- 🐚 **Zsh + Powerlevel10k** with syntax highlighting, autosuggestions and aliases (`ls → lsd`, `cat → bat`)
- 🔒 **Custom i3lock** with circular clock, date and "ARCH LINUX" indicator
- 🔐 **LightDM** with custom GTK greeter and Arch logo
- 🎭 **GTK Theme** `Kali-Arch-Blue` with Papirus-Dark icons and Breeze cursor
- ✍️ **Vim** configured with line numbers, smart indentation and transparent colors
- ⏱️ **Auto-lock** after 5 minutes of inactivity
- 📦 **Single-command installation** — the script handles everything

---

## 🛠️ Software Stack

| Component | Software | Version |
|:--|:--|:--|
| **Window Manager** | i3wm | 4.25+ |
| **Status Bar** | Polybar | — |
| **Launcher** | Rofi | — |
| **Terminal** | Alacritty | 0.17+ |
| **Shell** | Zsh + Oh My Zsh | 5.9+ |
| **Prompt** | Powerlevel10k | — |
| **Font** | Hack Nerd Font | — |
| **Display Manager** | LightDM + GTK Greeter | — |
| **Lock Screen** | i3lock-color | — |
| **GTK Theme** | Kali-Arch-Blue | Custom |
| **Icons** | Papirus-Dark | — |
| **Cursor** | Breeze (24px) | — |
| **Wallpaper** | Cyber City (feh) | — |

---

## 📋 Requirements

- **Arch Linux** (base installation with `pacman`)
- Internet connection (to install packages and Oh My Zsh)
- Run as **root** (`sudo`)

> [!IMPORTANT]
> The script is **not compatible with PulseAudio**. If PulseAudio is installed, the script will stop. It is recommended to use **PipeWire** as the audio server.

---

## 🚀 Installation

### 1. Clone the repository

```bash
git clone https://github.com/your-username/AutoI3-KaliStyle.git
cd AutoI3-KaliStyle
```

### 2. Make the script executable

```bash
chmod +x AutoInstall.sh
```

### 3. Run as root

```bash
sudo ./AutoInstall.sh
```

The script will automatically perform:

1. ✅ System package update (optional)
2. ✅ Directory creation (`Desktop`, `Documents`, `Downloads`, `Images`)
3. ✅ Dependency installation (`alacritty`, `gtk3`, `rofi`, `lightdm`, `ttf-hack-nerd`, `zsh`)
4. ✅ **Oh My Zsh** and **Powerlevel10k** installation
5. ✅ Configuration deployment (i3, Polybar, Rofi, Alacritty, Vim, GTK)
6. ✅ Hack Nerd Font installation
7. ✅ LightDM setup
8. ✅ Root configuration (Vim + prompt)
9. ✅ `Kali-Arch-Blue` GTK theme installation
10. ✅ Wallpaper installation

> [!NOTE]
> The script **does not overwrite** existing configurations. If a configuration already exists for a component, it will be skipped.

---

## ⌨️ Keybindings

### General

| Keybinding | Action |
|:--|:--|
| `Super + Return` | Open terminal (Alacritty) |
| `Super + D` | Application launcher (Rofi) |
| `Super + Tab` | Window switcher (Rofi) |
| `Super + Shift + Q` | Close focused window |
| `Super + F` | Toggle fullscreen |
| `Super + Shift + E` | Exit i3 |
| `Super + Shift + R` | Restart i3 |
| `Super + Shift + C` | Reload configuration |

### Navigation

| Keybinding | Action |
|:--|:--|
| `Super + ←↓↑→` | Change focus between windows |
| `Super + Shift + ←↓↑→` | Move window |
| `Super + H` | Horizontal split |
| `Super + V` | Vertical split |
| `Super + 1-0` | Switch workspace |
| `Super + Shift + 1-0` | Move window to workspace |

### Layouts

| Keybinding | Action |
|:--|:--|
| `Super + S` | Stacking layout |
| `Super + W` | Tabbed layout |
| `Super + E` | Toggle split layout |
| `Super + Shift + Space` | Toggle floating |
| `Super + R` | Resize mode |

---

## 📁 Project Structure

```
AutoI3-KaliStyle/
├── 📜 AutoInstall.sh          # Main installation script
├── 📄 README.md               # Documentation (Spanish)
├── 📄 README-EN.md            # Documentation (English)
├── 🖼️ Img/                    # Screenshots
│   ├── desktop.png
│   ├── login.png
│   ├── login_safe.png
│   ├── rofi.png
│   ├── root_terminal.png
│   ├── terminal.png
│   └── terminal_programs.png
└── ⚙️ conf/                   # Configuration files
    ├── .zshrc                  # Zsh configuration
    ├── config/
    │   ├── alacritty/          # Alacritty theme & config
    │   ├── gtk-3.0/            # GTK theme (Papirus-Dark, Breeze)
    │   ├── i3/                 # i3 config + lock.sh
    │   ├── polybar/            # Polybar Kali theme + launcher
    │   ├── rofi/               # Rofi dark-blue theme
    │   └── vim/                # Vim configuration
    ├── etc/
    │   └── lightdm/            # LightDM configuration
    ├── fonts/
    │   └── HackNerdFont/       # Hack Nerd Font files (12 variants)
    ├── powerlevel10k/          # Full Powerlevel10k theme
    ├── root/                   # Root configs (vimrc + bashrc)
    ├── usr/
    │   └── themes/
    │       └── Kali-Arch-Blue/ # Custom GTK theme
    └── wallpaper/
        └── cyber_city.png      # Cyberpunk wallpaper
```

---

## 🎨 Customization

### Color Palette

The color palette is unified across all components. To modify it, edit the following files:

| Color | Hex | Usage |
|:--|:--|:--|
| 🔵 Background | `#252E35` | Primary background |
| ⚫ Background Dark | `#1F2229` | Secondary background |
| 🔷 Blue | `#367BF0` | Accents, active borders |
| 🔹 Cyan | `#49AEE6` | Indicators, highlights |
| ⚪ White | `#E6E6E6` | Primary text |
| 🩶 Gray | `#A5ABB3` | Secondary text |
| 🔴 Red | `#D41919` | Errors, urgent |
| 🟢 Green | `#5EBDAB` | Success, battery |
| 🟡 Yellow | `#FEA44C` | Warnings |
| 🟣 Magenta | `#9755B3` | Options |

### Key Files for Customization

| What to change | File |
|:--|:--|
| Gaps, keybindings, window colors | `conf/config/i3/config` |
| Status bar modules | `conf/config/polybar/config.ini` |
| Launcher style | `conf/config/rofi/config.rasi` |
| Terminal colors and font | `conf/config/alacritty/alacritty.toml` |
| Zsh prompt and plugins | `conf/.zshrc` |
| Wallpaper | `conf/wallpaper/` + `conf/config/i3/config` (`feh` line) |
| Lock screen | `conf/config/i3/lock.sh` |

---

## ⚠️ Important Notes

- The script requires **root permissions** to install packages, fonts and system themes.
- **Not compatible with PulseAudio** — the script detects it and stops if installed.
- Existing configurations **are not overwritten** — to force reinstallation, manually delete the target directory.
- Default resolution is set to **1920×1080** (`xrandr` in i3 config). Adjust it to match your display.
- Auto-lock activates after **5 minutes** of inactivity (configurable in `i3/config`).

---

## 🤝 Contributing

Contributions are welcome! For major changes, please open an **issue** first to discuss what you would like to change.

1. Fork the project
2. Create your branch (`git checkout -b feature/my-improvement`)
3. Commit your changes (`git commit -m 'feat: add my improvement'`)
4. Push to the branch (`git push origin feature/my-improvement`)
5. Open a Pull Request

---

## 📝 Credits

- **[i3wm](https://i3wm.org/)** — Tiling window manager
- **[Polybar](https://github.com/polybar/polybar)** — Status bar
- **[Rofi](https://github.com/davatorium/rofi)** — Application launcher
- **[Alacritty](https://github.com/alacritty/alacritty)** — GPU-accelerated terminal
- **[Powerlevel10k](https://github.com/romkatv/powerlevel10k)** — Zsh theme
- **[Hack Nerd Font](https://github.com/ryanoasis/nerd-fonts)** — Iconic font
- Wallpaper *Cyber City* — Cyberpunk digital art

---

<p align="center">
  Made with 💙 for Arch Linux
</p>
