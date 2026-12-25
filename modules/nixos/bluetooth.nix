# dotnix — Bluetooth
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

{ lib, ... }:

{
  # Stock NixOS leaves Bluetooth off; enable and power the radio at boot so
  # devices reconnect automatically. Harmless on machines without a BT adapter.
  hardware.bluetooth.enable = lib.mkDefault true;
  hardware.bluetooth.powerOnBoot = lib.mkDefault true;

  # Blueman tray applet: only useful if I leave GNOME for a tiling WM.
  # services.blueman.enable = true;
}
