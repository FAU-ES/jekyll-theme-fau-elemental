#!/bin/bash
set -e

# 1. Pull latest upstream changes
git submodule update --remote --merge

# 2. Install dependencies and build WordPress assets
cd _upstream
npm ci
npm run build
cd ..

# 3. Sync compiled CSS, JS, and static assets to Jekyll
rm -rf assets/build assets/static
cp -r _upstream/build assets/build
cp -r _upstream/assets assets/static

# 4. Fix relative font/image paths in compiled CSS if necessary
find assets/build -name "*.css" -exec sed -i 's|\.\./assets/|../static/|g' {} +

echo "Assets synced successfully."
