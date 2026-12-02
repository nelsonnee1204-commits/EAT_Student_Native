#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
source_repo=${1:-"$root/../EAT_Student_pro"}
lock="$root/web-source.json"
sha=$(node -p "require(process.argv[1]).commit" "$lock")
actual=$(git -C "$source_repo" rev-parse --verify "${sha}^{commit}")
if [[ $actual != "$sha" ]]; then
  printf 'web-source.json must contain a full commit SHA.\n' >&2
  exit 1
fi

build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT
git -C "$source_repo" archive "$sha" | tar -x -C "$build_dir"
(
  cd "$build_dir"
  npm exec --yes --package=bun@1.4.5 -- bun install --frozen-lockfile
  VITE_EAT_TARGET=native-student VITE_EAT_API_BASE_URL=https://ihotelcloud.cn/eat \
    VITE_EAT_AUTH_UID=student.local VITE_EAT_TRAINING_USE_MAIN_BACKEND=true npm run build
)
test -s "$build_dir/dist/index.html"
cp "$lock" "$build_dir/dist/native-build.json"
mkdir -p "$root/www"
rsync -a --delete "$build_dir/dist/" "$root/www/"
