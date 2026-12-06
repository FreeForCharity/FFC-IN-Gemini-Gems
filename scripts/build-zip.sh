#!/usr/bin/env bash
# Build dist/free-for-charity-helper.zip, the file charities upload in Gemini (Skills > upload).
# Gemini wants a zip with SKILL.md in its main folder.
set -euo pipefail
cd "$(dirname "$0")/.."
SKILL="skills/free-for-charity-helper"
head -5 "$SKILL/SKILL.md" | grep -qx 'name: free-for-charity-helper' || { echo "::error::SKILL.md name must be free-for-charity-helper"; exit 1; }
mkdir -p dist
rm -f dist/free-for-charity-helper.zip
(cd "$SKILL" && zip -qr -X "../../dist/free-for-charity-helper.zip" SKILL.md LICENSE references)
unzip -l dist/free-for-charity-helper.zip
