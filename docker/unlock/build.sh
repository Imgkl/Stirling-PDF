#!/bin/bash
# Builds stirling-pdf-unlock:<version> from this checkout. The version must be the
# upstream release this branch is based on, since the rest of the image is stock.
#   docker/unlock/build.sh [--skip-frontend]
set -euo pipefail
cd "$(dirname "$0")/../.."
version=$(git describe --tags --abbrev=0 --match 'v*')
version=${version#v}

if [ "${1:-}" != --skip-frontend ]; then
  # This Pi's kernel cannot cap container memory, so stop the build before it starves the host.
  name=stirling-unlock-frontend
  (
    while sleep 2; do
      free_mb=$(awk '/MemAvailable/{print int($2/1024)}' /proc/meminfo)
      if [ "$free_mb" -lt 700 ] && docker kill "$name" >/dev/null 2>&1; then
        echo "Stopped: only ${free_mb} MB of memory left" >&2
      fi
    done
  ) &
  watchdog=$!
  trap 'kill $watchdog 2>/dev/null || true' EXIT
  nice -n 10 docker run --rm --name "$name" -u "$(id -u):$(id -g)" \
    -e HOME=/tmp -e UV_THREADPOOL_SIZE=8 -e NODE_OPTIONS=--max-old-space-size=3072 \
    -e VITE_API_BASE_URL=/ -e VITE_INCLUDE_PORTAL=true \
    -v "$PWD:/w" -w /w/frontend node:24-bookworm-slim bash -c '
      set -e
      npm ci --no-audit --no-fund --prefer-offline
      npx tsx scripts/setup-env.mts --proprietary
      node scripts/generate-og-metadata.mjs >/dev/null
      npx vite build --mode proprietary'
fi

docker build -f docker/unlock/Dockerfile --build-arg "STIRLING_VERSION=$version" \
  -t "stirling-pdf-unlock:$version" .
