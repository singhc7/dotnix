# dotnix — GNOME desktop (system side)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# The display manager + desktop session. Per-user GNOME tweaks (dconf
# settings, gnome-tweaks itself) live in Home Manager.

{ pkgs, ... }:

{
  # I need the X11 windowing system enabled so GNOME can start.
  services.xserver.enable = true;

  # Since NixOS 25.11 these live under top-level `services.displayManager.*`
  # and `services.desktopManager.*` (they're not X11-specific anymore).
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # --- Strip GNOME bloat -----------------------------------------------
  # Default apps I never use. Delete an entry to get it back.
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour # I don't need a first-run tutorial slideshow
    gnome-connections # I don't use this RDP/VNC client
    epiphany # I use Firefox instead of GNOME Web
    geary # I use Thunderbird
    totem # I use mpv for video
    yelp # I don't need the GNOME help viewer
    gnome-music # I don't use the GNOME music player
    gnome-contacts # I don't need a contacts manager here
    gnome-maps # I don't need GNOME Maps on my laptop
    gnome-weather # I don't need this weather widget
    gnome-clocks # I don't need this clock/timer app
    simple-scan # I don't have a scanner hooked up
    cheese # I don't need the webcam toy
  ];

  # I'll stick to a standard US keyboard layout for X11.
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # I want CUPS so I can print documents when I need to.
  services.printing.enable = true;

  # Touchpad support is enabled by GNOME by default.
  # services.xserver.libinput.enable = true;

  # --- SSH agent -------------------------------------------------------
  # My git config signs commits with ~/.ssh/id_ed25519, so I need an agent.
  # GNOME 47+ ships `services.gnome.gcr-ssh-agent` (on automatically), a
  # keyring-backed agent. Enabling `programs.ssh.startAgent` too would be an
  # evaluation error, so I let GNOME's win: `ssh-add` once and the keyring
  # unlocks it at login. If I ever leave GNOME:
  # programs.ssh.startAgent = true;

  # --- Flatpak (OPTIONAL) ----------------------------------------------
  # services.flatpak.enable = true;
  # xdg.portal.enable = true;
  # xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
}
