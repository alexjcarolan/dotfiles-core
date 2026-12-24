{
  flake.modules.darwin.core =
    { config, ... }:
    let
      user = config.system.primaryUser;
    in
    {
      system.defaults = {
        NSGlobalDomain = {
          AppleInterfaceStyleSwitchesAutomatically = true;
          AppleKeyboardUIMode = 2; # Enable: Keyboard tab navigation
          AppleShowAllExtensions = true;
          InitialKeyRepeat = 15;
          KeyRepeat = 2;
          AppleEnableSwipeNavigateWithScrolls = false; # Disable: Two-finger swipe for navigation
          "com.apple.mouse.tapBehavior" = 1; # Enable: Tap to click
        };

        dock = {
          autohide = true;
          mru-spaces = false; # Disable: Automatic space rearrangement
          persistent-apps = [
            "/Applications/Google Chrome.app"
            "/Applications/Visual Studio Code.app"
            "/Applications/Docker.app"
            "/Applications/Obsidian.app"
            "/Users/${user}/Applications/Home Manager Apps/Alacritty.app"
          ];
          persistent-others = [ ];
          show-recents = false;
          wvous-br-corner = 1; # Disable: Bottom-right hot corner action
        };

        finder = {
          _FXSortFoldersFirst = true;
          _FXSortFoldersFirstOnDesktop = true;
          FXEnableExtensionChangeWarning = false;
          FXPreferredViewStyle = "Nlsv"; # Enable: List view
          NewWindowTarget = "Other";
          NewWindowTargetPath = "file:///Users/${user}/Downloads/";
          ShowPathbar = true;
        };

        trackpad.Clicking = true;

        screencapture.target = "clipboard";

        WindowManager = {
          EnableTiledWindowMargins = false;
          EnableTilingByEdgeDrag = false;
          EnableTilingOptionAccelerator = false;
          EnableTopTilingByEdgeDrag = false;
          StandardHideWidgets = true;
        };

        CustomUserPreferences = {
          "com.apple.AdLib".allowApplePersonalizedAdvertising = false;
          "com.apple.finder".ShowRecentTags = false;
          "com.apple.HIToolbox".AppleFnUsageType = 2; # Enable: Globe key emoji picker
          NSGlobalDomain."com.apple.mouse.scaling" = 0.5;
          NSGlobalDomain."com.apple.sound.beep.sound" = "/System/Library/Sounds/Tink.aiff";
          NSGlobalDomain.NSUserKeyEquivalents = {
            "Enter Full Screen" = "~^ ";
            "Exit Full Screen" = "~^ ";
            "Toggle Full Screen" = "~^ ";
          };
          "com.apple.symbolichotkeys".AppleSymbolicHotKeys = {
            "9" = {
              enabled = true;
              value = {
                parameters = [
                  96
                  50
                  262144
                ];
                type = "standard";
              };
            }; # Enable: Ctrl-` to move focus to active or next window
            "79" = {
              enabled = true;
              value = {
                parameters = [
                  65535
                  123
                  8650752
                ];
                type = "standard";
              };
            }; # Enable: Ctrl-Left to move left a space
            "81" = {
              enabled = true;
              value = {
                parameters = [
                  65535
                  124
                  8650752
                ];
                type = "standard";
              };
            }; # Enable: Ctrl-Right to move right a space
            "60".enabled = false; # Disable: Ctrl-Space
            "61".enabled = false; # Disable: Ctrl-Option-Space
            "98".enabled = false; # Disable: Shift-Cmd-/
          };
        };

        SoftwareUpdate.AutomaticallyInstallMacOSUpdates = true;
      };

      system.activationScripts.postActivation.text = ''
        # Required: power.sleep.display uses systemsetup which only configures display sleep when charging.
        pmset -a displaysleep 10

        # Required: Apply changed defaults without logging out.
        launchctl asuser "$(id -u -- ${user})" sudo --user=${user} -- \
          /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
      '';
    };
}
