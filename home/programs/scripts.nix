# dotnix — Personal scripts (~/.local/bin/scripts)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Links scripts individually under ~/.local/bin/scripts so ~/.local/bin stays
# writable for tools like `agy`.

_:

{
  home.file.".local/bin/scripts" = {
    source = ../config/scripts;
    recursive = true;
  };

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/.local/bin/scripts"
    "$HOME/.npm-global/bin"
  ];
}
