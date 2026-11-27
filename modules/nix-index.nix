{ inputs, ... }:
{
  flake.modules.homeManager.core = {
    imports = [ inputs.nix-index-database.homeModules.nix-index ];

    programs.nix-index.enable = true;
    programs.nix-index-database.comma.enable = true;
  };
}
