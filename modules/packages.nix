{ inputs, ... }:
{
  flake.modules.homeManager.core =
    { pkgs, ... }:
    {
      # Required: packages with no home-manager modules.
      home.packages = with pkgs; [
        bottom
        fd
        git-absorb
        git-igitt
        helix
        just-lsp
        markdown-oxide
        nixd
        nufmt
        omnix
        # Required: nixpkgs-unstable until pkgs.git-graph >= 0.8.
        inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.git-graph
        ripgrep
        shellcheck
        shfmt
      ];
    };
}
