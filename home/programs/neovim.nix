# dotnix — Neovim (kickstart Lua config, verbatim)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Strategy B (verbatim): keep the Lua tree in home/config/nvim/ and let
# lazy.nvim + Mason keep managing plugins and LSPs (via nix-ld on NixOS).
#
# Linking init.lua and lua/ individually keeps ~/.config/nvim itself a real
# writable directory, so lazy.nvim can update ~/.config/nvim/lazy-lock.json
# without hitting a read-only /nix/store symlink.

{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = [ pkgs.neovim ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs.zsh.shellAliases.vim = "nvim";

  xdg.configFile = {
    "nvim/init.lua".source = ../config/nvim/init.lua;
    "nvim/lua".source = ../config/nvim/lua;
  };

  # Seed lazy-lock.json on a fresh machine while keeping it writable for `:Lazy`.
  home.activation.seedNvimLazyLock = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    lock_target="${config.xdg.configHome}/nvim/lazy-lock.json"
    if [ ! -e "$lock_target" ]; then
      run install -m 644 ${../config/nvim/lazy-lock.json} "$lock_target"
    fi
  '';
}
