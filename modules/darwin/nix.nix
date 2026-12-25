# dotnix — macOS-specific Nix settings (Lix + launchd GC interval)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

{ pkgs, ... }:

{
  nix = {
    # Use Lix on macOS instead of upstream C++ Nix.
    package = pkgs.lix;

    # Scheduled store optimisation via launchd (safer on APFS than auto-optimise-store).
    optimise.automatic = true;

    # Weekly GC via launchd (the darwin equivalent of NixOS's `nix.gc.dates`).
    # `automatic` and `--delete-older-than 14d` come from modules/shared/nix.nix.
    gc.interval = {
      Weekday = 0;
      Hour = 0;
      Minute = 0;
    };
  };
}
