#!/usr/bin/env bash
# Replace __PROJECT__ with the project name. Run once from the template root.
set -euo pipefail
name="${1:-}"
[[ "$name" =~ ^[a-z][a-z0-9_]*$ ]] || {
  echo "usage: scripts/init.sh <snake_case_name>" >&2; exit 2; }
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
[[ -f CMakeLists.txt && -d include/__PROJECT__ ]] || {
  echo "error: not a template checkout" >&2; exit 2; }

mapfile -t files < <(grep -RIl --exclude-dir=.git --exclude=init.sh '__PROJECT__' . || true)
for file in "${files[@]}"; do
  sed -i "s/__PROJECT__/${name}/g" "$file"
done
mv "include/__PROJECT__" "include/${name}"
mv "cmake/__PROJECT__Config.cmake.in" "cmake/${name}Config.cmake.in"
rm -f "$root/scripts/init.sh" "$root/scripts/new-project.sh"
echo "Initialized '${name}' in ${root}"
echo "Next: ./scripts/bootstrap.sh"
