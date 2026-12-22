#!/usr/bin/env bash
# Print which components build.yml must build, comparing HEAD with a base ref.
#
# lib-lock.sh treats every component named in the upstream.lock diff as
# changed, including unchanged neighbours shown as context lines. Diffing with
# zero context leaves only the lines that really changed.
#
# This is a wrapper because lib-lock.sh is a hashed build input of every
# component: editing it requires a version bump and rebuild of all of them.
set -Eeuo pipefail

ROOT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

if [ "${1:-}" != '--base' ] || [ "$#" -ne 2 ]; then
    echo 'usage: changed-components.sh --base <git-ref>' >&2
    exit 2
fi

export GIT_CONFIG_COUNT=1
export GIT_CONFIG_KEY_0=diff.context
export GIT_CONFIG_VALUE_0=0
exec "$ROOT_DIR/scripts/lib-lock.sh" changes --base "$2"
