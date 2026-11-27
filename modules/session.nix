{
  flake.modules.homeManager.core =
    { config, ... }:
    {
      home.sessionPath = [ "${config.home.homeDirectory}/.local/bin" ];

      home.sessionVariables = {
        XDG_BIN_HOME = "${config.home.homeDirectory}/.local/bin";

        VISUAL = "vim";
        EDITOR = "vim";

        PSQLRC = "${config.xdg.configHome}/psql/psqlrc";
        PSQL_HISTORY = "${config.xdg.stateHome}/psql/history";
      };
    };
}
