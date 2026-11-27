# dotfiles-core

## Usage

Import it from a machine's flake, make its inputs follow yours, and set the per-machine options:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dotfiles-core = {
      url = "github:alexjcarolan/dotfiles-core";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nix-darwin, dotfiles-core, ... }: {
    darwinConfigurations.my-mac = nix-darwin.lib.darwinSystem {
      modules = [
        dotfiles-core.modules.darwin.core
        {
          nixpkgs.hostPlatform = "aarch64-darwin";
          system.primaryUser = "me";
          system.stateVersion = 6;
          home-manager.users.me.home.stateVersion = "26.05";
        }
      ];
    };
  };
}
```

On Linux, use `dotfiles-core.modules.homeManager.core` with standalone home-manager.
