{
  flake.modules.homeManager.core = _: {
    programs.nushell = {
      enable = true;
      loadSessionVariables = true;
      settings.show_banner = false;
      extraConfig = ''
        $env.config.history.path = null
      '';
    };
  };
}
