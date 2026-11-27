{
  flake.modules.homeManager.core =
    { lib, pkgs, ... }:
    {
      home.packages = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin [
        (pkgs.callPackage ../../pkgs/mac-utils.nix { })
      ];
    };
}
