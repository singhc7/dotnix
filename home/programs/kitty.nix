# dotnix — Kitty terminal emulator (desktop hosts only)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Imported by desktop hosts (hosts/nixos/home.nix, hosts/macbook/home.nix).
# On macOS, Homebrew manages the Kitty.app cask so we set `package = null`
# and let Home Manager write ~/.config/kitty/kitty.conf only.

{ lib, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    package = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin null;

    font = {
      name = "IBM Plex Mono";
      size = 15;
    };

    shellIntegration = {
      mode = "enabled";
      enableZshIntegration = true;
    };

    settings = {
      # --- Font ---
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      disable_ligatures = "cursor";
      modify_font = "cell_height 110%";

      # --- Cursor ---
      cursor_shape = "beam";
      cursor_beam_thickness = 1.6;
      cursor_blink_interval = 0.5;
      cursor_stop_blinking_after = 8.0;

      # --- Scrollback ---
      scrollback_lines = 20000;
      scrollback_pager_history_size = 64;
      scrollback_fill_enlarged_window = true;

      # --- Mouse ---
      copy_on_select = "clipboard";
      strip_trailing_spaces = "smart";
      mouse_hide_wait = 2.0;
      detect_urls = true;
      url_style = "curly";
      show_hyperlink_targets = true;

      # --- Bell ---
      enable_audio_bell = false;
      visual_bell_duration = 0.05;
      window_alert_on_bell = true;

      # --- Window ---
      remember_window_size = false;
      initial_window_width = "120c";
      initial_window_height = "32c";
      window_padding_width = 8;
      hide_window_decorations = false;
      confirm_os_window_close = 0;
      placement_strategy = "center";
      window_resize_step_cells = 2;
      window_resize_step_lines = 2;
      enabled_layouts = "splits,stack,tall";

      # --- Tabs (top) ---
      tab_bar_edge = "top";
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";
      tab_bar_min_tabs = 1;
      tab_activity_symbol = ''"● "'';
      tab_title_template = ''"{fmt.fg._1c1c1c}{index}: {title}"'';
      active_tab_title_template = ''"{fmt.fg._fcfcfc}{index}: {title}"'';
      tab_bar_margin_height = "0 0";

      # --- Shell / behavior ---
      allow_remote_control = "socket-only";
      # Abstract UNIX sockets (@kitty) are Linux-only; macOS uses a file socket.
      listen_on = if pkgs.stdenv.hostPlatform.isDarwin then "unix:/tmp/kitty" else "unix:@kitty";
      update_check_interval = 0;
      clipboard_control = "write-clipboard write-primary read-clipboard-ask read-primary-ask";
      allow_hyperlinks = true;
      term = "xterm-kitty";

      # --- Performance ---
      repaint_delay = 8;
      input_delay = 2;
      sync_to_monitor = true;

      # --- Theme: Adwaita darker ---
      # Upstream: https://github.com/ewal/kitty-adwaita/blob/main/adwaita_darker.conf
      background = "#000000";
      foreground = "#deddda";
      selection_background = "#1c1c1c";
      selection_foreground = "#c0bfbc";
      url_color = "#1a5fb4";
      wayland_titlebar_color = "system";
      macos_titlebar_color = "system";
      cursor = "#deddda";
      cursor_text_color = "#000000";
      active_border_color = "#1e1e1e";
      inactive_border_color = "#282828";
      bell_border_color = "#ed333b";
      visual_bell_color = "none";
      active_tab_background = "#101010";
      active_tab_foreground = "#fcfcfc";
      inactive_tab_background = "#1c1c1c";
      inactive_tab_foreground = "#b0afac";
      tab_bar_background = "none";
      tab_bar_margin_color = "none";

      color0 = "#000000";
      color1 = "#ed333b";
      color2 = "#57e389";
      color3 = "#ff7800";
      color4 = "#62a0ea";
      color5 = "#9141ac";
      color6 = "#5bc8af";
      color7 = "#deddda";
      color8 = "#9a9996";
      color9 = "#f66151";
      color10 = "#8ff0a4";
      color11 = "#ffa348";
      color12 = "#99c1f1";
      color13 = "#dc8add";
      color14 = "#93ddc2";
      color15 = "#f6f5f4";
    };

    keybindings = {
      # Tabs (single Alt modifier — no Shift required)
      "alt+t" = "new_tab_with_cwd";
      "alt+w" = "close_tab";
      "alt+]" = "next_tab";
      "alt+[" = "previous_tab";
      "alt+shift+]" = "move_tab_forward";
      "alt+shift+[" = "move_tab_backward";
      "alt+r" = "set_tab_title";
      "alt+1" = "goto_tab 1";
      "alt+2" = "goto_tab 2";
      "alt+3" = "goto_tab 3";
      "alt+4" = "goto_tab 4";
      "alt+5" = "goto_tab 5";
      "alt+6" = "goto_tab 6";
      "alt+7" = "goto_tab 7";
      "alt+8" = "goto_tab 8";
      "alt+9" = "goto_tab 9";

      # Windows / panes
      "alt+enter" = "new_window_with_cwd";
      "alt+x" = "close_window";
      "alt+\\" = "launch --location=vsplit --cwd=current";
      "alt+-" = "launch --location=hsplit --cwd=current";
      "alt+z" = "toggle_layout stack";
      "alt+left" = "neighboring_window left";
      "alt+right" = "neighboring_window right";
      "alt+up" = "neighboring_window up";
      "alt+down" = "neighboring_window down";

      # Font sizing
      "ctrl+equal" = "change_font_size all +1.0";
      "ctrl+minus" = "change_font_size all -1.0";
      "ctrl+0" = "change_font_size all 0";

      # Scrollback / hints
      "ctrl+shift+h" = "show_scrollback";
      "ctrl+shift+g" = "show_last_command_output";
      "ctrl+shift+e" = "kitten hints";
      "ctrl+shift+p>f" = "kitten hints --type path --program -";
      "ctrl+shift+p>l" = "kitten hints --type line --program -";
      "ctrl+shift+p>w" = "kitten hints --type word --program -";
      "ctrl+shift+p>h" = "kitten hints --type hash --program -";

      # Misc
      "ctrl+shift+u" = "kitten unicode_input";
      "ctrl+shift+f5" = "load_config_file";
      "ctrl+shift+escape" = "kitten kitty_shell window";
    };
  };
}
