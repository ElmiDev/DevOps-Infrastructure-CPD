#!/bin/bash
set -euo pipefail

# ------------------------------------------------------------------
# Script: system-permission-auditor.sh
# Purpose: Audits filesystem objects for security compliance (rwx).
# Reference Owner: Elmi Mohamud
# ------------------------------------------------------------------

# User Input for Target Resource
read -p "Enter filename/path to audit: " target

# Existence Check
if [[ -e "$target" ]]; then
    echo "[✔] Resource '$target' located."
else
    echo "[✘] CRITICAL: Resource '$target' not found."
    exit 1
fi

# Multi-Category Permission Audit
echo "--- Security Compliance Audit ---"
[[ -r "$target" ]] && echo "[READ]    : GRANTED" || echo "[READ]    : DENIED"
[[ -w "$target" ]] && echo "[WRITE]   : GRANTED" || echo "[WRITE]   : DENIED"
[[ -x "$target" ]] && echo "[EXECUTE] : GRANTED" || echo "[EXECUTE] : DENIED"
