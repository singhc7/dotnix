# dotnix — nix-index ("which package provides this binary?")
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Managed by Home Manager so NixOS, macOS, and OCI all get the same setup
# and zsh command-not-found integration.

_:

{
  programs.nix-index = {
    enable = true;
    enableZshIntegration = true;
  };
}
