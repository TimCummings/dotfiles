
# Dotfiles

## Overview

This repository is migrating from [chezmoi](https://www.chezmoi.io/) to
[Home Manager](https://github.com/nix-community/home-manager). Home Manager
currently manages packages and Neovim plugins. Chezmoi still manages dotfiles.

## Installation

Install Nix and Git. Clone this repository to `~/.config/home-manager`:

```bash
git clone https://github.com/TimCummings/dotfiles.git ~/.config/home-manager
```

Activate the Home Manager configuration:

```bash
NIX_CONFIG='experimental-features = flakes nix-command' \
nix run github:nix-community/home-manager/release-26.05 -- switch
```

## Applying Changes

After the first activation, apply configuration changes with:

```bash
home-manager switch
```

## Existing chezmoi setup

The instructions below describe the existing chezmoi setup. They will change as
the remaining dotfiles migrate to Home Manager.

## Dependencies

curl

```bash
sudo apt-get update
sudo apt-get install -y curl
```

## Bootstrapping

### 1) Setup chezmoi

```bash
mkdir -p ~/.local/bin
sh -c "$(curl -fsLS get.chezmoi.io/lb)" -- init --apply https://github.com/TimCummings/dotfiles.git
```

### 2) (optional) SSH Setup

Copy relevant SSH key to chezmoi directory (`~/.local/share/chezmoi`) as `id_rsa` for optional automated setup. This will enable writing/pushing to this repo.

For reference:

[Correct permissions](https://superuser.com/questions/215504/permissions-on-private-key-in-ssh-folder)

| Item        | Sample              | Numeric       | Bitwise              |
|-------------|---------------------|---------------|----------------------|
| SSH folder  | `~/.ssh`            | `700`         | `drwx------`         |
| Public key  | `~/.ssh/id_rsa.pub` | `644`         | `-rw-r--r--`         |
| Private key | `~/.ssh/id_rsa`     | `600`         | `-rw-------`         |
| Home folder | `~`                 | `755` at most | `drwxr-xr-x` at most |


### 3) Bootstrap

```bash
~/.local/bin/chezmoi cd
./scripts/bootstrap.sh

# or specify SSH key:
./scripts/bootstrap.sh -k id_rsa
```
