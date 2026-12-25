# dotnix — fzf (command-line fuzzy finder)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  programs.fzf = {
    enable = true;
    # Replaces manual Nix store sourcing of key-bindings.zsh & completion.zsh.
    enableZshIntegration = true;

    # Use fd instead of find (faster, respects .gitignore).
    defaultCommand = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git";

    defaultOptions = [
      "--multi"
      "--height 40%"
      "--layout=reverse"
      "--border"
      "--prompt='λ '"
      "--pointer='▶'"
      "--marker='✓'"
    ];

    # Adwaita darker — matches kitty theme
    colors = {
      fg = "#deddda";
      bg = "#000000";
      hl = "#62a0ea";
      "fg+" = "#f6f5f4";
      "bg+" = "#1c1c1c";
      "hl+" = "#99c1f1";
      info = "#5bc8af";
      prompt = "#57e389";
      pointer = "#ed333b";
      marker = "#57e389";
      spinner = "#9141ac";
      header = "#9a9996";
    };

    fileWidget = {
      command = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git";
      # Scoped to Ctrl+T so bat doesn't error on directory pickers like Alt+C.
      options = [ "--preview 'bat --color=always --style=numbers --line-range :500 {}'" ];
    };

    changeDirWidget.command = "fd --type d --strip-cwd-prefix --hidden --follow --exclude .git";
  };

  # Custom fzf helper functions (moved from fzf.zsh)
  programs.zsh.initContent = ''
    # fe [QUERY] - Edit the selected file(s) with default editor (nvim)
    fe() {
      local files
      IFS=$'\n' files=($(fzf --query="$1" --multi --select-1 --exit-0))
      [[ -n "$files" ]] && ''${EDITOR:-nvim} "''${files[@]}"
    }

    # fps - list processes and kill selected (multi-select supported)
    fps() {
      local pid
      pid=$(ps -ef | sed 1d | fzf -m | awk '{print $2}')
      if [[ -n "$pid" ]]; then
        echo "$pid" | xargs kill -"''${1:-9}"
      fi
    }

    # fgl - browse git log and copy selected commit hash to clipboard
    fgl() {
      local commits commit
      commits=$(git log --graph --color=always --format="%C(auto)%h%d %s %C(black)%C(bold)%cr" "$@" | \
        fzf --ansi --no-sort --reverse --multi --bind 'ctrl-s:toggle-sort' \
          --header 'CTRL-S toggle sort | ENTER copies hash' \
          --preview 'git show --color=always $(echo {} | grep -o "[a-f0-9]\{7\}" | head -1)' \
          --preview-window=right:60%)
      if [[ -n "$commits" ]]; then
        commit=$(echo "$commits" | grep -o "[a-f0-9]\{7\}" | head -1)
        if [[ -n "''${WAYLAND_DISPLAY:-}" ]] && command -v wl-copy >/dev/null 2>&1; then
          printf '%s' "$commit" | wl-copy
        elif command -v pbcopy >/dev/null 2>&1; then
          printf '%s' "$commit" | pbcopy
        elif [[ -n "''${DISPLAY:-}" ]] && command -v xclip >/dev/null 2>&1; then
          printf '%s' "$commit" | xclip -in -selection clipboard
        fi
        echo "Copied $commit to clipboard"
      fi
    }

    # fgb - fuzzy switch git branch
    fgb() {
      local branch
      branch=$(git branch --all --sort=-committerdate --format='%(refname:short)' | \
        fzf --reverse --preview 'git log --oneline --graph --color=always -20 {1}' \
          --header 'Switch branch')
      if [[ -n "$branch" ]]; then
        git checkout "''${branch#remotes/origin/}"
      fi
    }
  '';
}
