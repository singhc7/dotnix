# dotnix — Core CLI toolkit (all hosts)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# The terminal environment I want identical on every machine. As programs get
# their dotfiles migrated (Phase 3) they move from this list into
# home/programs/<name>.nix, which installs the package AND its config.

{ lib, pkgs, ... }:

{
  home.packages =
    with pkgs;
    [
      # --- Editor & multiplexer ---
      neovim # main editor, kickstart config in ~/.config/nvim
      tmux # terminal multiplexer

      # --- File search & navigation ---
      fd # fast `find`
      fzf # fuzzy finder for history and files
      ripgrep # fast grep (`rg`)
      zoxide # smart cd (`z`)
      bat # cat with syntax highlighting
      eza # modern `ls` my aliases depend on
      tealdeer # tldr client
      # `.override` flips compile-time flags: nerd icons for nnn.
      (nnn.override { withNerdIcons = true; })

      # --- Git ---
      git
      pre-commit
      gh # GitHub CLI
      delta # diff pager used by my gitconfig

      # --- Downloads & media ---
      aria2 # multi-connection downloader
      yt-dlp # video downloader

      # --- Cloud & backup ---
      rclone # cloud sync (my aliases depend on it)
      borgbackup # encrypted, deduplicating backups

      # --- Misc dev tooling ---
      yamlfmt # YAML formatter by Google
      # TEMPORARY: still needed while some dotfiles are stowed. Removed in Phase 5.
      stow

      # --- General system utilities ---
      htop
      btop
      unzip
      zip
      p7zip # 7z support (my `extract` function depends on it)
      unrar # RAR support (my `extract` function calls this)
      curl
      wget
      file
      tree
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      libsecret # `secret-tool` for keyring access
    ];
}
