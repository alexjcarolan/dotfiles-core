{
  flake.modules.homeManager.core =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.programs.claude-code;
      settingsFile = "${cfg.configDir}/settings.json";
      settings = (pkgs.formats.json { }).generate "claude-code-settings.json" (
        cfg.settings // { "$schema" = "https://json.schemastore.org/claude-code-settings.json"; }
      );
    in
    {
      programs.claude-code = {
        enable = true;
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

      # Required: Claude Code writes settings.json itself so merge rather than link.
      home.file.${settingsFile}.enable = false;
      home.activation.claudeSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
        file=${lib.escapeShellArg settingsFile}
        if [ -L "$file" ]; then run rm "$file"; fi
        if [ ! -s "$file" ]; then echo '{}' > "$file"; fi
        ${lib.getExe pkgs.jq} --slurpfile nix ${settings} '. * $nix[0]' "$file" > "$file.tmp"
        run mv "$file.tmp" "$file"
      '';
    };
}
