{ config, inputs, ... }:
let
  inherit (config.flake.modules) homeManager;
in
{
  flake.modules.darwin.core =
    { config, ... }:
    let
      user = config.system.primaryUser;
    in
    {
      imports = [ inputs.home-manager.darwinModules.home-manager ];

      # Required: nix-darwin home-manager module uses this for home.homeDirectory.
      users.users.${user}.home = "/Users/${user}";

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "bak";
        users.${user}.imports = [
          homeManager.core
          homeManager.macos
        ];
      };
    };
}
