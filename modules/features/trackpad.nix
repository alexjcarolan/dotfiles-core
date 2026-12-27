{
  darwin.modules.core =
    { config, ... }:
    {
      system.defaults = {
        NSGlobalDomain = {
          AppleEnableSwipeNavigateWithScrolls = false; # Disable: Two-finger swipe for navigation
          "com.apple.mouse.tapBehavior" = 1; # Enable: Tap to click
        };

        trackpad = {
          Clicking = true;
          TrackpadThreeFingerHorizSwipeGesture = 0; # Disable: Swipe between spaces
          TrackpadFourFingerHorizSwipeGesture = 0; # Disable: Swipe between spaces
          TrackpadThreeFingerVertSwipeGesture = 0; # Disable: Mission Control
          TrackpadFourFingerVertSwipeGesture = 0; # Disable: Mission Control
          TrackpadTwoFingerFromRightEdgeSwipeGesture = 0; # Disable: Notification Centre
          TrackpadFourFingerPinchGesture = 0; # Disable: Apps and Show Desktop
        };

        dock = {
          showMissionControlGestureEnabled = false; # Disable: Mission Control
          showDesktopGestureEnabled = false; # Disable: Show Desktop
        };

        CustomUserPreferences = {
          "com.apple.AppleMultitouchTrackpad".TrackpadFiveFingerPinchGesture = 0; # Disable: Apps and Show Desktop
          "com.apple.driver.AppleBluetoothMultitouch.trackpad".TrackpadFiveFingerPinchGesture = 0; # Disable: Apps and Show Desktop
          # Required: Dock reads swipes from the per-host copy System Settings keeps, which the trackpad options don't write.
          "~${config.system.primaryUser}/Library/Preferences/ByHost/.GlobalPreferences" = {
            "com.apple.trackpad.threeFingerHorizSwipeGesture" = 0;
            "com.apple.trackpad.fourFingerHorizSwipeGesture" = 0;
            "com.apple.trackpad.threeFingerVertSwipeGesture" = 0;
            "com.apple.trackpad.fourFingerVertSwipeGesture" = 0;
            "com.apple.trackpad.twoFingerFromRightEdgeSwipeGesture" = 0;
            "com.apple.trackpad.fourFingerPinchSwipeGesture" = 0;
            "com.apple.trackpad.fiveFingerPinchSwipeGesture" = 0;
          };
        };
      };
    };
}
