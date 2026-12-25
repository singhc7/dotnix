# dotnix — Homebrew (macOS GUI casks & Syncthing service)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Lets nix-darwin keep Homebrew casks/brews declarative. CLI tools live in
# Home Manager (home/) instead of Homebrew.

_:

{
  homebrew = {
    enable = true;

    # Temporarily "none" due to an upstream cleanup breakage; normally "zap".
    onActivation.cleanup = "none";

    # Install GUI casks into ~/Applications so this shared Mac stays isolated
    # from other user accounts.
    caskArgs.appdir = "~/Applications";

    casks = [
      "antigravity"
      "adobe-acrobat-pro"
      "karabiner-elements"
      "keepassxc"
      "kitty"
      "libreoffice"
      "thunderbird"
      "zen"
    ];

    brews = [
      {
        name = "syncthing";
        # Keep the daemon alive and only restart when darwin-rebuild upgrades it.
        restart_service = "changed";
      }
    ];
  };
}
