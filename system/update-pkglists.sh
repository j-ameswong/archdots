#!/bin/bash
# Regenerate pkg.list and aur.list from the explicitly installed packages.
# Run automatically by the zz-pkglist.hook pacman hook; safe to run by hand.

set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

write_list() {
    local query="$1" dest="$2" packages
    # Capture first: a failed query must not truncate the existing list.
    packages="$(pacman "$query")"
    if ! cmp -s -- "$dest" <(printf '%s\n' "$packages"); then
        printf '%s\n' "$packages" > "$dest"
        echo "updated $dest"
    fi
}

write_list -Qqen "$REPO_DIR/pkg.list"
write_list -Qqem "$REPO_DIR/aur.list"
