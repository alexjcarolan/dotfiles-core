{
  config,
  inputs,
  lib,
  self,
  ...
}:
let
  inherit (config.flake.modules) darwin;
in
{
  flake.darwinConfigurations.alexjcarolan-mbp = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      darwin.core
      inputs.dotfiles-life.modules.darwin.life
      inputs.dotfiles-work.modules.darwin.work
      (
        { config, ... }:
        {
          nixpkgs.hostPlatform = "aarch64-darwin";
          system.primaryUser = "alexjcarolan";
          system.stateVersion = 6;
          home-manager.users.${config.system.primaryUser}.home.stateVersion = "26.05";
          system.configurationRevision = self.rev or self.dirtyRev or null;

          networking = {
            computerName = "alexjcarolan-mbp";
            localHostName = "alexjcarolan-mbp";
            hostName = "alexjcarolan-mbp";
          };
        }
      )
    ];
  };

  perSystem =
    { system, ... }:
    {
      checks = lib.optionalAttrs (system == "aarch64-darwin") {
        alexjcarolan-mbp = config.flake.darwinConfigurations.alexjcarolan-mbp.system;
      };
    };
}
