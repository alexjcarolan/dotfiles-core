{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (config) homeManager;
in
{
  options.homeManager = {
    modules.core = lib.mkOption {
      type = lib.types.deferredModule;
      # Required: Tag the class like flake.modules does so importing it outside home-manager fails.
      apply = module: {
        _class = "homeManager";
        imports = [ module ];
      };
      description = "Core home-manager configuration - extended by profiles.";
    };

    configurations = lib.mkOption {
      type = lib.types.attrsOf (
        lib.types.submodule (
          { name, ... }:
          {
            options = {
              system = lib.mkOption {
                type = lib.types.str;
                description = "System of this user.";
              };

              module = lib.mkOption {
                type = lib.types.deferredModule;
                description = "home-manager module of this user.";
              };
            };

            config.module =
              { config, pkgs, ... }:
              {
                # Required: Names are `<user>@<host>` as that is what the home-manager CLI looks up.
                home.username = lib.mkDefault (lib.head (lib.splitString "@" name));
                home.homeDirectory = lib.mkDefault (
                  if pkgs.stdenv.hostPlatform.isDarwin then
                    "/Users/${config.home.username}"
                  else
                    "/home/${config.home.username}"
                );

                # Required: Only standalone users switch with the home-manager CLI as nix-darwin switches the rest.
                programs.home-manager.enable = true;
              };
          }
        )
      );
      default = { };
      description = "home-manager users - each built into `homeConfigurations.<name>`.";
    };
  };

  config = {
    flake.homeConfigurations = lib.mapAttrs (
      _: user:
      inputs.home-manager.lib.homeManagerConfiguration {
        pkgs = inputs.nixpkgs.legacyPackages.${user.system};
        modules = [ user.module ];
      }
    ) homeManager.configurations;

    perSystem =
      { system, ... }:
      {
        checks = lib.mapAttrs (name: _: config.flake.homeConfigurations.${name}.activationPackage) (
          lib.filterAttrs (_: user: user.system == system) homeManager.configurations
        );
      };

    darwin.modules.core =
      { config, ... }:
      {
        imports = [ inputs.home-manager.darwinModules.home-manager ];

        # Required: nix-darwin home-manager module uses this for home.homeDirectory.
        users.users = lib.mapAttrs (name: _: { home = "/Users/${name}"; }) config.home-manager.users;

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "bak";
        };
      };
  };
}
