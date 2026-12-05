#!/usr/bin/env bash
set -euo pipefail

TOP="${1:-$PWD}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_ROOT="$SCRIPT_DIR/patches"

declare -A REPO_MAP=(
  ["device_lge_hammerhead"]="device/lge/hammerhead"
  ["external_libjpeg-turbo"]="external/libjpeg-turbo"
  ["frameworks_av"]="frameworks/av"
  ["frameworks_base"]="frameworks/base"
  ["packages_apps_Settings"]="packages/apps/Settings"
  ["packages_providers_ContactsProvider"]="packages/providers/ContactsProvider"
  ["packages_services_Telephony"]="packages/services/Telephony"
  ["vendor_dumbos"]="vendor/dumbos"
  ["vendor_partner_gms"]="vendor/partner_gms"
)

for key in "${!REPO_MAP[@]}"; do
  rel="${REPO_MAP[$key]}"
  repo_dir="$TOP/$rel"
  pdir="$PATCH_ROOT/$key"
  [ -d "$pdir" ] || continue
  [ -d "$repo_dir/.git" ] || { echo "WARN: missing repo $repo_dir"; continue; }

  for patch in "$pdir"/*.patch; do
    [ -f "$patch" ] || continue
    subj=$(grep -m1 '^Subject: ' "$patch" | sed 's/^Subject: \[PATCH[^]]*\] //')
    if git -C "$repo_dir" log -n 20 --format=%s | grep -Fxq "$subj"; then
      echo "SKIP (commit present): $rel -> $subj"
      continue
    fi
    if git -C "$repo_dir" apply --check --reverse "$patch" >/dev/null 2>&1; then
      echo "SKIP (already in tree): $rel -> $(basename "$patch")"
      continue
    fi
    echo "APPLY: $rel -> $(basename "$patch")"
    if ! git -C "$repo_dir" am --3way "$patch"; then
      git -C "$repo_dir" am --abort || true
      git -C "$repo_dir" apply --index "$patch"
      git -C "$repo_dir" commit -m "$subj"
    fi
  done
done

echo "ALL PATCHES APPLIED."
