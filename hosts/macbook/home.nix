# dotnix — Home Manager: Apple Silicon Mac ("macbook")
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Machine-specific layer on top of the shared home/ tree.
# GUI apps (Kitty, Thunderbird, KeePassXC, Antigravity, etc.) come from
# Homebrew casks in modules/darwin/homebrew.nix; Kitty's config still comes
# from home/programs/kitty.nix (`package = null` on Darwin).
# mpv is omitted here because macOS uses native IINA.

{ pkgs, ... }:

{
  imports = [
    ../../home
    ../../home/programs/kitty.nix
  ];

  home.username = "chahat";
  home.homeDirectory = "/Users/chahat";

  home.packages = with pkgs; [
    ffmpeg # media conversion
    zrok # cloud tunneling / streaming
  ];

  # First release Home Manager was introduced on this Mac. Don't bump on upgrades.
  home.stateVersion = "26.11";
}
