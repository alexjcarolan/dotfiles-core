{
  flake.modules.homeManager.macos = _: {
    targets.darwin.currentHostDefaults = {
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
