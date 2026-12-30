#!/bin/sh
# installer.sh must compare versions without downloading anything
set -e
cd "$(dirname "$0")"/..
eval "$(sed -n '/^_is_newer() {/,/^}/p' installer.sh)"

_is_newer 2.11.2 1.0.0
_is_newer 2.11.2 2.9.0
_is_newer 2.11.2 0
if _is_newer 2.11.2 2.11.2; then exit 1; fi
if _is_newer 2.9.0 2.11.2; then exit 1; fi
if _is_newer "" 2.11.2; then exit 1; fi
