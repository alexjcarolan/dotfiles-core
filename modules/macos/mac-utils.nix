{
  flake.modules.homeManager.macos =
    { pkgs, ... }:
    {
      home.packages = [ (pkgs.callPackage ../../pkgs/mac-utils.nix { }) ];
    };
}
