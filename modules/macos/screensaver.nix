{
  flake.modules.homeManager.core =
    { lib, pkgs, ... }:
    {
      targets.darwin.currentHostDefaults = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        "com.apple.screensaver" = {
          idleTime = 300;
          moduleDict = {
            moduleName = "Drift";
            path = "/System/Library/ExtensionKit/Extensions/Drift.appex";
            type = 0;
          };
        };
        "com.apple.ScreenSaver.Drift".ColorScheme = "reds";
      };
    };
}
