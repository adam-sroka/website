#!/bin/sh
set -eu

sh ./scripts/bootstrap.sh
sh ./scripts/clean.sh
. ./scripts/hugo-flags.sh
hugo --minify --environment production $HUGO_FLAGS "$@"
