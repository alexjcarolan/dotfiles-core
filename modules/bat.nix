{
  flake.modules.homeManager.core = _: {
    programs.bat = {
      enable = true;
      config.pager = "builtin";
    };
  };
}
