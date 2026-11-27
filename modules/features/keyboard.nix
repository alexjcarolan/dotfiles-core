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
        NSGlobalDomain.NSUserKeyEquivalents = {
          "Enter Full Screen" = "~^ ";
          "Exit Full Screen" = "~^ ";
          "Toggle Full Screen" = "~^ ";
        };
        "com.google.Chrome".NSUserKeyEquivalents = {
          "Duplicate Tab" = "@$d";
          "Pin Tab" = "@$p";
          # Required: Bookmarks comes before Tab in the menu bar so its Cmd+Shift+D would win over Duplicate Tab.
          "Bookmark All Tabs…" = "@~$d";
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
          }; # Enable: Ctrl+` to move focus to active or next window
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
          }; # Enable: Ctrl+Left to move left a space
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
          }; # Enable: Ctrl+Right to move right a space
          "60".enabled = false; # Disable: Ctrl+Space
          "61".enabled = false; # Disable: Ctrl+Option+Space
          "98".enabled = false; # Disable: Shift+Cmd+/
        };
      };
    };
  };
}
