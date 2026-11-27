{
  darwin.modules.core = _: {
    # Required: power.sleep.display uses systemsetup which only configures display sleep when charging.
    system.activationScripts.postActivation.text = ''
      pmset -a displaysleep 10
    '';
  };

  homeManager.modules.core =
    { lib, pkgs, ... }:
    {
      targets.darwin.currentHostDefaults = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        "com.apple.screensaver".idleTime = 120;
      };
    };
}
