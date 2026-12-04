#!/usr/bin/env bash
set -e

# 1. Pull latest changes from FAU-Elemental
git submodule update --remote --merge

# 2. Install dependencies and build WP assets
cd upstream
npm ci
npm run build
cd ..

# 3. Sync static assets to assets/ and compiled CSS/JS to assets/build/
rm -rf build assets
mkdir -p assets assets/build
cp -R upstream/assets/* assets/
cp -R upstream/build/* assets/build/

echo "Upstream assets/ and assets/build/ synced successfully."
