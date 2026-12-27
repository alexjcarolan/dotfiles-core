{
  darwin.modules.core = _: {
    system.defaults = {
      NSGlobalDomain = {
        AppleKeyboardUIMode = 2; # Enable: Keyboard tab navigation
        InitialKeyRepeat = 15;
        KeyRepeat = 2;
      };

      CustomUserPreferences = {
        "com.apple.HIToolbox".AppleFnUsageType = 2; # Enable: Globe key emoji picker
        "com.google.Chrome".NSUserKeyEquivalents = {
          "Duplicate Tab" = "@$d";
          "Pin Tab" = "@$p";
          # Required: Bookmarks comes before Tab in the menu bar so its Cmd+Shift+D would win over Duplicate Tab.
          "Bookmark All Tabs…" = "@~$d";
        };
        "com.apple.symbolichotkeys".AppleSymbolicHotKeys = {
          "98".enabled = false; # Disable: Shift+Cmd+/
        };
      };
    };
  };
}
