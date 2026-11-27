{
  darwin.modules.core =
    { config, ... }:
    let
      user = config.system.primaryUser;
    in
    {
      system.defaults = {
        NSGlobalDomain.AppleShowAllExtensions = true;

        finder = {
          _FXSortFoldersFirst = true;
          _FXSortFoldersFirstOnDesktop = true;
          FXEnableExtensionChangeWarning = false;
          FXPreferredViewStyle = "Nlsv"; # Enable: List view
          NewWindowTarget = "Other";
          NewWindowTargetPath = "file:///Users/${user}/Downloads/";
          ShowPathbar = true;
        };

        CustomUserPreferences."com.apple.finder".ShowRecentTags = false;
      };
    };
}
