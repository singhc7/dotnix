# dotnix — Zsh (Powerlevel10k + Nix-managed plugins + modular shell config)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Replaces ~/dotfiles/zsh AND antidote: all five plugins (powerlevel10k,
# zsh-completions, zsh-autosuggestions, zsh-syntax-highlighting,
# zsh-history-substring-search) now come directly from nixpkgs, pinned to
# flake.lock, with zero runtime clones and identical paths across every OS.

{
  config,
  lib,
  pkgs,
  ...
}:

{
  # Extra completion definitions — picked up automatically via $NIX_PROFILES
  # before HM runs compinit.
  home.packages = [ pkgs.zsh-completions ];

  # Keep Powerlevel10k visual config at the familiar ~/.config/zsh/.p10k.zsh.
  xdg.configFile."zsh/.p10k.zsh".source = ../config/zsh/p10k.zsh;

  programs.zsh = {
    enable = true;
    # Keeps ZDOTDIR at ~/.config/zsh and generates ~/.zshenv cleanly.
    dotDir = "${config.xdg.configHome}/zsh";

    defaultKeymap = "viins"; # bindkey -v

    enableCompletion = true;
    completionInit = ''
      typeset -g _zcompdump="''${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-''${ZSH_VERSION}"
      [[ -d "''${_zcompdump:h}" ]] || mkdir -p "''${_zcompdump:h}"
      autoload -Uz compinit
      compinit -d "$_zcompdump"
    '';

    autosuggestion.enable = true;

    syntaxHighlighting = {
      enable = true;
      styles = {
        command = "bold";
        alias = "bold";
        builtin = "bold";
        function = "bold";
        precommand = "bold";
        single-hyphen-option = "none";
        double-hyphen-option = "none";
        path = "underline";
        path_prefix = "underline";
        globbing = "none";
      };
    };

    historySubstringSearch = {
      enable = true;
      searchUpKey = "^[[A";
      searchDownKey = "^[[B";
    };

    history = {
      size = 100000;
      save = 100000;
      path = "${config.home.homeDirectory}/.zsh_history";
      append = true;
      share = true;
      ignoreAllDups = true;
      saveNoDups = true;
      findNoDups = true;
      ignoreSpace = true;
    };

    setOptions = [
      "HIST_REDUCE_BLANKS"
      "AUTO_CD"
      "INTERACTIVE_COMMENTS"
      "NOTIFY"
      "EXTENDED_GLOB"
      "NO_CLOBBER"
      "LONG_LIST_JOBS"
      "PUSHD_IGNORE_DUPS"
    ];

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];

    shellAliases = {
      # --- Navigation ---
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      # --- Quick info ---
      path = ''echo $PATH | tr ":" "\n"'';
      ports = "lsof -iTCP -sTCP:LISTEN -n -P";
      ip = "curl -s ifconfig.me";
      weather = "curl -s wttr.in";

      # --- Rclone power tools ---
      rcmount = "rclone mount --vfs-cache-mode full --vfs-cache-max-age 24h --vfs-cache-max-size 10G --vfs-read-chunk-size 128M --vfs-read-chunk-size-limit 1G --daemon";
      rccp = "rclone copy -P --check-first";
      rcsync = "rclone sync -P --track-renames --fix-case";
      rcsync-dry = "rclone sync -P --track-renames --fix-case --dry-run";
      rcls = "rclone lsjson --human-readable --stat";
      rclsd = "rclone lsd";
      rclsl = "rclone ls";
      rctree = "rclone tree";
      rccheck = "rclone check -P";
      rcsize = "rclone size";

      # --- Utility ---
      cl = "clear";
    };

    initContent = lib.mkMerge [
      # 1. Powerlevel10k instant prompt MUST stay at the very top of .zshrc.
      (lib.mkBefore ''
        if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
          source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
        fi
      '')

      # 2. Completion styling, vi-mode keybindings, and terminfo output reset.
      #    Runs after compinit (570) and before fzf (910) so fzf takes over ^R.
      (lib.mkOrder 600 ''
        # --- Completion styles ---
        zstyle ':completion:*' menu select
        zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
        zstyle ':completion:*:descriptions' format '%F{246}-- %d --%f'
        zstyle ':completion:*' group-name '''

        # --- Vi mode & keybindings ---
        export KEYTIMEOUT=1 # 10ms escape delay

        autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
        zle -N up-line-or-beginning-search
        zle -N down-line-or-beginning-search
        bindkey '^P' up-line-or-beginning-search
        bindkey '^N' down-line-or-beginning-search

        # Fallbacks in vi mode (fzf overrides ^R when loaded at order 910)
        bindkey '^R' history-incremental-search-backward
        bindkey '^S' history-incremental-search-forward

        # Emacs-style bindings in insert mode
        bindkey '^A' beginning-of-line
        bindkey '^E' end-of-line
        bindkey '^K' kill-line
        bindkey '^U' backward-kill-line
        bindkey '^W' backward-kill-word
        bindkey '^H' backward-delete-char

        # Quick normal mode
        bindkey -M viins 'jk' vi-cmd-mode

        # Press 'v' in normal mode to edit current command line in $EDITOR
        autoload -Uz edit-command-line
        zle -N edit-command-line
        bindkey -M vicmd 'v' edit-command-line

        # Reset terminal attributes (bold, italics, etc.) before command output
        zmodload zsh/terminfo
        preexec() {
          print -rn "$terminfo[sgr0]"
        }
      '')

      # 3. Load Powerlevel10k visual settings (after plugin is sourced at 900).
      (lib.mkOrder 950 ''
        [[ -f "''${ZDOTDIR:-~}/.p10k.zsh" ]] && source "''${ZDOTDIR:-~}/.p10k.zsh"
      '')

      # 4. Custom shell functions.
      (lib.mkOrder 1000 ''
        # --- Detect host package manager ---
        _pkg_host() {
          if [[ -n "$_PKG_HOST_CACHE" ]]; then
            print -r -- "$_PKG_HOST_CACHE"
            return
          fi
          if [[ -f /etc/NIXOS ]] || command -v nixos-rebuild >/dev/null 2>&1; then
            _PKG_HOST_CACHE=nixos
          elif [[ "$OSTYPE" == darwin* ]] && command -v darwin-rebuild >/dev/null 2>&1; then
            _PKG_HOST_CACHE=darwin
          elif command -v home-manager >/dev/null 2>&1; then
            _PKG_HOST_CACHE=home-manager
          elif command -v pacman >/dev/null 2>&1; then
            _PKG_HOST_CACHE=pacman
          else
            _PKG_HOST_CACHE=
          fi
          print -r -- "$_PKG_HOST_CACHE"
        }

        _pacman_preflight() {
          local lock=/var/lib/pacman/db.lck
          if [[ -e "$lock" ]] && ! pgrep -x pacman >/dev/null; then
            echo "Stale pacman lock at $lock (no pacman process running)." >&2
            echo "Inspect it, then remove with:  sudo rm $lock" >&2
            return 1
          fi
        }

        upsystem() {
          local flake="''${1:-.}"
          case "$(_pkg_host)" in
          nixos)
            nh os switch --update "$flake"
            ;;
          darwin)
            nh darwin switch --update "$flake"
            ;;
          home-manager)
            nh home switch --update "$flake"
            ;;
          pacman)
            _pacman_preflight || return
            if command -v paru >/dev/null 2>&1; then
              paru -Syu
            else
              sudo pacman -Syu
            fi
            ;;
          *)
            echo "upsystem: no supported package manager (NixOS, nix-darwin, Home Manager, or pacman) found." >&2
            return 1
            ;;
          esac
        }

        clsystem() {
          case "$(_pkg_host)" in
          nixos | darwin)
            nh clean all || return 1
            nix store optimise
            ;;
          home-manager)
            nh clean user || return 1
            nix store optimise
            ;;
          pacman)
            _pacman_preflight || return
            local orphans
            orphans=$(pacman -Qdtq) || true
            if [[ -n "$orphans" ]]; then
              echo "$orphans" | sudo pacman -Rns - || return 1
            else
              echo "No orphan packages."
            fi
            sudo pacman -Sc
            ;;
          *)
            echo "clsystem: no supported package manager (NixOS, nix-darwin, Home Manager, or pacman) found." >&2
            return 1
            ;;
          esac
        }

        # Make a new directory and cd into it
        mz() {
          mkdir -p "$1" && cd "$1" || return
        }

        # List aliases, functions, and exports in the current shell
        myenv() {
          local section="''${1:-all}"
          local pattern="''${2:-}"

          local -a filter
          if [[ -n "$pattern" ]]; then
            filter=(grep -i -- "$pattern")
          else
            filter=(cat)
          fi

          case "$section" in
          aliases | a)
            print -P "%F{cyan}── Aliases ──%f"
            alias | "''${filter[@]}"
            ;;
          functions | f | funcs)
            print -P "%F{cyan}── Functions ──%f"
            print -l ''${(ok)functions} | grep -v '^_' | "''${filter[@]}"
            ;;
          exports | e | env)
            print -P "%F{cyan}── Exports ──%f"
            env | sort | "''${filter[@]}"
            ;;
          all)
            myenv aliases "$pattern"
            print
            myenv functions "$pattern"
            print
            myenv exports "$pattern"
            ;;
          -h | --help | help)
            print "usage: myenv [aliases|functions|exports|all] [pattern]"
            ;;
          *)
            print -u2 "myenv: unknown section '$section'"
            print -u2 "usage: myenv [aliases|functions|exports|all] [pattern]"
            return 1
            ;;
          esac
        }

        # Universal archive extractor
        extract() {
          if [[ ! -f "$1" ]]; then
            echo "extract: '$1' is not a file" >&2
            return 1
          fi
          case "$1" in
          *.tar.bz2) tar xjf "$1" ;;
          *.tar.gz) tar xzf "$1" ;;
          *.tar.xz) tar xJf "$1" ;;
          *.tar.zst) tar --zstd -xf "$1" ;;
          *.bz2) bunzip2 "$1" ;;
          *.gz) gunzip "$1" ;;
          *.tar) tar xf "$1" ;;
          *.tbz2) tar xjf "$1" ;;
          *.tgz) tar xzf "$1" ;;
          *.zip) unzip "$1" ;;
          *.Z) uncompress "$1" ;;
          *.7z) 7z x "$1" ;;
          *.rar) unrar x "$1" ;;
          *.xz) unxz "$1" ;;
          *.zst) unzstd "$1" ;;
          *)
            echo "extract: unsupported format '$1'" >&2
            return 1
            ;;
          esac
        }
      '')

      # 5. Bind k/j in vi normal mode AFTER history-substring-search loads (1250).
      (lib.mkOrder 1300 ''
        bindkey -M vicmd 'k' history-substring-search-up
        bindkey -M vicmd 'j' history-substring-search-down
      '')
    ];
  };

  # Rclone power settings (shared across all hosts; GNOME keyring passphrase
  # is set in hosts/nixos/home.nix so headless Linux hosts don't call secret-tool).
  home.sessionVariables = {
    RCLONE_TRANSFERS = "8";
    RCLONE_CHECKERS = "16";
    RCLONE_BUFFER_SIZE = "64M";
    RCLONE_DRIVE_USE_TRASH = "true";
    RCLONE_FAST_LIST = "true";
    RCLONE_VFS_CACHE_MODE = "writes";
  };
}
