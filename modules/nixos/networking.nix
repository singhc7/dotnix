# dotnix — Networking
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Hostname lives in the host file; this is the shared networking policy.
# Service-specific firewall ports live next to their service (e.g. syncthing.nix).

_:

{
  # I need NetworkManager enabled for easy Wi-Fi and ethernet management.
  networking.networkmanager.enable = true;

  # networking.wireless.enable = true;  # wpa_supplicant instead of NetworkManager
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # --- Tailscale (OPTIONAL) --------------------------------------------
  # Mesh VPN to reach this laptop from my other devices. After rebuilding,
  # run `sudo tailscale up` to log in.
  # services.tailscale.enable = true;

  # --- Avahi / mDNS (OPTIONAL) -----------------------------------------
  # Lets `.local` hostnames resolve on my LAN (e.g. `ssh laptop.local`).
  # services.avahi = {
  #   enable = true;
  #   nssmdns4 = true;
  #   openFirewall = true;
  # };

  # The firewall is on by default. To disable it entirely:
  # networking.firewall.enable = false;
}
