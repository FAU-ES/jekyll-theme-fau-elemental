#!/usr/bin/env bash
set -euo pipefail

# --- 1. Sync FAU-Elemental Theme (existing steps) ---
# 1. Pull latest changes from FAU-Elemental
git submodule update --remote --merge

# 2. Install dependencies and build WP assets
cd upstream
npm ci
npm run build
cd ..

# 3. Sync static assets and compiled CSS/JS while preserving local assets/js/
rm -rf assets/build assets/images assets/fonts assets/svg
mkdir -p assets/build assets/js
cp -R upstream/assets/* assets/
cp -R upstream/build/* assets/build/

# mkdir -p assets/vendor
# cp upstream/node_modules/@wordpress/block-library/build-style/style.css assets/vendor/wp-block-library.css

# Rewrite ../../assets/ to ../../ in compiled CSS so fonts/icons resolve cleanly
find assets/build -name "*.css" -exec sed -i 's|\.\./\.\./assets/|../../|g' {} +

# --- 2. Build & Sync RRZE Elements Blocks ---
if [ -d "upstream-elements" ]; then
  echo "Building upstream-elements (rrze-elements-blocks)..."
  (
    cd upstream-elements
    npm install --no-audit --no-fund
    npm run build
  )

  rm -rf assets/build/elements
  mkdir -p assets/build/elements

  # Copy compiled block frontend CSS/JS and shared assets (excluding editor-only index.js / editor.css)
  if [ -d "upstream-elements/build" ]; then
    rsync -av \
      --exclude='*.map' \
      --exclude='*.php' \
      --exclude='index.js' \
      --exclude='index.css' \
      --exclude='*-rtl.css' \
      upstream-elements/build/ assets/build/elements/
  fi

  # Copy static plugin assets (e.g., SVG sprites / icons) if present
  if [ -d "upstream-elements/assets" ]; then
    mkdir -p assets/build/elements/assets
    rsync -av upstream-elements/assets/ assets/build/elements/assets/
  fi

  if [ -d "upstream-elements/src/_shared/icons/sprites/material-symbols" ]; then
    mkdir -p assets/build/elements/assets/svg/symbols
    rsync -av --include='*.svg' --exclude='*' \
      upstream-elements/src/_shared/icons/sprites/material-symbols/ \
      assets/build/elements/assets/svg/symbols/
  fi

fi

echo "Upstream assets/ and assets/build/ synced successfully."
