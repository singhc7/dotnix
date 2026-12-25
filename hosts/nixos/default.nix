# dotnix — NixOS host: Linux laptop ("nixos")
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as
# published by the Free Software Foundation, either version 3 of the
# License, or (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public
# License along with this program.  If not, see
# <https://www.gnu.org/licenses/>.

# What makes THIS machine unique. Reusable system concerns live in
# modules/nixos/*, and everything in my $HOME lives in home/ (wired up via
# Home Manager in flake.nix, with machine-specific bits in ./home.nix).

{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    # Pure `nh os switch .` uses ./hardware-configuration.nix (pure flakes
    # forbid reading outside the repo). On a brand-new NixOS machine before
    # adding its own host directory, `nh os switch . -H nixos -- --impure`
    # automatically picks up that machine's /etc/nixos/hardware-configuration.nix.
    (
      if (builtins ? currentSystem) && builtins.pathExists /etc/nixos/hardware-configuration.nix then
        /etc/nixos/hardware-configuration.nix
      else
        ./hardware-configuration.nix
    )
    ../../modules/nixos
  ];

  networking.hostName = lib.mkDefault "nixos";
  time.timeZone = lib.mkDefault "America/Winnipeg";
  i18n.defaultLocale = lib.mkDefault "en_CA.UTF-8";

  # ============================================================
  # USERS
  # ============================================================
  users.users.${config.dotnix.user} = {
    isNormalUser = true;
    description = "Chahatpreet Singh";
    # `video` lets me change brightness without sudo. Add "docker"/"libvirtd"
    # here if I enable those in modules/nixos/optional-services.nix.
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
    ];

    # zsh is my login shell (registered by programs.zsh.enable in shell.nix).
    shell = pkgs.zsh;

    # Intentionally empty: my packages are declared by Home Manager in
    # home/ (installed into /etc/profiles/per-user/<user> via useUserPackages).
  };

  # Initial install release; controls stateful defaults. Never bump this on
  # upgrades; packages follow the flake's nixpkgs input instead.
  system.stateVersion = "25.11";
}
