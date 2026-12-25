# dotnix — Per-program modules (package + config together)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Each program I migrate from ~/dotfiles gets its own file here (Phase 3).

_:

{
  imports = [
    ./direnv.nix
    ./tealdeer.nix
    ./aria2.nix
    ./mpv.nix
  ];
}
