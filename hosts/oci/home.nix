# dotnix — Standalone Home Manager: OCI Ubuntu ARM VM ("ubuntu")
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

# Headless CLI environment on my Oracle Cloud Infrastructure (OCI) Ubuntu VM.
# Imports the exact same shared home/ tree as my NixOS laptop and MacBook,
# layered with server-only tools below.

{ pkgs, ... }:

{
  imports = [
    ../../home
  ];

  home.username = "ubuntu";
  home.homeDirectory = "/home/ubuntu";

  # Display an orange "oci" badge in the Powerlevel10k prompt (works inside tmux too).
  home.sessionVariables.P10K_HOST_TAG = "oci";

  # Let standalone Home Manager manage its own CLI alongside `nh home switch`.
  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    difftastic # structural git diff tool
    syncthing # peer-to-peer sync with my other devices
    zrok # cloud tunneling / streaming
  ];

  # Initial Home Manager release on this host; don't bump on upgrades.
  home.stateVersion = "26.11";
}
