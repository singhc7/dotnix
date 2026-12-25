# dotnix — Bluetooth
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  # Stock NixOS leaves Bluetooth off; this is a laptop, so I turn it on and
  # power the radio at boot so my devices reconnect automatically.
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # Blueman tray applet: only useful if I leave GNOME for a tiling WM.
  # services.blueman.enable = true;
}
