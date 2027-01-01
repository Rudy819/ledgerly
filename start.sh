#!/usr/bin/env bash
# Ledgerly launcher for macOS / Linux
cd "$(dirname "$0")"
if [ ! -d node_modules/electron ]; then
  echo "First run: installing Electron (one time only)…"
  npm install
fi
npm start
