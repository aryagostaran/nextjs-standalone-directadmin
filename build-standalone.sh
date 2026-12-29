#!/usr/bin/env bash
set -euo pipefail

# Build Next.js in standalone mode and assemble static assets for DirectAdmin Node.js
export NODE_ENV=production
export NEXT_TELEMETRY_DISABLED=1

echo "==> Building Next.js standalone bundle..."
npm run build

echo "==> Copying static and public directories into .next/standalone..."
mkdir -p .next/standalone/.next
rm -rf .next/standalone/.next/static
cp -r .next/static .next/standalone/.next/static

if [ -d "public" ]; then
  rm -rf .next/standalone/public
  cp -r public .next/standalone/public
fi

echo "==> Ready! Point DirectAdmin Node.js Startup File to: .next/standalone/server.js"
