# dotnix — NixOS-specific Nix settings
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  # Weekly GC on NixOS (darwin uses `nix.gc.interval` instead). The shared
  # module sets `automatic` and the `--delete-older-than 14d` retention.
  nix.gc.dates = "weekly";

  # Note to self: packages come from the flake's pinned `nixpkgs` input
  # (nixos-26.11), not from legacy channels. `nix flake update` bumps them.
}
