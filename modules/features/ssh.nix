{
  homeManager.modules.core = _: {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
    };
  };
}
