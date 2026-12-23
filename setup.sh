#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

owner="dylannalex"
repos=(revancha-backend revancha-frontend)

for repo in "${repos[@]}"; do
  if [ ! -d "$repo" ]; then
    git clone "git@github.com:$owner/$repo.git"
  elif git -C "$repo" rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then
    git -C "$repo" pull --ff-only
  fi
done

for repo in . "${repos[@]}"; do
  git -C "$repo" config core.hooksPath .githooks
done

vars="revancha-backend/.dev.vars"
if [ ! -f "$vars" ]; then
  umask 077
  {
    echo "BETTER_AUTH_SECRET=$(openssl rand -hex 32)"
    echo "BETTER_AUTH_URL=http://localhost:5173"
    echo "DEV_LOGIN=true"
  } > "$vars"
fi

pids=()
for repo in "${repos[@]}"; do
  npm --prefix "$repo" ci &
  pids+=($!)
done
for pid in "${pids[@]}"; do wait "$pid"; done

echo "Ready. See README.md for how to run it."
