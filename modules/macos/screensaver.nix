{
  flake.modules.homeManager.core =
    { lib, pkgs, ... }:
    {
      targets.darwin.currentHostDefaults = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        "com.apple.screensaver".idleTime = 120;
      };

      # Required: Screen saver is privately stored and only read from defaults when forced by MDM.
      home.activation.screensaver = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (
        lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          run ${lib.getExe pkgs.nushell} --plugins '[${lib.getExe pkgs.nushellPlugins.formats}]' \
            ${./screensaver/set-screensaver.nu} /System/Library/ExtensionKit/Extensions/Drift.appex
        ''
      );
    };
}
