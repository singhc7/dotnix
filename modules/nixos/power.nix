# dotnix — Laptop power management (TLP)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

{ config, lib, ... }:

{
  # GNOME's power-profiles-daemon conflicts with TLP, so disable it automatically
  # whenever TLP is active. If a host sets `services.tlp.enable = false`, GNOME's
  # power-profiles-daemon re-enables cleanly on its own.
  services.power-profiles-daemon.enable = lib.mkIf config.services.tlp.enable false;

  services.tlp = {
    enable = lib.mkDefault true;
    settings = {
      # Max performance on AC, powersave on battery (works on both AMD and Intel;
      # desktops/VMs without batteries simply use the AC profile).
      CPU_SCALING_GOVERNOR_ON_AC = lib.mkDefault "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = lib.mkDefault "powersave";

      # Energy-performance preference (supported by both amd_pstate and intel_pstate).
      CPU_ENERGY_PERF_POLICY_ON_AC = lib.mkDefault "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = lib.mkDefault "power";

      # Charge thresholds (ThinkPad-style hardware only; others ignore it).
      # START_CHARGE_THRESH_BAT0 = 75;
      # STOP_CHARGE_THRESH_BAT0  = 80;
    };
  };

  # auto-cpufreq alternative (disable TLP if I use this):
  # services.auto-cpufreq.enable = true;
}
