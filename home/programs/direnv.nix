# dotnix — direnv + nix-direnv
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Installs direnv and writes ~/.config/direnv/lib/hm-nix-direnv.sh so
# `use flake` / `use nix` in .envrc files are cached and fast.
#
# Eager `eval "$(direnv hook zsh)"` adds startup cost on every shell, so we
# disable HM's eager hook and install the lazy chpwd hook instead.

_:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = false;
  };

  programs.zsh.initContent = ''
    # --- direnv (lazy) ---
    # Defer hook installation until cwd actually has .envrc or .env.
    if command -v direnv >/dev/null 2>&1; then
      _direnv_lazy_load() {
        if [[ -f .envrc || -f .env ]]; then
          eval "$(direnv hook zsh)"
          add-zsh-hook -d chpwd _direnv_lazy_load
          unset -f _direnv_lazy_load
          _direnv_hook
        fi
      }
      autoload -Uz add-zsh-hook
      add-zsh-hook chpwd _direnv_lazy_load
      _direnv_lazy_load # handle case where shell starts inside an .envrc dir
    fi
  '';
}
