{ inputs, ... }:
{
  imports = [ inputs.git-hooks-nix.flakeModule ];

  perSystem =
    { lib, pkgs, ... }:
    {
      pre-commit = {
        # Required: treefmt-nix already adds the formatting check to `nix flake check`.
        check.enable = false;
        settings.hooks.flake-check = {
          enable = true;
          name = "nix flake check";
          entry = "${lib.getExe pkgs.nix} flake check";
          pass_filenames = false;
          always_run = true;
        };
      };
    };
}
