#!/bin/bash

## Node and Yarn of itch-monorepo, in Docker (aljazmc/node-debian, as in the CI):
##
##   ./project.sh install         install the packages
##   ./project.sh check           lint, check the formatting and the types, as the CI does
##   ./project.sh fix             write the fixes of the linter and the formatter
##   ./project.sh build           build every game into packages/<name>/dist/, as the CI does
##   ./project.sh serve <name>    the dev server of a game on http://localhost:8000, until Ctrl-C
##   ./project.sh yarn <args>     any yarn command, e.g. ./project.sh yarn b:starter
##   ./project.sh shell           a shell in the container
##
## GAME_PORT=8001 ./project.sh serve <name> uses another port.

set -euo pipefail

cd "$(dirname "$0")"

export HOST_UID HOST_GID
HOST_UID=$(id -u)
HOST_GID=$(id -g)

run() {
    docker compose --progress quiet run --rm "$@"
}

yarn() {
    run node yarn "$@"
}

case "${1:-}" in
    install) yarn install ;;
    check) yarn l:all && yarn ct:all ;;
    fix) yarn lw:all ;;
    build) yarn b:all ;;
    serve)
        [ -n "${2:-}" ] || { echo "usage: ./project.sh serve <name>" >&2; exit 1; }
        echo "http://localhost:${GAME_PORT:-8000}"
        ## a root script, s:<name>: a workspace finds esbuild of the root only so
        run --service-ports node yarn "s:$2"
        ;;
    yarn) shift; yarn "$@" ;;
    shell) run node bash ;;
    *)
        sed -n '3,/^$/s/^## \{0,1\}//p' "$0"
        exit 1
        ;;
esac
