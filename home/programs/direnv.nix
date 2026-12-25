# dotnix — direnv + nix-direnv
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Installs direnv and writes ~/.config/direnv/direnvrc with the nix-direnv
# glue, so `use flake` / `use nix` in .envrc files are cached and fast.
# The shell hook itself is lazy-loaded by my zsh config (integrations.zsh),
# so HM doesn't need to inject one yet.

_:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
