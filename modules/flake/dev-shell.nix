{
  perSystem =
    { config, pkgs, ... }:
    {
      devShells.default = pkgs.mkShellNoCC {
        packages = [
          config.treefmt.build.wrapper
          config.pre-commit.settings.package
        ];
        shellHook = config.pre-commit.installationScript;
      };
    };
}
