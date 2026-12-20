# Dotfiles

Dotfiles and personal packages are managed with [Nix Home Manager](https://github.com/nix-community/home-manager).

## Installation

Install [Nix](https://nixos.org/download/) and Git. Clone the repository into Home Manager's default directory:

```bash
git clone https://github.com/TimCummings/dotfiles.git ~/.config/home-manager
```

Home Manager looks for a configuration named `username@hostname`, then `username`. On a new machine, check the configuration name, username, home directory and system in [flake.nix](flake.nix) before activation.

```bash
NIX_CONFIG='experimental-features = flakes nix-command' \
  nix run github:nix-community/home-manager/release-26.05 -- switch
```

If Home Manager reports a file conflict, review the existing file. Move it aside if you want Home Manager to manage that path. Then retry activation.

## Additional Setup

1. Select Zsh as your login shell if needed:

```bash
chsh -s /usr/bin/zsh
```

2. Provision SSH keys separately in `~/.ssh`. Run `scripts/setup_ssh.sh` to ensure [correct permissions](https://superuser.com/questions/215504/permissions-on-private-key-in-ssh-folder)!


   | Item        | Sample              | Numeric       | Bitwise              |
   |-------------|---------------------|---------------|----------------------|
   | SSH folder  | `~/.ssh`            | `700`         | `drwx------`         |
   | Public key  | `~/.ssh/id_rsa.pub` | `644`         | `-rw-r--r--`         |
   | Private key | `~/.ssh/id_rsa`     | `600`         | `-rw-------`         |
   | Home folder | `~`                 | `755` at most | `drwxr-xr-x` at most |


## Applying changes

After initial setup, further changes can be applied with:

```zsh
home-manager switch
```
