#!/bin/bash
set -euo pipefail

# ------------------------------------------------------------------
# Script: automated-snapshot-engine.sh
# Purpose: Automates timestamped snapshots of environment assets.
# Reference Owner: Elmi Mohamud
# ------------------------------------------------------------------

# Source Directory Validation
read -p "Enter source directory for snapshot: " src_dir

if [[ ! -d "$src_dir" ]]; then
    echo "[✘] ERROR: Source directory '$src_dir' does not exist."
    exit 1
fi

# Define Snapshot Architecture
# Standardized ISO-style timestamp for sorting compatibility
timestamp=$(date +"%Y-%m-%d_%H-%M")
backup_dir="snapshot_$timestamp"

# Execution Phase
mkdir -p "$backup_dir"
echo "[!] Initializing state-capture in: $backup_dir"

# Aggregate .txt files using nullglob to avoid literal string errors
shopt -s nullglob
assets=("$src_dir"/*.txt)
count=0

echo "[!] Transferring assets to archive..."
for asset in "${assets[@]}"; do
    if [[ -f "$asset" ]]; then
        cp "$asset" "$backup_dir"/
        ((count++))
    fi
done

# Final Verification Report
echo "--- Snapshot Engine Summary ---"
echo "Status      : SUCCESS"
echo "Files Saved : $count"
echo "Destination : $(pwd)/$backup_dir"
