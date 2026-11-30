#!/bin/sh
# Build command for Cloudflare Pages, whose build image has no pandoc.
# Downloads a pinned pandoc release, then runs the normal build.
set -eu
cd "$(dirname "$0")"

PANDOC_VERSION=3.6.4

if ! command -v pandoc >/dev/null 2>&1; then
  curl -sSL "https://github.com/jgm/pandoc/releases/download/$PANDOC_VERSION/pandoc-$PANDOC_VERSION-linux-amd64.tar.gz" | tar xz
  PATH="$PWD/pandoc-$PANDOC_VERSION/bin:$PATH"
  export PATH
fi

pandoc --version | head -1
./build.sh
