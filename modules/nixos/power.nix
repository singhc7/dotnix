# dotnix — Laptop power management (TLP)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  # GNOME's power-profiles-daemon conflicts with TLP, so I pick TLP.
  # To go back: disable TLP below and flip this to true.
  services.power-profiles-daemon.enable = false;

  services.tlp = {
    enable = true;
    settings = {
      # Max performance on AC, powersave on battery.
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      # Energy-performance preference for my AMD CPU.
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      # Charge thresholds (ThinkPad-style hardware only; others ignore it).
      # START_CHARGE_THRESH_BAT0 = 75;
      # STOP_CHARGE_THRESH_BAT0  = 80;
    };
  };

  # auto-cpufreq alternative (disable TLP if I use this):
  # services.auto-cpufreq.enable = true;
}
