# dotnix — btop (resource monitor)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Portable settings live here; hardware-specific labels (custom_cpu_name,
# custom_gpu_name*) are layered in hosts/<name>/home.nix.

_:

{
  programs.btop = {
    enable = true;

    themes = {
      tokyo-night = ../config/btop/themes/tokyo-night.theme;
      catppuccin_mocha = ../config/btop/themes/catppuccin_mocha.theme;
      gruvbox_dark = ../config/btop/themes/gruvbox_dark.theme;
    };

    settings = {
      # --- Appearance ---
      color_theme = "tokyo-night";
      theme_background = false;
      truecolor = true;
      force_tty = false;
      rounded_corners = true;
      terminal_sync = true;
      clock_format = "%H:%M:%S";
      background_update = true;

      # --- Layout & graphs ---
      presets = "cpu:0:default,mem:0:default,net:0:default,proc:0:default cpu:0:default,mem:0:default,proc:0:default";
      shown_boxes = "cpu mem net proc";
      graph_symbol = "braille";
      graph_symbol_cpu = "default";
      graph_symbol_gpu = "default";
      graph_symbol_mem = "default";
      graph_symbol_net = "default";
      graph_symbol_proc = "default";
      update_ms = 1000;
      vim_keys = true;

      # --- Processes ---
      proc_sorting = "name";
      proc_reversed = false;
      proc_tree = true;
      proc_colors = true;
      proc_gradient = true;
      proc_per_core = true;
      proc_mem_bytes = true;
      proc_cpu_graphs = true;
      proc_info_smaps = false;
      proc_left = false;
      proc_filter_kernel = false;
      proc_aggregate = true;
      keep_dead_proc_usage = false;

      # --- CPU & GPU ---
      cpu_graph_upper = "Auto";
      cpu_graph_lower = "Auto";
      cpu_invert_lower = false;
      cpu_single_graph = true;
      cpu_bottom = false;
      show_uptime = true;
      show_cpu_watts = true;
      check_temp = true;
      cpu_sensor = "Auto";
      show_coretemp = true;
      cpu_core_map = "";
      temp_scale = "celsius";
      base_10_sizes = false;
      show_cpu_freq = true;
      freq_mode = "first";
      show_gpu_info = "On";
      nvml_measure_pcie_speeds = true;
      rsmi_measure_pcie_speeds = true;
      gpu_mirror_graph = true;
      shown_gpus = "nvidia amd";

      # --- Memory & disks ---
      disks_filter = "";
      mem_graphs = true;
      mem_below_net = false;
      zfs_arc_cached = true;
      show_swap = true;
      swap_disk = true;
      show_disks = true;
      only_physical = true;
      use_fstab = true;
      zfs_hide_datasets = false;
      disk_free_priv = false;
      show_io_stat = true;
      io_mode = true;
      io_graph_combined = false;
      io_graph_speeds = "";

      # --- Network ---
      net_download = 100;
      net_upload = 100;
      net_auto = false;
      net_sync = true;
      net_iface = "";
      base_10_bitrate = "Auto";

      # --- Battery & misc ---
      show_battery = true;
      selected_battery = "Auto";
      show_battery_watts = true;
      log_level = "WARNING";
      # Config is managed by Home Manager (read-only in /nix/store).
      save_config_on_exit = false;
    };
  };
}
