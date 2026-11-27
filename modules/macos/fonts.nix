{
  flake.modules.homeManager.core =
    { lib, pkgs, ... }:
    {
      # Required: home-manager copies fonts in home.packages to ~/Library/Fonts/HomeManager.
      home.packages = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin [
        pkgs.roboto-mono
        pkgs.nerd-fonts.roboto-mono
      ];
    };
}
