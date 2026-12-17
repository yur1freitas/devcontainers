#!/usr/bin/env bash
set -eo pipefail

SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
source "$SCRIPT_DIR/utils.sh"

name="$1"
dockerfile=$(get_dockerfile_path $name)
version=$(get_dockerfile_version $dockerfile)

git add "$dockerfile"
git commit -m "chore($name): v$version"
git tag "$name/$version"
