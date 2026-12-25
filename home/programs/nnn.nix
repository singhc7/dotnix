# dotnix — nnn (terminal file manager)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

{ config, pkgs, ... }:

{
  programs.nnn = {
    enable = true;
    # Rebuild nnn with Nerd Font icons compiled in.
    package = pkgs.nnn.override { withNerdIcons = true; };

    plugins = {
      src = ../config/nnn/plugins;
      # Keybindings passed via wrapped NNN_PLUG:
      # o: fzopen, n: nuke, r: rclone, m: nmount, z: autojump, t: trash
      mappings = {
        o = "fzopen";
        n = "nuke";
        r = "rclone";
        m = "nmount";
        z = "autojump";
        t = "trash";
      };
    };
  };

  home.sessionVariables = {
    NNN_OPTS = "adeH"; # detail mode, use EDITOR, show hidden
    NNN_ICONS = "1";
    NNN_TMPFILE = "${config.xdg.configHome}/nnn/.lastd";
    NNN_COLORS = "2"; # 16 colors matched to terminal ANSI palette
    NNN_FCOLORS = "c1e2272e006033f7c6d6abc4";
  };

  # CD on quit wrapper (`n`)
  programs.zsh.initContent = ''
    n() {
      # Block nesting of nnn in subshells
      if [[ -n "$NNNLVL" && "''${NNNLVL:-0}" -ge 1 ]]; then
        echo "nnn is already running"
        return
      fi

      nnn "$@"

      if [[ -f "$NNN_TMPFILE" ]]; then
        . "$NNN_TMPFILE"
        rm -f "$NNN_TMPFILE" >/dev/null
      fi
    }
  '';
}
