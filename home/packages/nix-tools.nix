# dotnix — Nix helpers + nixpkgs contributor toolkit (all hosts)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # --- Everyday Nix helpers ---
    nh # rebuild wrapper with diffs (`nh os switch`, `nh home switch`)
    nix-output-monitor # prettier build output
    nvd # package diff between generations
    nixfmt # official formatter (RFC 166)

    # --- nixpkgs contributor toolkit ---
    # Typical flow:
    #   1. `nixpkgs-review pr 12345`  review + build a PR in a sandbox
    #   2. `nix-update <attr>`        bump version + hash
    #   3. `nurl <url>`               generate a fetcher expression
    #   4. `nix-init <url>`           bootstrap a new derivation
    #   5. `nixfmt file.nix`          format
    #   6. `statix check .`           lint
    #   7. `deadnix .`                find unused bindings
    nixpkgs-review
    nix-update
    nurl
    nix-init
    statix
    deadnix
    nix-tree # interactive closure explorer
    nix-diff # diff two derivations
    nil # Nix LSP for nvim
    # nixd                  # alternative Nix LSP (richer, heavier)
    # vulnix                # scan closure for CVEs
    # editorconfig-checker  # nixpkgs CI uses this
  ];
}
