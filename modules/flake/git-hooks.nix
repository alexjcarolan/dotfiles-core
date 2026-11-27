{ inputs, ... }:
{
  imports = [ inputs.git-hooks-nix.flakeModule ];

  perSystem =
    { config, ... }:
    {
      pre-commit = {
        # Required: treefmt-nix already adds the formatting check to `nix flake check`.
        check.enable = false;
        settings.hooks.treefmt = {
          enable = true;
          packageOverrides.treefmt = config.treefmt.build.wrapper;
        };
      };
    };
}
