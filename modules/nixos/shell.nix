# dotnix — System-side shell + programs that must stay at the system level
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

{ pkgs, ... }:

{
  programs = {
    # zsh must be enabled system-wide so it's registered in /etc/shells and can
    # be my login shell (`users.users.chahat.shell = pkgs.zsh`). All interactive
    # zsh config, plugins, and nix-index integration live in home/programs/.
    zsh.enable = true;

    # Firefox stays a NixOS program for now (system policies / wrapper).
    # Candidate to move to HM `programs.firefox` later.
    firefox.enable = true;

    # Disable legacy command-not-found so it doesn't fight HM's nix-index.
    command-not-found.enable = false;

    # GnuPG agent (OPTIONAL): I sign commits with SSH, so this stays off.
    # gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };
    # mtr.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # Recovery safety net: always have git + an editor in the system profile,
    # even if my Home Manager generation is broken.
    git
    neovim
  ];
}
