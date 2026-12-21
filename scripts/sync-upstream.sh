#!/usr/bin/env bash
set -euo pipefail

# 1. Pull latest changes from all upstream submodules
git submodule update --remote --merge

# 2. Build & Sync FAU-Elemental Theme (upstream/FAU-elemental)
if [ -d "upstream/FAU-Elemental" ]; then
  echo "Building upstream/FAU-Elemental..."
  (
    cd upstream/FAU-Elemental
    npm ci
    npm run build
  )

  rm -rf assets/build assets/images assets/fonts assets/svg
  mkdir -p assets/build assets/js
  cp -R upstream/FAU-Elemental/assets/* assets/
  cp -R upstream/FAU-Elemental/build/* assets/build/

  # Rewrite ../../assets/ to ../../ in compiled CSS so fonts/icons resolve cleanly
  find assets/build -name "*.css" -exec sed -i 's|\.\./\.\./assets/|../../|g' {} +
fi

# 3. Build & Sync RRZE Elements Blocks (upstream/rrze-elements-blocks)
if [ -d "upstream/rrze-elements-blocks" ]; then
  echo "Building upstream/rrze-elements-blocks..."
  (
    cd upstream/rrze-elements-blocks
    npm install --no-audit --no-fund
    npm run build
  )

  rm -rf assets/build/elements
  mkdir -p assets/build/elements

  if [ -d "upstream/rrze-elements-blocks/build" ]; then
    rsync -av \
      --exclude='*.map' \
      --exclude='*.php' \
      --exclude='index.js' \
      --exclude='index.css' \
      --exclude='*-rtl.css' \
      upstream/rrze-elements-blocks/build/ assets/build/elements/
  fi

  # Sync Material Symbols SVGs used by {% icon name="symbols ..." %}
  mkdir -p assets/build/elements/assets/svg/symbols
  if [ -d "upstream/rrze-elements-blocks/src/_shared/icons/symbols" ]; then
    rsync -av --include='*.svg' --exclude='*' \
      upstream/rrze-elements-blocks/src/_shared/icons/symbols/ \
      assets/build/elements/assets/svg/symbols/
  # elif [ -d "upstream/rrze-elements-blocks/src/_shared/icons/sprites/material-symbols" ]; then
  #   rsync -av --include='*.svg' --exclude='*' \
  #     upstream/rrze-elements-blocks/src/_shared/icons/sprites/material-symbols/ \
  #     assets/build/elements/assets/svg/symbols/
  fi

  if [ -d "upstream/rrze-elements-blocks/assets" ]; then
    mkdir -p assets/build/elements/assets
    rsync -av upstream/rrze-elements-blocks/assets/ assets/build/elements/assets/
  fi

  if [ -d "upstream/rrze-elements-blocks/src/_shared/icons/sprites/fau-icons" ]; then
    mkdir -p assets/build/elements/assets/svg/fau-icons
    rsync -av --include='*.svg' --exclude='*' \
      upstream/rrze-elements-blocks/src/_shared/icons/sprites/fau-icons/ \
      assets/build/elements/assets/svg/fau-icons/
  fi
fi

# 4. Sync FAU Orga Breadcrumb assets & generate structure YAMLs
if [ -d "upstream/fau-orga-breadcrumb" ]; then
  echo "Syncing upstream/fau-orga-breadcrumb..."
  (
    cd upstream/fau-orga-breadcrumb
    npm ci
    npm run build
  )

  rm -rf assets/build/orga-breadcrumb
  mkdir -p assets/build/orga-breadcrumb

  if [ -d "upstream/fau-orga-breadcrumb/build" ]; then
    cp upstream/fau-orga-breadcrumb/build/fau-orga-breadcrumb.css assets/build/orga-breadcrumb/
    cp upstream/fau-orga-breadcrumb/build/fau-orga-breadcrumb.js assets/build/orga-breadcrumb/
    cp upstream/fau-orga-breadcrumb/build/modal-cleanup.js assets/build/orga-breadcrumb/
  fi

  python3 scripts/generate-structure.py
fi

# 5. rrze-legal
if [ -d "upstream/rrze-legal" ]; then
  echo "==> Syncing rrze-legal..."
  (
    cd upstream/rrze-legal
    if [ -f "package.json" ]; then
      npm ci
      npm run build
    fi
  )

  mkdir -p assets/build/legal
  if [ -f "upstream/rrze-legal/build/rrze-legal.css" ]; then
    cp upstream/rrze-legal/build/rrze-legal.css assets/build/legal/
  fi

  echo "==> Generating legal defaults and Liquid templates..."
  python3 scripts/generate-legal.py
fi

# 6. fau-oembed
if [ -d "upstream/fau-oembed" ]; then
  echo "==> Syncing fau-oembed..."
  rm -rf assets/build/oembed
  mkdir -p assets/build/oembed

  if [ -d "upstream/fau-oembed/assets/css" ]; then
    cp upstream/fau-oembed/assets/css/*.css assets/build/oembed/
  fi
fi

# 7. rrze-calendar 
if [ -d "upstream/rrze-calendar" ]; then
  echo "==> rrze-calendar..."
  rm -rf assets/build/calendar
  mkdir -p assets/build/calendar

  if [ -d "upstream/rrze-calendar/build" ]; then
    cp upstream/rrze-calendar/build/*.css assets/build/calendar/
  fi
fi

echo "All upstream submodules and data files synced successfully."


# generate the icon-glossary manifest
ruby -rjson -e '
  css_icons = File.read("assets/build/css/theme.css").scan(/--icon-([a-z0-9-]+)/).flatten.uniq.sort
  svg_root = "assets/build/elements/assets/svg"
  svgs = {}
  %w[fau-icons brands regular solid symbols].each do |dir|
    svgs[dir] = Dir.glob("#{svg_root}/#{dir}/*.svg").map { |p| File.basename(p, ".svg") }.sort
  end
  File.write("docs/_data/icon_glossary.json", JSON.generate({ "css" => css_icons, "svg" => svgs }))
  puts "Wrote #{css_icons.size} CSS icons + #{svgs.values.flatten.size} SVG icons"
'
