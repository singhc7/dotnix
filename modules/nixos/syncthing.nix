# dotnix — Syncthing (peer-to-peer file sync)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# UI at http://localhost:8384. Kept as a NixOS system service for now;
# candidate to move to HM `services.syncthing` so all hosts share one module.

{ config, ... }:

let
  user = config.dotnix.user;
  homeDir = config.users.users.${user}.home;
in
{
  services.syncthing = {
    enable = true;
    inherit user;
    dataDir = homeDir;
    configDir = "${homeDir}/.config/syncthing";

    # false = devices/folders I add in the web UI survive rebuilds. If true,
    # I'd have to declare every device/folder here or they get wiped.
    overrideDevices = false;
    overrideFolders = false;
  };

  # 22000 TCP/UDP: encrypted sync traffic
  # 21027 UDP:     local discovery
  # 8384 TCP:      admin UI (intentionally NOT opened)
  networking.firewall.allowedTCPPorts = [ 22000 ];
  networking.firewall.allowedUDPPorts = [
    22000
    21027
  ];
}
