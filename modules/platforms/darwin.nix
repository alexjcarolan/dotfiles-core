{
  config,
  inputs,
  lib,
  self,
  ...
}:
{
  options.darwin = {
    modules.core = lib.mkOption {
      type = lib.types.deferredModule;
      # Required: Tag the class like flake.modules does so importing it outside nix-darwin fails.
      apply = module: {
        _class = "darwin";
        imports = [ module ];
      };
      description = "Core nix-darwin configuration - extended by profiles.";
    };

    configurations = lib.mkOption {
      type = lib.types.attrsOf (
        lib.types.submodule (
          { name, ... }:
          {
            options.module = lib.mkOption {
              type = lib.types.deferredModule;
              description = "nix-darwin module of this machine.";
            };

            config.module =
              { config, ... }:
              let
                user = config.system.primaryUser;
              in
              {
                networking = {
                  computerName = lib.mkDefault name;
                  localHostName = lib.mkDefault name;
                  hostName = lib.mkDefault name;
                };

                system.configurationRevision = self.rev or self.dirtyRev or null;

                # Required: Run after home-manager activation as it also writes defaults in postActivation.
                system.activationScripts.postActivation.text = lib.mkAfter ''
                  launchctl asuser "$(id -u -- ${user})" sudo --user=${user} -- \
                    /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
                '';
              };
          }
        )
      );
      default = { };
      description = "nix-darwin machines - each built into `darwinConfigurations.<name>`.";
    };
  };

  config = {
    flake.darwinConfigurations = lib.mapAttrs (
      _: machine: inputs.nix-darwin.lib.darwinSystem { modules = [ machine.module ]; }
    ) config.darwin.configurations;

    perSystem =
      { system, ... }:
      {
        checks = lib.mapAttrs (_: configuration: configuration.system) (
          lib.filterAttrs (
            _: configuration: configuration.config.nixpkgs.hostPlatform.system == system
          ) config.flake.darwinConfigurations
        );
      };
  };
}
