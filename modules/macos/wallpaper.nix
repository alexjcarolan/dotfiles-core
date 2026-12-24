{
  flake.modules.homeManager.core =
    { lib, pkgs, ... }:
    let
      wallpaper = "Big Sur";

      # Required: Only private entitled processes trigger macOS to download .madesktop images.
      asset = pkgs.fetchzip {
        url = "https://updates.cdn-apple.com/2025/mobileassets/072-29818/74AF556A-DC02-429B-894B-23AB61E2A5F9/com_apple_MobileAsset_DesktopPicture/e9ff802c97332d002b37836419590a2b1ff3bcc9.zip";
        hash = "sha256-KyXDl4vRKWLWBaWb9UKuQQaTFTbZdcmPkKzW//5IPpo=";
        stripRoot = false;
      };
    in
    {
      # Required: Wallpaper is privately stored so set it through NSWorkspace API to keep .madesktop dynamic.
      home.activation.wallpaper = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (
        lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          # Required: The wallpaper extension reads downloaded images from here and its sandbox denies symlinks into /nix/store.
          assets="$HOME/Library/Application Support/com.apple.mobileAssetDesktop"
          run mkdir -p "$assets"
          run ${lib.getExe pkgs.rsync} -a --chmod=u+w ${lib.escapeShellArg "${asset}/AssetData/${wallpaper}.heic"} "$assets/"

          want=${lib.escapeShellArg "/System/Library/Desktop Pictures/${wallpaper}.madesktop"}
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
