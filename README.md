# dotfiles-core

## Installation

1. Install Nix:

   ```zsh
   curl -sSfL https://artifacts.nixos.org/nix-installer | sh -s -- install --enable-flakes
   ```

2. Create an SSH key for each profile and add its `.pub` to GitHub:

   ```zsh
   ssh-keygen -t ed25519 -f ~/.ssh/life -C alexjcarolan@gmail.com
   ssh-keygen -t ed25519 -f ~/.ssh/work -C alexjcarolan@gmail.com
   ```

3. Give Nix a read-only token for each profile:

   ```zsh
   mkdir -p ~/.config/nix
   echo "access-tokens = github.com=<token>" >>! ~/.config/nix/nix.conf
   chmod 600 ~/.config/nix/nix.conf
   ```

4. Clone the repo:

   ```zsh
   mkdir -p ~/Documents/life/code && cd ~/Documents/life/code
   GIT_SSH_COMMAND='ssh -i ~/.ssh/life -o IdentitiesOnly=yes' git clone git@github.com:alexjcarolan/dotfiles-core.git
   ```

5. Switch, naming the host since nh isn't installed and the hostname isn't set yet:

   ```zsh
   cd dotfiles-core && nix run nixpkgs#nh -- darwin switch . -H alexjcarolan-mbp
   ```

## Usage

Run these from anywhere:

```zsh
nh darwin switch                 # Apply the configuration
nh darwin switch --update --ask  # Update every input and apply new configuration
```
