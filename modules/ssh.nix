{
  flake.modules.homeManager.core = _: {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
    };
  };
}
