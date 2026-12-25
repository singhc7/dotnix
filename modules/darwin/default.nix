# dotnix — nix-darwin system modules
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# System-level macOS concerns (Lix, GC schedule, Homebrew casks, fonts).
# Everything under $HOME lives in ../../home and is applied via Home Manager.

_:

{
  imports = [
    ../shared/nix.nix
    ../shared/fonts.nix
    ./nix.nix
    ./homebrew.nix
  ];
}
