# dotnix — Keyboard remapping (keyd)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# keyd works at the evdev level (below X11/Wayland), so it must be a system
# service. Mirrors my Karabiner-Elements setup on macOS.

_:

{
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {

        main = {
          # [Ctrl] Caps Lock → Escape (tap) / Control (hold)
          capslock = "overload(control, esc)";

          # [Hyper] Right Alt → Right Alt (tap) / Hyper layer (hold)
          rightalt = "overload(hyper, rightalt)";
        };

        # The Hyper layer: navigation and media controls
        hyper = {
          # [Nav] Vim-style arrows
          h = "left";
          j = "down";
          k = "up";
          l = "right";

          # [Nav] Long-distance nav
          u = "home";
          i = "pagedown";
          o = "pageup";
          p = "end";

          # [Edit] Forward delete
          backspace = "delete";

          # [Media] Volume controls
          "," = "volumedown";
          "." = "volumeup";
          "/" = "mute";
        };

        # [Mod] Left ⇧ + Right ⇧ → Caps Lock toggle
        chords = {
          "leftshift+rightshift" = "capslock";
        };

        # [Safety] Hold Alt+Q to quit (350ms)
        alt = {
          q = "timeout(macro(), 350, A-q)";
        };

      };
    };
  };
}
