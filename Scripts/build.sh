#!/bin/bash
# Builds the project (BUILD-001, BUILD-002).
set -euo pipefail

usage() {
    echo "Usage: $0 debug|production" >&2
    exit 2
}

[ $# -eq 1 ] || usage
case "$1" in
    debug | production) config=$1 ;;
    *) usage ;;
esac

root=$(cd "$(dirname "$0")/.." && pwd)
out="$root/build/$config"

# {{BUILD_COMMANDS}}: replace the two lines below. Write the result to "$out", and
# keep intermediate files apart for each configuration, so that both can build at once.
echo "build.sh is not set up yet: no command to build $config into $out" >&2
exit 1
