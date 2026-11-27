{
  homeManager.modules.core = _: {
    programs.bat = {
      enable = true;
      config.pager = "builtin";
    };
  };
}
