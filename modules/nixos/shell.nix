# dotnix — System-side shell + programs that must stay at the system level
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

{ pkgs, ... }:

{
  programs = {
    # zsh must be enabled system-wide so it's registered in /etc/shells and can
    # be my login shell (`users.users.chahat.shell = pkgs.zsh`). I deliberately
    # DON'T enable the NixOS autosuggestion/syntax-highlighting modules because
    # antidote loads them; double-loading slows startup.
    zsh.enable = true;

    # Firefox stays a NixOS program for now (system policies / wrapper).
    # Candidate to move to HM `programs.firefox` later.
    firefox.enable = true;

    # nix-index: "which package provides this command?" plus a
    # command-not-found handler hooked into the *system* zshrc. It stays here
    # until my zsh config moves into Home Manager (Phase 3), because HM's
    # integration only hooks into an HM-managed zsh.
    # (Note: this does NOT provide the `,` comma runner; that's `pkgs.comma`.)
    nix-index = {
      enable = true;
      enableZshIntegration = true;
    };
    command-not-found.enable = false;

    # GnuPG agent (OPTIONAL): I sign commits with SSH, so this stays off.
    # gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };
    # mtr.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # TEMPORARY (until Phase 3 zsh migration): my ~/.config/zsh/.zshrc sources
    # /run/current-system/sw/share/antidote/antidote.zsh, which only exists if
    # antidote is a *system* package. HM's `programs.zsh.antidote` replaces this.
    antidote

    # Recovery safety net: always have git + an editor in the system profile,
    # even if my Home Manager generation is broken.
    git
    neovim
  ];
}
