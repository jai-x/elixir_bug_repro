#!/usr/bin/env bash
set -e

echo "-- Clean state ---"
mix clean

echo ""
echo "--- Step 1: compile with stub only (outer.ex, no outer/inner.ex) ---"
mv lib/outer/inner.ex lib/outer/inner.ex.bak
mix compile

echo ""
echo "--- Step 2: add outer/inner.ex and recompile (incremental) ---"
mv lib/outer/inner.ex.bak lib/outer/inner.ex
mix compile
