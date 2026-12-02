#!/bin/bash
set -euo pipefail

die() {
    printf '%s\n' "$*" >&2
    exit 1
}

append_line() {
    local file=$1 line=$2

    mkdir -p "$(dirname "$file")"
    touch "$file"
    grep -qxF "$line" "$file" || printf '%s\n' "$line" >>"$file"
}

# Root User (not supported)
{ [ "$USER_NAME" != "root" ] && [ "$USER_UID" != "0" ]; } \
    || die "USER_NAME=root / USER_UID=0 is not supported"

# Create User
groupadd --gid "$USER_GID" "$USER_NAME"
useradd --uid "$USER_UID" --gid "$USER_GID" \
    --create-home --home-dir "$USER_HOME" --shell /bin/bash "$USER_NAME"

# Mise dirs (criados como o usuário para não deixar pais root-owned)
runuser -u "$USER_NAME" -- \
    mkdir -p "$MISE_DATA_DIR" "$MISE_CONFIG_DIR" "$MISE_CACHE_DIR"

# Config Sudo
sudoersd_dir="/etc/sudoers.d"
sudoers_file="/etc/sudoers"
sudoers_user_file="${sudoersd_dir}/${USER_NAME}"

mkdir -p "$sudoersd_dir"
printf '%s\n' "${USER_NAME} ALL=(root) NOPASSWD:ALL" >"$sudoers_user_file"
append_line "$sudoers_file" "@includedir ${sudoersd_dir}"

chmod 0440 "$sudoers_user_file" "$sudoers_file"

update-alternatives --install /usr/bin/sudo sudo "$(command -v sudo-rs)" 100
runuser -u "$USER_NAME" -- sudo -n true

# Git (system-wide)
git config --system core.editor vim
git config --system core.pager less

# Shell
bashrc_file="${USER_HOME}/.bashrc"

append_line "$bashrc_file" '[ -f /usr/share/bash-completion/bash_completion ] && . /usr/share/bash-completion/bash_completion'
append_line "$bashrc_file" 'eval "$(starship init bash)"'
append_line "$bashrc_file" 'eval "$(mise activate bash)"'
