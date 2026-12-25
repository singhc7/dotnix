# dotnix — Core CLI toolkit (all hosts)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Packages that don't need their own dotfile module in home/programs/.
# Programs that ship with custom config (git, zsh, tmux, neovim, fzf, eza,
# bat, zoxide, btop, nnn, tealdeer, aria2, yt-dlp, direnv, nix-index) are
# installed and configured in home/programs/<name>.nix instead.

{ lib, pkgs, ... }:

{
  home.packages =
    with pkgs;
    [
      # --- File search ---
      fd # fast `find`
      ripgrep # fast grep (`rg`)

      # --- Git helpers ---
      pre-commit
      gh # GitHub CLI

      # --- Cloud & backup ---
      rclone # cloud sync (my aliases depend on it)
      borgbackup # encrypted, deduplicating backups

      # --- Misc dev tooling ---
      yamlfmt # YAML formatter by Google

      # --- General system utilities ---
      htop
      lsof # used by zsh `ports` alias
      unzip
      zip
      p7zip # 7z support (my `extract` function depends on it)
      unrar # RAR support (my `extract` function calls this)
      zstd # zst support (my `extract` function calls `unzstd`)
      curl
      wget
      file
      tree
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      libsecret # `secret-tool` for keyring access
    ];
}
