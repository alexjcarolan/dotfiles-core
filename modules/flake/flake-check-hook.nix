{
  perSystem =
    { lib, pkgs, ... }:
    {
      pre-commit.settings.hooks.flake-check = {
        enable = true;
        name = "nix flake check";
        entry = "${lib.getExe pkgs.nix} flake check";
        pass_filenames = false;
        always_run = true;
      };
    };
}
