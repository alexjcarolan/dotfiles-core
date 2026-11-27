{
  flake.modules.homeManager.core =
    { config, ... }:
    let
      inherit (config.xdg) cacheHome dataHome;
    in
    {
      xdg.enable = true;
      home.preferXdgDirectories = true;

      home.sessionVariables = {
        LESSHISTFILE = "-";
        PYTHON_HISTORY = "/dev/null";
        NPM_CONFIG_CACHE = "${cacheHome}/npm";
        CARGO_HOME = "${dataHome}/cargo";
        GRADLE_USER_HOME = "${dataHome}/gradle";
        ELM_HOME = "${cacheHome}/elm";
        MPLCONFIGDIR = "${cacheHome}/matplotlib";
      };

      home.file.".hushlogin".text = "";
    };
}
