# dotnix — Reliability / performance
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  # Compressed in-RAM swap. Heavy browser tabs and LSP servers can swap
  # without grinding my SSD.
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # Kill runaway processes under memory pressure instead of locking up.
  # (On by default; I like it written down.)
  systemd.oomd.enable = true;

  # Weekly TRIM so the SSD can garbage-collect free blocks.
  services.fstrim.enable = true;
}
