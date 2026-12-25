# dotnix — Per-program modules (package + config together)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Every host imports this set. Desktop-only program modules (e.g. kitty.nix)
# are imported from each desktop host's home.nix instead.

_:

{
  imports = [
    ./aria2.nix
    ./bat.nix
    ./btop.nix
    ./direnv.nix
    ./eza.nix
    ./fzf.nix
    ./git.nix
    ./mpv.nix
    ./neovim.nix
    ./nix-index.nix
    ./nnn.nix
    ./scripts.nix
    ./tealdeer.nix
    ./tmux.nix
    ./yt-dlp.nix
    ./zoxide.nix
    ./zsh.nix
  ];
}
