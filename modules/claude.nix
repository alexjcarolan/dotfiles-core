{ inputs, ... }:
{
  flake.modules.homeManager.core =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      programs.zsh.shellAliases.claude = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin "caffeinate -i claude";

      programs.claude-code = {
        enable = true;
        package =
          (import inputs.nixpkgs-unstable {
            inherit (pkgs.stdenv.hostPlatform) system;
            config.allowUnfreePredicate = pkg: lib.getName pkg == "claude-code";
          }).claude-code;
        # Required: preferXdgDirectories would otherwise move this to ~/.config/claude.
        configDir = "${config.home.homeDirectory}/.claude";
        mutableSettings = true;
        context = ./claude/CLAUDE.md;
        commands.q = ./claude/commands/q.md;
        settings = {
          alwaysThinkingEnabled = true;
          awaySummaryEnabled = false;
          cleanupPeriodDays = 99999;
          editorMode = "normal";
          modelSettings.claude-opus-5-5.effortLevel = "xhigh";
          outputStyle = "Explanatory";
          permissions = {
            ask = [
              "Bash(git add:*)"
              "Bash(git commit:*)"
              "Bash(git push:*)"
              "Bash(git merge:*)"
              "Bash(git rebase:*)"
            ];
            defaultMode = "auto";
          };
          preferredNotifChannel = "terminal_bell";
          sandbox.filesystem.allowWrite = [ "~/.claude/projects" ];
          skipWorkflowUsageWarning = true;
          theme = "dark";
          tui = "fullscreen";
        };
      };
    };
}
