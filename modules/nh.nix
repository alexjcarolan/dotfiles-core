{
  flake.modules.homeManager.core =
    { config, ... }:
    {
      programs.nh = {
        enable = true;
        flake = "${config.home.homeDirectory}/Documents/life/code/dotfiles-core";
      };
    };
}
