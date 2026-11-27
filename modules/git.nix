{
  flake.modules.homeManager.core = _: {
    programs.git = {
      enable = true;
      lfs.enable = true;

      settings = {
        advice.defaultBranchName = false;
        alias = {
          base = ''!git merge-base origin/main HEAD | xargs git branch -f "base"'';
          oops = "!git commit -a --amend --no-edit";
          open = ''!git remote get-url origin | sed -E "s#git@([^:]+):(.+)\.git#https://\1/\2#" | xargs open'';
          temp = ''!git commit --no-verify -a -m "temp: fixup" && git branch "temp"'';
          tidy = ''!git worktree list | awk 'NR>1{print $1}' | xargs -r -n1 git worktree remove -ff && git worktree prune >/dev/null && git fetch --prune >/dev/null && git branch | grep -Ev "^[*+]|^  main$" | xargs -r git branch -D'';
          view = ''![ "$1" = "-i" ] && git-igitt --local --style round || git-graph --local --style round'';
          wipe = "!git reset --hard && git clean -fd";
        };
        branch = {
          autoSetupMerge = "simple";
          sort = "-committerdate";
        };
        diff = {
          algorithm = "histogram";
          colorMoved = "default";
          mnemonicPrefix = true;
        };
        fetch = {
          all = true;
          prune = true;
          pruneTags = true;
        };
        format.pretty = "oneline";
        log.abbrevCommit = true;
        merge = {
          autoStash = true;
          conflictStyle = "zdiff3";
        };
        pull.rebase = true;
        push.autoSetupRemote = true;
        rebase = {
          autoSquash = true;
          autoStash = true;
          updateRefs = true;
        };
        tag.sort = "version:refname";
      };
    };

    programs.delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        hyperlinks = true;
        navigate = true;
        side-by-side = true;
      };
    };
  };
}
