{
  flake.modules.darwin.core = _: {
    programs.zsh.enable = true;
    programs.bash.interactiveShellInit = "unset HISTFILE";
  };

  flake.modules.homeManager.core = _: {
    programs.nix-your-shell.enable = true;

    programs.zsh = {
      enable = true;

      history = {
        size = 10000;
        save = 0;
        ignoreAllDups = true;
        findNoDups = true;
        ignoreSpace = true;
      };

      prezto = {
        enable = true;
        color = true;
        caseSensitive = null;
        prompt.theme = null;
        pmodules = [
          "environment"
          "terminal"
          "editor"
          "history"
          "directory"
          "spectrum"
          "utility"
          "completion"
          "syntax-highlighting"
          "history-substring-search"
          "autosuggestions"
        ];
        syntaxHighlighting = {
          highlighters = [
            "main"
            "brackets"
            "pattern"
            "line"
            "root"
          ];
          styles.cursor-matchingbracket = "bold";
        };
        terminal.autoTitle = true;
        editor = {
          keymap = "emacs";
          dotExpansion = true;
        };
      };

      initContent = ''
        # Options
        unsetopt correct
        unsetopt correct_all
        unsetopt extended_glob

        # Bindings
        bindkey '^[[1;3C' forward-word
        bindkey '^[[1;3D' backward-word
        bindkey '^[[1;9C' end-of-line
        bindkey '^[[1;9D' beginning-of-line

        # Aliases
        unalias -a
      '';

      shellAliases = {
        cat = "bat";
        claude = "caffeinate -i claude";
        cp = "cp -i";
        grep = "rg";
        la = "ls -A1 --color=auto";
        ll = "ls -Al --color=auto";
        ln = "ln -i";
        ls = "ls -1 --color=auto";
        md = "mkdir -p";
        mv = "mv -i";
        pd = "pwd";
        rd = "rmdir -p";
        rm = "rm -i";
      };
    };
  };
}
