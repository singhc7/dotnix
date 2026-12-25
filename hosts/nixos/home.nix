# dotnix — Home Manager: Linux laptop ("nixos")
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Machine-specific layer on top of the shared home/ tree.

{ pkgs, ... }:

{
  imports = [
    ../../home
    ../../home/packages/desktop-linux.nix
    ../../home/programs/kitty.nix
    ../../home/programs/mpv.nix
  ];

  home.username = "chahat";
  home.homeDirectory = "/home/chahat";

  # Inject rclone passphrase via GNOME Keyring (desktop Linux only).
  home.sessionVariables.RCLONE_PASSWORD_COMMAND = "secret-tool lookup application rclone";

  # Laptop-specific hardware labels for btop
  programs.btop.settings = {
    custom_cpu_name = "Ryzen 7 4800H";
    custom_gpu_name0 = "Vega iGPU";
    custom_gpu_name1 = "RX 5500M";
  };

  home.packages = with pkgs; [
    android-tools # adb/fastboot for my phone

    # --- GNOME tweakability ---
    gnome-tweaks # hidden GNOME settings (fonts, animations)
    dconf-editor # raw GNOME settings registry; use carefully
    # Extensions also need enabling in gnome-tweaks after a rebuild:
    # gnomeExtensions.appindicator  gnomeExtensions.dash-to-dock
  ];

  # First release Home Manager was introduced on this machine. Like
  # system.stateVersion, don't bump it on upgrades.
  home.stateVersion = "26.11";
}
