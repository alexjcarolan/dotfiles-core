{
  darwin.modules.core = _: {
    system.defaults.dock = {
      autohide = true;
      mru-spaces = false; # Disable: Automatic space rearrangement
      persistent-apps = [
        "/Applications/Google Chrome.app"
        "/Applications/Visual Studio Code.app"
        "/Applications/Docker.app"
        "/Applications/Obsidian.app"
        "/Applications/Alacritty.app"
      ];
      persistent-others = [ ];
      show-recents = false;
      wvous-br-corner = 1; # Disable: Bottom-right hot corner action
    };
  };
}
