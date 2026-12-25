# dotnix

A single-repo, flake-based multi-OS configuration where **Home Manager** owns everything under `$HOME` (CLI tools, dev toolchains, and dotfiles) across **NixOS** (Linux laptop), **nix-darwin** (Apple Silicon Mac), and **standalone Home Manager** (Ubuntu ARM VM on OCI). System layers own only what needs root.

## Overview

| Feature | Target / Implementation |
| :--- | :--- |
| **Channel / Release** | `nixos-26.11` / `nix-darwin-26.11` / `release-26.11` (stable) |
| **Desktop / WM** | GNOME on Wayland (NixOS), macOS Native (Darwin), Headless CLI (Ubuntu/OCI) |
| **User Layer** | Home Manager (NixOS module, nix-darwin module, standalone on OCI) |
| **Shell** | Zsh + Powerlevel10k + Nix-managed plugins (`autosuggestions`, `syntax-highlighting`, `history-substring-search`, `completions`) |
| **Terminal** | Kitty (NixOS + macOS, config shared via Home Manager) |
| **Editor** | Neovim (kickstart Lua config in `home/config/nvim`) |
| **Multiplexer** | tmux (`C-a` prefix, vi copy mode, popups) |
| **File Manager** | `nnn` (built with Nerd Font icons + plugins) |

---

## Enabled Out of the Box

### Shared Home Environment ([home/](home))
Every host imports the same [home/default.nix](home/default.nix):
- **Managed Programs & Dotfiles** ([home/programs/](home/programs)): `zsh` (with Powerlevel10k & Nix-managed plugins, no `antidote`), `git` + `delta` (SSH commit/tag signing), `tmux`, `neovim`, `fzf`, `eza` (Adwaita darker theme), `bat`, `zoxide`, `btop`, `nnn` (with Nerd Icons & plugins), `tealdeer`, `aria2`, `yt-dlp`, `direnv` + `nix-direnv` (lazy zsh hook), `nix-index`, and personal scripts in `~/.local/bin/scripts`.
- **Developer Toolchains** ([home/packages/dev.nix](home/packages/dev.nix)): Node.js 22, Python 3, Go, Cargo + Rustc, Tree-sitter CLI, Java JDK + Maven + Gradle, `clang-tools`, `gnumake`, `pkg-config`.
- **Nix Contributor Toolkit** ([home/packages/nix-tools.nix](home/packages/nix-tools.nix)): `nh`, `nix-output-monitor`, `nvd`, `nixfmt`, `nixpkgs-review`, `nix-update`, `nurl`, `nix-init`, `statix`, `deadnix`, `nix-tree`, `nix-diff`, `nil`.
- **Common CLI Suite** ([home/packages/cli.nix](home/packages/cli.nix)): `fd`, `ripgrep`, `pre-commit`, `gh`, `rclone`, `borgbackup`, `yamlfmt`, `htop`, archive tools, etc.

### Shared System Settings ([modules/shared/](modules/shared))
- **Nix Daemon** ([nix.nix](modules/shared/nix.nix)): Flakes & modern CLI, weekly 14-day GC, `allowUnfree = true` (store optimisation is platform-specific: `auto-optimise-store` on Linux, scheduled `nix.optimise.automatic` on macOS).
- **Fonts** ([fonts.nix](modules/shared/fonts.nix)): IBM Plex Mono, JetBrains Mono Nerd Font, Fira Code Nerd Font, Noto Fonts (Unicode, CJK, Color Emoji).

### NixOS ([hosts/nixos/](hosts/nixos) + [modules/nixos/](modules/nixos))
- **System**: Portable auto-detected hardware support ([hardware.nix](modules/nixos/hardware.nix): redistributable firmware, AMD + Intel microcode, broad initrd storage/VM drivers, automatic KVM loading), `systemd-boot` (capped at 10 generations), `zram` swap (50% RAM, `zstd`), `systemd-oomd`, weekly SSD `fstrim`, `tlp` power management, Bluetooth auto-power, PipeWire audio, clean GNOME (default bloat excluded), `keyd` keyboard remapping, `nix-ld` for Mason LSP binaries, and Syncthing daemon + firewall rules.
- **Desktop HM Layer**: Kitty, `mpv` (auto-detected hwdec/display/audio), `mupdf`, `okular`, KeePassXC, Thunderbird, Antigravity Hub, `wl-clipboard`/`xclip`, GNOME Tweaks, `dconf-editor`, `android-tools`, and GNOME keyring rclone unlock.

### macOS Apple Silicon ([hosts/macbook/](hosts/macbook) + [modules/darwin/](modules/darwin))
- **System**: Lix package manager, launchd weekly GC, declarative Homebrew casks (isolated to `~/Applications`: Antigravity, Adobe Acrobat Pro, Karabiner-Elements, KeePassXC, Kitty, LibreOffice, Thunderbird, Zen) and Syncthing Homebrew service.
- **Desktop HM Layer**: Shares the entire `home/` tree + Kitty config (`package = null` so Homebrew owns `Kitty.app`), plus `ffmpeg` and `zrok` (IINA replaces `mpv` on macOS).

### Ubuntu ARM VM on OCI ([hosts/oci/](hosts/oci))
- **Standalone Home Manager**: Headless CLI environment for `/home/ubuntu` importing the same `home/` tree, plus `difftastic`, `syncthing`, and `zrok`.

---

## Directory Layout

```
.
├── flake.nix                   # Inputs + all three host outputs (shared mkHomeModule)
├── flake.lock                  # Pinned flake revisions
├── hosts/
│   ├── nixos/
│   │   ├── default.nix         # Host identity: hostname, locale, users, stateVersion
│   │   ├── hardware-configuration.nix  # Disk mounts only (hardware auto-detection is in modules/nixos/hardware.nix)
│   │   └── home.nix            # Desktop Linux HM layer (GUI apps, mpv, kitty)
│   ├── macbook/
│   │   ├── default.nix         # macOS host identity + primaryUser + stateVersion
│   │   └── home.nix            # Mac HM layer (kitty config, ffmpeg, zrok)
│   └── oci/
│       └── home.nix            # Standalone HM layer (ubuntu, difftastic, syncthing, zrok)
├── modules/
│   ├── shared/                 # Shared across NixOS + nix-darwin (nix.nix, fonts.nix)
│   ├── nixos/                  # NixOS system-only modules, one file per topic
│   └── darwin/                 # nix-darwin system-only modules (Lix, Homebrew)
├── home/                       # Single source of truth for $HOME on every host
│   ├── default.nix
│   ├── packages/               # cli, dev, nix-tools, desktop-linux
│   ├── programs/               # One file per program: package + declarative config
│   └── config/                 # Verbatim assets (nvim Lua, p10k, nnn plugins, btop themes, scripts)
│       └── LICENSE*            # Separate non-commercial dual license for verbatim dotfiles
├── LICENSE                     # GNU AGPL-3.0
└── README.md
```

---

## Target Deployments & Commands

### 1. NixOS (Linux Laptop)
Applies **both** system and Home Manager in one command:
```sh
nh os switch .
# Or: sudo nixos-rebuild switch --flake .#nixos
# Test without setting boot default: nh os test .
```

### 2. macOS (nix-darwin)
Applies **both** system and Home Manager in one command:
```sh
nh darwin switch .
# Or: darwin-rebuild switch --flake .#macbook
```

### 3. Ubuntu / OCI VM (Standalone Home Manager)
```sh
nh home switch .
# Or: home-manager switch --flake .#ubuntu
```

---

## Maintenance & Upgrades

### Updating Flake Inputs
```sh
nix flake update
# Or a single input:
nix flake lock --update-input nixpkgs
```

### Garbage Collection & Cleanup
```sh
nh clean all
```

### Release Upgrades
Update the release tags in [flake.nix](flake.nix) (`nixos-26.11`, `nix-darwin-26.11`, `release-26.11`), run `nix flake update`, and switch each host.

---

## License

- Nix configuration (`flake.nix`, `hosts/`, `modules/`, `home/*.nix`, `home/packages/`, `home/programs/`): Copyright (C) 2026 Chahatpreet Singh — licensed under [GNU Affero General Public License v3.0](LICENSE) or later.
- Verbatim dotfiles under [home/config/](home/config): dual-licensed under CC BY-NC-SA 4.0 / PolyForm Noncommercial 1.0.0 — see [home/config/LICENSE](home/config/LICENSE).
