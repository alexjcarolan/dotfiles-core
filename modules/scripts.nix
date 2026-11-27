{
  flake.modules.homeManager.core =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.writeShellApplication {
          name = "claude-tidy";
          text = ''
            rm -rf ~/.claude/{projects,jobs,sessions}
          '';
        })
      ];
    };
}
