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
        (pkgs.writers.writeNuBin "all-repos" (builtins.readFile ./scripts/all-repos.nu))
        (pkgs.writers.writeNuBin "code-workspace" (builtins.readFile ./scripts/code-workspace.nu))
      ];
    };
}
