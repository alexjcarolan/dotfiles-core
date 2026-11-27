{
  flake.modules.homeManager.core = _: {
    programs.nushell = {
      enable = true;
      settings.show_banner = false;
      extraConfig = ''
        $env.config.history.path = null
      '';
    };
  };
}
