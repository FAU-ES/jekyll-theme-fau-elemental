#!/usr/bin/env bash
set -e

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

# Rewrite ../../assets/ to ../../ in compiled CSS so fonts/icons resolve cleanly
find assets/build -name "*.css" -exec sed -i 's|\.\./\.\./assets/|../../|g' {} +

echo "Upstream assets/ and assets/build/ synced successfully."
