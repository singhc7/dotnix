# dotnix — Opt-in services (all commented out)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# A parking lot for services I might want later. Uncomment to enable.

_:

{
  # --- OpenSSH daemon --------------------------------------------------
  # services.openssh.enable = true;

  # --- Podman (rootless, Docker-CLI compatible) ------------------------
  # Add "podman" to users.users.chahat.extraGroups for socket access.
  # virtualisation.podman = {
  #   enable = true;
  #   dockerCompat = true;
  #   defaultNetwork.settings.dns_enabled = true;
  # };

  # --- Docker (pick Podman OR Docker, not both) -----------------------
  # Add "docker" to extraGroups.
  # virtualisation.docker.enable = true;

  # --- Libvirt / VMs ---------------------------------------------------
  # Add "libvirtd" to extraGroups.
  # virtualisation.libvirtd.enable = true;
  # programs.virt-manager.enable = true;

  # --- Borg automated backup ------------------------------------------
  # Run `borg init` on the target repo first.
  # services.borgbackup.jobs.home = {
  #   paths = [ "/home/chahat" ];
  #   exclude = [ "/home/chahat/.cache" "/home/chahat/Downloads" ];
  #   repo = "/mnt/backup/borg";          # or "user@host:/path"
  #   encryption = {
  #     mode = "repokey-blake2";
  #     passCommand = "cat /etc/nixos/borg-passphrase";
  #   };
  #   compression = "auto,zstd";
  #   startAt = "daily";
  # };
}
