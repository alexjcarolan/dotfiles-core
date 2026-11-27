{
  flake.modules.darwin.core = _: {
    homebrew.casks = [
      "docker-desktop"
      "google-chrome"
      "homerow"
      "hyperkey"
      "logi-options+"
      "monitorcontrol"
      "obsidian"
      "rectangle"
      "tailscale-app"
      "visual-studio-code"
    ];
  };
}
