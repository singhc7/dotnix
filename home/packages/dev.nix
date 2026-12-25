# dotnix — Development toolchains (all hosts)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Global toolchains so Mason in Neovim can build LSPs/linters from source and
# `make` works out of the box. Per-project versions belong in devshells via
# direnv (`use flake`).

{ lib, pkgs, ... }:

{
  home.packages =
    with pkgs;
    [
      # --- Build essentials ---
      clang-tools # clangd, clang-format, …
      gnumake
      pkg-config

      # --- Mason / Neovim toolchain ---
      nodejs_22 # typescript-language-server, prettier, eslint_d
      python3 # pyright, ruff, debugpy
      go # gopls, golangci-lint, delve
      cargo # rust-analyzer + many Mason tools
      rustc # paired with cargo
      tree-sitter # nvim-treesitter `:TSUpdate` calls this

      # --- Java (default OpenJDK = latest LTS in this channel) ---
      jdk
      maven # `mvn`
      gradle
      # jdt-language-server     # if I'd rather not let Mason manage it
      # google-java-format
      # checkstyle

      # --- Other languages: prefer per-project devshells ---
      # rustup  zig  ghc  ruby  kotlin  scala
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      gcc # macOS uses the Xcode CLT compiler
    ];
}
