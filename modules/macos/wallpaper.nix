{
  flake.modules.homeManager.core =
    { lib, pkgs, ... }:
    let
      wallpaper = "/System/Library/Desktop Pictures/Big Sur.madesktop";
    in
    {
      # Required: Wallpaper is privately stored so set it through NSWorkspace API to keep .madesktop dynamic.
      home.activation.wallpaper = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (
        lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          want=${lib.escapeShellArg wallpaper}
          if [ -e "$want" ]; then
            run /usr/bin/osascript -l JavaScript -e '
              ObjC.import("AppKit");
              function run(argv) {
                const url = $.NSURL.fileURLWithPath(argv[0]);
                const ws = $.NSWorkspace.sharedWorkspace;
                const screens = $.NSScreen.screens;
                let ok = true;
                for (let i = 0; i < screens.count; i++) {
                  if (!ws.setDesktopImageURLForScreenOptionsError(url, screens.objectAtIndex(i), $({}), null)) ok = false;
                }
                return ok ? "wallpaper set" : "wallpaper NOT set";
              }' "$want" \
              || echo "wallpaper: could not set ''${want} (non-fatal)" >&2
          fi
        ''
      );
    };
}
