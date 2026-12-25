# dotnix — nix-ld (run unpatched FHS binaries, e.g. Mason LSPs)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Mason (Neovim's LSP/DAP/linter installer) downloads prebuilt binaries that
# expect a standard glibc loader path, which NixOS doesn't have. nix-ld puts
# a shim at /lib64/ld-linux-* so they run. This has to be system-level
# because it writes to /lib64. If a server complains about a missing
# library, add it here.
#
# The toolchains Mason builds from source with (node/python/go/cargo) live in
# home/packages/dev.nix.

{ pkgs, ... }:

{
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib # libstdc++: needed by a lot of Mason language servers
      zlib # compression, required by almost everything
      openssl # TLS for servers that talk to online registries
      curl # libcurl for networking tools
      icu # Unicode, used by some language servers
      libxml2
      libsecret # Antigravity keyring auth fallback
      glib
    ];
  };
}
