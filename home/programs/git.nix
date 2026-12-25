# dotnix — Git + delta diff pager
# Copyright (C) 2026  Chahatpreet Singh <c@chahat.dev>
# SPDX-License-Identifier: AGPL-3.0-or-later

# Writes ~/.config/git/config (XDG location; replaces ~/.gitconfig).

_:

{
  programs.git = {
    enable = true;

    # Sign commits and tags using my SSH key (sets gpg.format, user.signingkey,
    # commit.gpgsign, and tag.gpgsign).
    signing = {
      format = "ssh";
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
    };

    settings = {
      user = {
        name = "Chahatpreet Singh";
        email = "c@chahat.dev";
      };

      tag.sort = "-version:refname";
      init.defaultBranch = "main";
      fetch.prune = true;

      push = {
        autoSetupRemote = true;
        default = "simple";
      };

      pull.rebase = true;

      rebase = {
        autosquash = true;
        autostash = true;
      };

      rerere.enabled = true;
      column.ui = "auto";
      branch.sort = "-committerdate";

      diff = {
        algorithm = "histogram";
        colorMoved = "default";
        mnemonicPrefix = true;
        renames = "copies";
      };

      merge.conflictstyle = "zdiff3";
      core.editor = "nvim";

      alias = {
        st = "status -sb";
        co = "checkout";
        cob = "checkout -b";
        br = "branch";
        ci = "commit";
        amend = "commit --amend --no-edit";
        undo = "reset --soft HEAD~1";
        unstage = "restore --staged";
        last = "log -1 HEAD --stat";
        pushf = "push --force-with-lease";
        lg = "log --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit";
      };
    };
  };

  # Syntax-highlighted diff pager wired into Git automatically.
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };
}
