{ inputs, ... }:
{
  flake.modules.darwin.core =
    { config, ... }:
    {
      imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

      nix-homebrew = {
        enable = true;
        user = config.system.primaryUser;
      };

      homebrew = {
        enable = true;
        onActivation.cleanup = "zap";
      };
    };
}
