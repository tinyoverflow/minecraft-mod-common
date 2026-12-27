#!/usr/bin/env bash
# Creates a new mod next to this folder: ./new-mod.sh Buildbook "One sentence about it."
# The folder may exist already, for example with a README and icon. Files that are there are kept.
set -euo pipefail
if [ $# -ne 2 ] || ! [[ $1 =~ ^[A-Z][A-Za-z0-9]*$ ]]; then sed -n '2,3s/^# //p' "$0"; exit 1; fi
name=$1 description=$2 id=${1,,}
here=$(cd "$(dirname "$0")" && pwd)
target=$here/../$id
escaped=$(printf '%s' "$description" | sed 's/["\\]/\\&/g; s/[&|\\]/\\&/g')
mkdir -p "$target"
cd "$here/template"
find . -type f | while IFS= read -r file; do
  to=$target/$(printf '%s' "${file#./}" | sed "s/NAME/$name/g; s/ID/$id/g")
  if [ -e "$to" ]; then echo "kept: ${to#"$target"/}"; continue; fi
  mkdir -p "$(dirname "$to")"
  case $file in
    *.jar|./COPYING*|./gradlew*|./flake.lock) cp "$file" "$to" ;;
    *) sed "s/MOD_ID/\x01/g; s/REF_NAME/\x02/g; s/UPPER/${name^^}/g; s/NAME/$name/g; s/\bID\b/$id/g; s|DESCRIPTION|$escaped|g; s/\x01/ID/g; s/\x02/REF_NAME/g" "$file" > "$to" ;;
  esac
  if [ -x "$file" ]; then chmod +x "$to"; fi
done
if [ ! -e "$target/README.md" ]; then
  sed "s/NAME/$name/g; s/\bID\b/$id/g; s/YEAR/$(date +%Y)/g" "$here/page/TEMPLATE.md" > "$target/README.md"
fi
[ -d "$target/.git" ] || git init -q -b main "$target"
echo "$name is in $(cd "$target" && pwd)"
echo "Next: write the README, draw src/main/resources/assets/$id/icon.png, see page/README.md"
