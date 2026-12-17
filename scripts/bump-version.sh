#!/usr/bin/env bash
set -eo pipefail

SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
source "$SCRIPT_DIR/utils.sh"

name="$1"
dockerfile=$(get_dockerfile_path $name)

version=$(get_dockerfile_version $dockerfile)
new=$(bump_version $version)

set_dockerfile_version $dockerfile $new
