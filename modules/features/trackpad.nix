{
  darwin.modules.core = _: {
    system.defaults = {
      NSGlobalDomain = {
        AppleEnableSwipeNavigateWithScrolls = false; # Disable: Two-finger swipe for navigation
        "com.apple.mouse.tapBehavior" = 1; # Enable: Tap to click
      };

      trackpad.Clicking = true;
    };
  };
}
