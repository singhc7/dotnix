# dotnix — Fonts
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Kitty, Powerlevel10k, eza and Neovim devicons need Nerd Font glyphs or I
# get tofu boxes. Fonts stay system-level so GDM and every app see them.

{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    ibm-plex.mono # IBM Plex Mono (used by Kitty)
    nerd-fonts.jetbrains-mono # Nerd Font glyphs & backup terminal font
    nerd-fonts.fira-code # backup, in case I want to swap
    noto-fonts # broad Unicode coverage
    noto-fonts-cjk-sans # CJK characters
    noto-fonts-color-emoji # color emoji (renamed in 25.11)
  ];
}
