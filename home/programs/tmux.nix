# dotnix — tmux (terminal multiplexer)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  programs.tmux = {
    enable = true;

    prefix = "C-a";
    mouse = true;
    baseIndex = 1; # sets both base-index and pane-base-index to 1
    historyLimit = 50000;
    escapeTime = 10; # fixes lag in Neovim
    focusEvents = true;
    terminal = "tmux-256color";
    keyMode = "vi";
    customPaneNavigationAndResize = true; # h/j/k/l nav + H/J/K/L resize
    resizeAmount = 5;
    sensibleOnTop = false;

    extraConfig = ''
      # Automatically renumber windows when one is closed
      set -g renumber-windows on

      # True color support
      set -ag terminal-overrides ",xterm-256color:RGB"

      # ==========================
      # Key Bindings
      # ==========================

      # Easy config reload
      bind r source-file ~/.config/tmux/tmux.conf \; display-message "tmux.conf reloaded."

      # Easier window splitting (using current path)
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      unbind '"'
      unbind %

      # Open new windows in the current path
      bind c new-window -c "#{pane_current_path}"

      # Toggle last window
      bind Tab last-window

      # Toggle pane synchronization
      bind y set-window-option synchronize-panes

      # Skip kill pane/window confirmation
      bind x kill-pane
      bind X kill-window

      # Break pane into a new window (background)
      bind ! break-pane -d
      # Join pane from another window (pull into current)
      bind @ join-pane -h

      # Swap panes
      bind > swap-pane -D
      bind < swap-pane -U

      # ==========================
      # Copy Mode (Vim style)
      # ==========================

      bind-key -T copy-mode-vi v send-keys -X begin-selection
      bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
      bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'if [ -n "$WAYLAND_DISPLAY" ] && command -v wl-copy >/dev/null 2>&1; then wl-copy; elif command -v pbcopy >/dev/null 2>&1; then pbcopy; elif [ -n "$DISPLAY" ] && command -v xclip >/dev/null 2>&1; then xclip -in -selection clipboard; fi'

      # ==========================
      # Session & Popup Management
      # ==========================

      # Fuzzy find and switch sessions (requires fzf)
      bind C-f display-popup -E "tmux list-sessions | fzf --reverse --header 'Switch Session' | cut -d: -f1 | xargs tmux switch-client -t"

      # Floating popup scratchpad (M-p for generic shell)
      bind -n M-p display-popup -d "#{pane_current_path}" -E "$SHELL"

      # Create new session and prompt for name
      bind S command-prompt -p "New Session Name:" "new-session -A -s '%%'"

      # ==========================
      # Status Bar & UI
      # ==========================

      # Auto-rename windows to current directory
      set-option -g status-interval 5
      set-option -g automatic-rename on
      set-option -g automatic-rename-format '#{b:pane_current_path}'

      # Status bar design
      set -g status-style "bg=default,fg=#c0caf5"
      set -g status-left-length 40
      set -g status-left "#[fg=#82aaff,bold] #S #[fg=#c0caf5]| "
      set -g status-right "#[fg=#ffc777]%H:%M #[fg=#c3e88d]%d-%b-%y "

      # Window status formatting
      set -g window-status-format " #I:#W "
      set -g window-status-current-style "fg=#16161e,bg=#82aaff,bold"
      set -g window-status-current-format " #I:#W "

      # Message styling
      set -g message-style "fg=#ffc777,bg=#16161e,bold"

      # Pane border styling
      set -g pane-border-style "fg=#414868"
      set -g pane-active-border-style "fg=#82aaff"
    '';
  };
}
