#!/usr/bin/env bash
set -euo pipefail

ssh_dir="${HOME:?}/.ssh"
if [[ -L "$ssh_dir" ]]; then
  echo "Refusing to change permissions through a symlink at $ssh_dir" >&2
  exit 1
fi

umask 077
mkdir -p "$ssh_dir"
chmod 700 "$ssh_dir"

# Leave Home Manager symlinks, hard links, sockets and subdirectories alone.
# Treat files with unfamiliar names as private.
find "$ssh_dir" -maxdepth 1 -type f -links 1 ! -name '*.pub' -exec chmod 600 {} +
find "$ssh_dir" -maxdepth 1 -type f -links 1 -name '*.pub' -exec chmod 644 {} +
