# dotnix — Bootloader
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  # I'm using systemd-boot as my bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # I'll keep at most 10 generations in the boot menu so it stays readable.
  # Older generations still exist on disk for rollbacks until GC runs.
  boot.loader.systemd-boot.configurationLimit = 10;

  # --- Latest mainline kernel (OPTIONAL) -------------------------------
  # Only if I need fresher hardware support; the default LTS kernel is fine.
  # boot.kernelPackages = pkgs.linuxPackages_latest;
}
