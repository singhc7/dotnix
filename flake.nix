# dotnix — Multi-OS System Flake
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as
# published by the Free Software Foundation, either version 3 of the
# License, or (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public
# License along with this program. If not, see
# <https://www.gnu.org/licenses/>.

{
  description = "Chahat's Multi-OS System Flake";

  inputs = {
    # Pins my system package inputs to the 26.11 stable branch
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    # My macOS system management tool (pinned to match 26.11 stable)
    darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      # Force nix-darwin to use my nixpkgs input instead of downloading its own
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home Manager owns my user environment on every host:
    # NixOS module (laptop), nix-darwin module (macbook), standalone (OCI VM)
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      darwin,
      home-manager,
      ...
    }@inputs:
    let
      # Shared Home Manager module settings for NixOS and nix-darwin hosts.
      mkHomeModule = user: hostHome: {
        home-manager = {
          # Reuse the system's pkgs (and its allowUnfree) instead of evaluating nixpkgs twice.
          useGlobalPkgs = true;
          # Install HM packages into /etc/profiles/per-user/<user> (on PATH for all sessions).
          useUserPackages = true;
          # If HM would overwrite an unmanaged file, back it up to *.hm-bak instead of failing.
          backupFileExtension = "hm-bak";
          extraSpecialArgs = { inherit inputs; };
          users.${user} =
            { lib, pkgs, ... }:
            {
              imports = [ hostHome ];
              home.username = lib.mkDefault user;
              home.homeDirectory = lib.mkDefault (
                if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${user}" else "/home/${user}"
              );
            };
        };
      };

      # Reusable NixOS host builder. Adding a new Linux machine only requires
      # a minimal hosts/<name>/ directory (disk mounts + hostName/stateVersion)
      # and one entry below; `nh os switch .` auto-matches `$(hostname)`.
      mkNixosHost =
        {
          hostDir,
          user ? "chahat",
          system ? "x86_64-linux",
          homeModule ? (hostDir + "/home.nix"),
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            hostDir
            (
              { lib, ... }:
              {
                dotnix.user = lib.mkDefault user;
              }
            )
            home-manager.nixosModules.home-manager
            (mkHomeModule user homeModule)
          ];
        };
    in
    {
      # ============================================================
      # LINUX (NixOS)
      # ============================================================
      # Build & activate (system + Home Manager): nh os switch .
      nixosConfigurations."nixos" = mkNixosHost {
        hostDir = ./hosts/nixos;
      };

      # ============================================================
      # macOS (nix-darwin)
      # ============================================================
      # Build & activate (system + Home Manager): nh darwin switch .
      darwinConfigurations."macbook" = darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/macbook
          home-manager.darwinModules.home-manager
          (mkHomeModule "chahat" ./hosts/macbook/home.nix)
        ];
      };

      # ============================================================
      # UBUNTU (Standalone Home Manager on OCI ARM VM)
      # ============================================================
      # Build & activate: nh home switch .  (or: home-manager switch --flake .#ubuntu)
      homeConfigurations."ubuntu" = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "aarch64-linux";
          config.allowUnfree = true;
        };
        extraSpecialArgs = { inherit inputs; };
        modules = [
          ./hosts/oci/home.nix
        ];
      };
    };
}
