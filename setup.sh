#!/bin/sh
set -eu
cd "$(dirname "$0")"
version=1.13.0
target=vendor/material_ui
if [ ! -d "$target" ]; then
  dart pub cache add material_ui --version "$version"
  source_dir="${PUB_CACHE:-$HOME/.pub-cache}/hosted/pub.dev/material_ui-$version"
  mkdir -p vendor
  tmp=$(mktemp -d vendor/material_ui.XXXXXX)
  cp -R "$source_dir/lib" "$source_dir/pubspec.yaml" "$source_dir/LICENSE" "$tmp/"
  patch -d "$tmp" -p1 < material_ui.patch
  mv "$tmp" "$target"
fi
flutter pub get
