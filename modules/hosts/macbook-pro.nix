{ config, inputs, ... }:
let
  inherit (config) darwin homeManager;
in
{
  darwin.configurations.macbook-pro.module = {
    imports = [ darwin.modules.core ];

    nixpkgs.hostPlatform = "aarch64-darwin";
    system.primaryUser = "alexjcarolan";
    system.stateVersion = 6;

    home-manager.users.alexjcarolan = {
      imports = [
        homeManager.modules.core
        inputs.dotfiles-life.modules.homeManager.life
        inputs.dotfiles-work.modules.homeManager.work
      ];

      home.stateVersion = "26.05";
    };
  };
}
