{
  flake.modules.darwin.core = _: {
    homebrew.casks = [
      "docker-desktop"
      "google-chrome"
      "homerow"
      "hyperkey"
      "monitorcontrol"
      "obsidian"
      "rectangle"
      "visual-studio-code"
    ];
  };
}
