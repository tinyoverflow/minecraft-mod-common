#!/usr/bin/env bash
# Builds the version of Bookbinder from gradle.properties and puts it into the local Maven repository.
set -euo pipefail
version=$(sed -n 's/^bookbinder_version=//p' "$(dirname "$0")/../gradle.properties")
source=${BOOKBINDER_REPOSITORY:-https://github.com/tinyoverflow/minecraft-mod-bookbinder.git}
folder=$(mktemp -d)
trap 'rm -rf "$folder"' EXIT
git -c advice.detachedHead=false clone --quiet --depth 1 --branch "v$version" "$source" "$folder"
cd "$folder"
# Otherwise Bookbinder would take the tag GitHub builds NAME for as its own.
env -u GITHUB_REF_TYPE -u GITHUB_REF_NAME ./gradlew publishToMavenLocal
