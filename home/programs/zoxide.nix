# dotnix — zoxide (smart `cd` jumper)
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

_:

{
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  home.sessionVariables._ZO_MAXAGE = "10000";
}
