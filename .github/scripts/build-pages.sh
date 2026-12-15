#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(git rev-parse --show-toplevel)"
mkdir -p public
rm -rf public
mkdir public
TEMP=$(mktemp -d)
trap 'rm -rf "$TEMP"' EXIT

build() {
  local src="$1" dest="$2" tag="$3"
  mkdir -p "$dest"
  test -s "$src/mo.owl" || { echo "Missing mo.owl in $tag" >&2; return 1; }
  cp "$src/mo.owl" "$dest/mo.owl"
  for f in mo.ttl mo-base.owl mo-base.ttl mo-full.owl mo-full.ttl mo-simple.owl mo-simple.ttl; do
    if test -f "$src/$f"; then cp "$src/$f" "$dest/$f"; fi
  done
  local w="$TEMP/widoco-$RANDOM"
  mkdir -p "$w"
  java -jar widoco.jar -ontFile "$src/mo.owl" -outFolder "$w" -uniteSections -rewriteAll -getOntologyMetadata -noPlaceHolderText
  if test -d "$w/doc"; then cp -a "$w/doc/." "$dest/"; else cp -a "$w/." "$dest/"; fi
  if ! test -f "$dest/index.html" && test -f "$dest/index-en.html"; then cp "$dest/index-en.html" "$dest/index.html"; fi
  test -f "$dest/index.html" || { echo "No WIDOCO index for $tag" >&2; return 1; }
  if test -f "$src/mkdocs.yml"; then
    mkdocs build -f "$src/mkdocs.yml" -d "$dest/docs" --clean
  elif test -f "$src/mkdocs.yaml"; then
    mkdocs build -f "$src/mkdocs.yaml" -d "$dest/docs" --clean
  else
    echo "No MkDocs configuration in $tag" >&2; return 1
  fi
}
mapfile -t tags < <(git tag -l | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V || true)
if ((${#tags[@]})); then
  for tag in "${tags[@]}"; do
    v="${tag#v}"
    mkdir -p "$TEMP/$v"
    git archive "$tag" | tar -xf - -C "$TEMP/$v"
    build "$TEMP/$v" "public/$v" "$tag"
  done
  latest="${tags[${#tags[@]}-1]#v}"
  cp -a "public/$latest/." public/
else
  echo 'No stable release tags. Creating a preview from committed main.'
  mkdir -p "$TEMP/preview"
  git archive HEAD | tar -xf - -C "$TEMP/preview"
  if test -s "$TEMP/preview/mo.owl"; then
    build "$TEMP/preview" public preview
  else
    echo 'No committed mo.owl yet; skipping WIDOCO until the first release.'
    if test -f mkdocs.yml; then mkdocs build -f mkdocs.yml -d public/docs --clean; fi
    printf '<!doctype html><html lang="en"><meta charset="utf-8"><title>Microscopy Ontology</title><body><h1>Microscopy Ontology (MO)</h1><p>Release documentation is not yet available.</p><p><a href="docs/">Development documentation</a></p></body></html>\n' > public/index.html
  fi
fi
touch public/.nojekyll
