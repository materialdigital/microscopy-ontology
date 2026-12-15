#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"
PUBLIC="$ROOT/public"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v mkdocs >/dev/null || { echo 'ERROR: mkdocs missing' >&2; exit 1; }
command -v java >/dev/null || { echo 'ERROR: Java missing' >&2; exit 1; }
test -s "$ROOT/widoco.jar" || { echo 'ERROR: widoco.jar missing' >&2; exit 1; }

rm -rf "$PUBLIC"
mkdir -p "$PUBLIC"

build_site() {
  local src="$1" dest="$2" label="$3"
  local ontology config widoco_out
  mkdir -p "$dest"
  if test -s "$src/mo.owl"; then
    ontology="$src/mo.owl"
  elif test "$label" = preview && test -s "$src/src/ontology/mo-edit.owl"; then
    ontology="$src/src/ontology/mo-edit.owl"
  else
    echo "ERROR: $label does not contain mo.owl" >&2
    return 1
  fi

  # WIDOCO landing page and exact ontology release files.
  widoco_out="$TMP/widoco-${label//[^A-Za-z0-9]/_}"
  mkdir -p "$widoco_out"
  java -jar "$ROOT/widoco.jar" -ontFile "$ontology" \
    -outFolder "$widoco_out" -uniteSections -rewriteAll \
    -includeAnnotationProperties -getOntologyMetadata -noPlaceHolderText
  if test -d "$widoco_out/doc"; then
    cp -a "$widoco_out/doc/." "$dest/"
  else
    cp -a "$widoco_out/." "$dest/"
  fi
  if ! test -f "$dest/index.html" && test -f "$dest/index-en.html"; then
    cp "$dest/index-en.html" "$dest/index.html"
  fi
  test -s "$dest/index.html" || { echo "ERROR: WIDOCO index missing for $label" >&2; return 1; }
  cp "$ontology" "$dest/mo.owl"
  for f in mo.ttl mo-base.owl mo-base.ttl mo-full.owl mo-full.ttl mo-simple.owl mo-simple.ttl; do
    test ! -s "$src/$f" || cp "$src/$f" "$dest/$f"
  done

  # MkDocs must be built separately: WIDOCO does not process docs/*.md.
  if test -f "$src/mkdocs.yml"; then
    config="$src/mkdocs.yml"
  elif test -f "$src/mkdocs.yaml"; then
    config="$src/mkdocs.yaml"
  else
    echo "ERROR: no MkDocs configuration for $label" >&2
    return 1
  fi
  test -s "$src/docs/index.md" || { echo "ERROR: docs/index.md missing for $label" >&2; return 1; }
  (cd "$src" && mkdocs build --config-file "$config" --site-dir "$dest/docs" --clean)
  test -s "$dest/docs/index.html" || { echo "ERROR: MkDocs index missing for $label" >&2; return 1; }
  echo "Built WIDOCO and MkDocs: $label"
}

mapfile -t TAGS < <(git tag -l | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V || true)
if ((${#TAGS[@]})); then
  for tag in "${TAGS[@]}"; do
    version="${tag#v}"
    source_dir="$TMP/source-$version"
    mkdir -p "$source_dir"
    git archive "$tag" | tar -xf - -C "$source_dir"
    build_site "$source_dir" "$PUBLIC/$version" "$version"
  done
  latest="${TAGS[${#TAGS[@]}-1]#v}"
  cp -a "$PUBLIC/$latest/." "$PUBLIC/"
  echo "Latest stable release: $latest"
else
  # No release tag yet: publish the committed main-branch documentation preview.
  source_dir="$TMP/preview"
  mkdir -p "$source_dir"
  git archive HEAD | tar -xf - -C "$source_dir"
  build_site "$source_dir" "$PUBLIC" preview
fi

touch "$PUBLIC/.nojekyll"
echo 'Published indexes:'
find "$PUBLIC" -maxdepth 3 -name index.html | sort
