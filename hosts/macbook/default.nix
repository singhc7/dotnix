# dotnix — nix-darwin host: Apple Silicon Mac ("macbook")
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

# System-level macOS config only. Reusable Darwin modules live in
# modules/darwin/*, and everything in my $HOME (CLI packages + dotfiles) is
# managed by Home Manager via ./home.nix (wired up in flake.nix).

{ pkgs, ... }:

{
  imports = [
    ../../modules/darwin
  ];

  # ============================================================
  # USERS & SHELL
  # ============================================================
  users.users.chahat = {
    name = "chahat";
    home = "/Users/chahat";
    description = "Chahatpreet Singh";
    shell = pkgs.zsh;
    # Packages are intentionally empty here: Home Manager installs my per-user
    # toolkit into /etc/profiles/per-user/chahat via `useUserPackages = true`,
    # keeping other user accounts on this shared Mac untouched.
  };

  # Register zsh at the system level; interactive config lives in home/programs/zsh.nix.
  programs.zsh.enable = true;

  # ============================================================
  # SYSTEM SETTINGS
  # ============================================================
  # Initial install state version; never bump on upgrades.
  system.stateVersion = 5;

  # Primary user for Homebrew permissions and per-user defaults.
  system.primaryUser = "chahat";
}
