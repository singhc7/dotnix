# dotnix — NixOS system modules
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Everything here is *system-level*: things that need root, a daemon, kernel
# access, or that must exist before any user logs in. Anything that lives in
# my $HOME (CLI tools, dotfiles, user apps) belongs in ../../home instead.

_:

{
  imports = [
    ../shared/nix.nix
    ../shared/fonts.nix
    ./nix.nix
    ./boot.nix
    ./networking.nix
    ./desktop-gnome.nix
    ./audio.nix
    ./bluetooth.nix
    ./power.nix
    ./performance.nix
    ./shell.nix
    ./nix-ld.nix
    ./syncthing.nix
    ./keyd.nix
    ./optional-services.nix
  ];
}
