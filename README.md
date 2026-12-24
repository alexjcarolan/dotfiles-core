# dotfiles-core

## Installation

1. Install Nix:

   ```zsh
   curl -sSfL https://artifacts.nixos.org/nix-installer | sh -s -- install --enable-flakes
   ```

2. Install Xcode:

   ```zsh
   xcode-select --install
   ```

3. Create an SSH key for each profile and add its `.pub` to GitHub:

   ```zsh
   ssh-keygen -t ed25519 -f ~/.ssh/life -C alexjcarolan@gmail.com
   ssh-keygen -t ed25519 -f ~/.ssh/work -C alexjcarolan@gmail.com
   ```

4. Create a PAT covering each dotfile repository and add the `<token>` to Nix:

   ```zsh
   mkdir -p ~/.config/nix
   echo "access-tokens = github.com=<token>" >>! ~/.config/nix/nix.conf
   chmod 600 ~/.config/nix/nix.conf
   ```

5. Create a directory under `~/Documents/life` and clone the repo:

   ```zsh
   mkdir -p ~/Documents/life/code && cd ~/Documents/life/code
   GIT_SSH_COMMAND='ssh -i ~/.ssh/life -o IdentitiesOnly=yes' git clone git@github.com:alexjcarolan/dotfiles-core.git
   ```

6. Switch on the configuration:

   ```zsh
   cd dotfiles-core && nix run nixpkgs#nh -- darwin switch . -H alexjcarolan-mbp
   ```

7. Restart the system:

   ```zsh
   sudo shutdown -r now
   ```

## Usage

Run these from anywhere:

```zsh
nh darwin switch                 # Apply configuration
nh darwin switch --update --ask  # Update inputs and apply configuration
```
