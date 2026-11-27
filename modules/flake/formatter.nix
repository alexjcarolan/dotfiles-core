{ inputs, ... }:
{
  imports = [ inputs.treefmt-nix.flakeModule ];

  perSystem.treefmt = {
    projectRootFile = "flake.nix";
    programs = {
      deadnix.enable = true;
      statix.enable = true;
      nixfmt.enable = true;
    };
    # Required: deadnix and statix rewrite code, so nixfmt must run last.
    settings.formatter = {
      deadnix.priority = 1;
      statix.priority = 2;
      nixfmt.priority = 3;
    };
  };
}
