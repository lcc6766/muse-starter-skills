#!/usr/bin/env bash
# muse-starter-skills install script
# 1. Copy the 3 bundled original skills into ~/workspace/custom-skills/
# 2. Fetch third-party skills from their original repos (licenses stay upstream)
# Usage: bash install.sh [--third-party|--bundled-only]
set -euo pipefail

DEST="${HOME}/workspace/custom-skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "== 1/2 Bundled original skills -> $DEST =="
for s in spec-first self-correct claim-check; do
  mkdir -p "$DEST/$s"
  cp "$SCRIPT_DIR/skills/$s/SKILL.md" "$DEST/$s/SKILL.md"
  [ -f "$SCRIPT_DIR/skills/$s/skill.yaml" ] && cp "$SCRIPT_DIR/skills/$s/skill.yaml" "$DEST/$s/skill.yaml"
  echo "  installed $s"
done

if [ "${1:-}" = "--bundled-only" ]; then
  echo "Done (bundled only). Verify with: muse.skill_search"
  exit 0
fi

echo "== 2/2 Third-party skills (from upstream repos) =="
echo "  Licenses stay with the original authors; check each repo before use."

# Anthropic official skills (Apache-2.0): frontend-design, pdf
echo "  - anthropics/skills (frontend-design, pdf)..."
git clone --depth 1 --filter=blob:none --sparse https://github.com/anthropics/skills.git "$TMP/anthropics-skills" 2>/dev/null || git clone --depth 1 https://github.com/anthropics/skills.git "$TMP/anthropics-skills"
for s in frontend-design pdf; do
  mkdir -p "$DEST/$s"
  cp -r "$TMP/anthropics-skills/skills/$s/"* "$DEST/$s/" 2>/dev/null || cp -r "$TMP/anthropics-skills/$s/"* "$DEST/$s/" 2>/dev/null || echo "  WARN: $s not found in anthropics/skills, install it manually"
  echo "  installed $s"
done

# JuliusBrussee/caveman (Apache-2.0)
echo "  - JuliusBrussee/caveman..."
git clone --depth 1 https://github.com/JuliusBrussee/caveman.git "$TMP/caveman" 2>/dev/null || true
if [ -d "$TMP/caveman" ]; then
  mkdir -p "$DEST/caveman"
  cp "$TMP/caveman/SKILL.md" "$DEST/caveman/" 2>/dev/null || cp "$TMP/caveman/skills/caveman/SKILL.md" "$DEST/caveman/" 2>/dev/null || echo "  WARN: caveman SKILL.md not found, check the repo layout"
  cp "$TMP/caveman/LICENSE" "$DEST/caveman/" 2>/dev/null || true
  echo "  installed caveman"
fi

# blader/humanizer (MIT)
echo "  - blader/humanizer..."
git clone --depth 1 https://github.com/blader/humanizer.git "$TMP/humanizer" 2>/dev/null || true
if [ -d "$TMP/humanizer" ]; then
  mkdir -p "$DEST/humanizer"
  cp "$TMP/humanizer/SKILL.md" "$DEST/humanizer/" 2>/dev/null || find "$TMP/humanizer" -name SKILL.md -exec cp {} "$DEST/humanizer/" \; 2>/dev/null || echo "  WARN: humanizer SKILL.md not found, check the repo layout"
  echo "  installed humanizer"
fi

# mvanhorn/last30days-skill (MIT)
echo "  - mvanhorn/last30days-skill..."
git clone --depth 1 https://github.com/mvanhorn/last30days-skill.git "$TMP/last30days" 2>/dev/null || true
if [ -d "$TMP/last30days" ]; then
  mkdir -p "$DEST/last30days"
  cp -r "$TMP/last30days/"* "$DEST/last30days/" 2>/dev/null || true
  echo "  installed last30days (see its INSTALL notes for API keys / toolchain)"
fi

# jakubkrehel/skills (MIT): better-interface, better-typography, better-colors, upskill
echo "  - jakubkrehel/skills (better-*, upskill)..."
git clone --depth 1 https://github.com/jakubkrehel/skills.git "$TMP/jk-skills" 2>/dev/null || true
if [ -d "$TMP/jk-skills" ]; then
  for s in better-interface better-typography better-colors upskill; do
    src="$(find "$TMP/jk-skills" -maxdepth 3 -type d -name "$s" | head -1)"
    if [ -n "$src" ]; then
      mkdir -p "$DEST/$s"
      cp -r "$src/"* "$DEST/$s/"
      echo "  installed $s"
    else
      echo "  WARN: $s not found in jakubkrehel/skills, install it manually"
    fi
  done
fi

echo "Done. Verify with: muse.skill_search (search spec-first, claim-check, frontend-design, ...)"
