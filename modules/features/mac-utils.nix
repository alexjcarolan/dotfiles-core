{
  homeManager.modules.core =
    { lib, pkgs, ... }:
    let
      macUtils = pkgs.stdenvNoCC.mkDerivation {
        pname = "mac-utils-monitor-tools";
        version = "0-unstable-2026-10-08";

        src = pkgs.fetchFromGitHub {
          owner = "alin23";
          repo = "mac-utils";
          rev = "3e8688fdf7ba77da49a3da42252f5a9db6939296";
          hash = "sha256-HVq2jxlqJZqnKKbHUQwRVRKFUrYruiPd4z+XJOD0V7k=";
        };

        # Required: Build wouldn't work as private macOS frameworks not provided by nixpkgs are necessary.
        dontBuild = true;

        # Required: Fixup would strip the code signature and arm64 macOS won't run unsigned binaries.
        dontFixup = true;

        installPhase = ''
          runHook preInstall
          install -Dm755 bin/HorizontalMonitorLayout $out/bin/horizontal-monitor-layout
          install -Dm755 bin/VerticalMonitorLayout   $out/bin/vertical-monitor-layout
          install -Dm755 bin/MirrorMacBookToMonitor  $out/bin/mirror-monitor-toggle
          runHook postInstall
        '';

        meta = {
          description = "Monitor utilities";
          homepage = "https://github.com/alin23/mac-utils";
          license = lib.licenses.mit;
          platforms = lib.platforms.darwin;
          sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
        };
      };
    in
    {
      home.packages = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin [ macUtils ];
    };
}
