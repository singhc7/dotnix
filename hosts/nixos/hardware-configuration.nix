# dotnix — NixOS configuration for a Linux laptop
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

# Machine-specific disk mounts for host "nixos".
# Portable hardware detection (firmware, AMD+Intel microcode, initrd storage/VM
# drivers, KVM auto-loading) lives in modules/nixos/hardware.nix so this file
# only contains what pure Nix flakes cannot discover at eval time: disk UUIDs.
{ lib, ... }:

{
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/b2d8d443-b1c6-4b5f-bfcf-ba0d767bbf71";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/9B9D-D7CD";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/ddc6fff2-38f3-41f7-90ca-fe6ea623e3ea"; }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
