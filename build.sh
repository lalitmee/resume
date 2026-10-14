#!/usr/bin/env bash
set -euo pipefail

track="${1:-current}"
case "$track" in
  current|frontend|fullstack|tech-lead|ai-developer)
    tracks=("$track")
    ;;
  all)
    tracks=(current frontend fullstack tech-lead ai-developer)
    ;;
  *)
    printf 'Usage: %s {current|frontend|fullstack|tech-lead|ai-developer|all}\n' "$0" >&2
    exit 2
    ;;
esac

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
docker build --tag lalit-resume-tex:local "$root"
mkdir -p "$root/dist"

for name in "${tracks[@]}"; do
  source="resume-$name.tex"
  if [[ "$name" == current ]]; then
    source="resume.tex"
  fi
  docker run --rm --user "$(id -u):$(id -g)" \
    --mount "type=bind,source=$root,target=/workspace" \
    --workdir /workspace \
    lalit-resume-tex:local \
    -xelatex -interaction=nonstopmode -halt-on-error -outdir=dist "$source"
done
