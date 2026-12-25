# dotnix — Shared Home Manager entrypoint
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# This is the ONE place my user environment is defined. Every host imports
# it (NixOS + nix-darwin via the HM module, OCI via standalone HM) and then
# layers its own hosts/<name>/home.nix on top for machine-specific bits.
#
# Rule of thumb for what goes where:
#   home/packages/   tools I want on my PATH
#   home/programs/   one file per program = its package + its config
#   home/config/     raw config files used verbatim (nvim lua, p10k, …)
#
# OS differences use `lib.mkIf pkgs.stdenv.hostPlatform.isLinux` / `.isDarwin` inline
# instead of separate per-OS copies.

_:

{
  imports = [
    ./packages/cli.nix
    ./packages/dev.nix
    ./packages/nix-tools.nix
    ./programs
  ];

  # Let Home Manager manage XDG base dirs (~/.config, ~/.local/share, …).
  xdg.enable = true;
}
