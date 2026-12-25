# dotnix — Linux desktop apps (hosts with a graphical session)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# GUI apps for my Linux desktop. Not part of home/default.nix because OCI is
# headless and macOS gets its GUI apps from Homebrew casks.

{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # --- Terminal ---
    kitty # primary terminal emulator

    # --- Media & documents ---
    mpv # media player (IINA on macOS)
    mupdf # lightweight C PDF renderer
    kdePackages.okular # KDE PDF reader

    # --- Productivity ---
    keepassxc # KeePass password database
    thunderbird # email
    antigravity-hub # Google Antigravity (mirrors my macOS cask)

    # --- Candidates ---
    # chromium  vscode  obsidian  bitwarden  signal-desktop
    # spotify  discord  zoom-us  slack
  ];
}
