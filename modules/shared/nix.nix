# dotnix — Nix daemon settings shared by NixOS and nix-darwin
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Settings for the Nix package manager itself that I want identical on every
# machine that has a *system* layer (NixOS + nix-darwin). The OCI box runs
# standalone Home Manager on Ubuntu, so it doesn't import this.
#
# The GC schedule is NOT here because NixOS (`nix.gc.dates`) and nix-darwin
# (`nix.gc.interval`) use different option shapes; each platform module sets it.

_:

{
  # I'm enabling flakes and the modern `nix` CLI. I need this for nix-direnv,
  # `nh`, and pretty much every modern guide I follow.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # GC is automatic everywhere; I keep 14 days of generations as my rollback net.
  # Store optimisation is platform-specific (auto-optimise-store on Linux,
  # scheduled nix.optimise.automatic on macOS to avoid APFS hardlink issues).
  nix.gc.automatic = true;
  nix.gc.options = "--delete-older-than 14d";

  # I need to allow unfree packages so I can install proprietary software.
  # With `home-manager.useGlobalPkgs = true` this also applies to my HM packages.
  nixpkgs.config.allowUnfree = true;
}
