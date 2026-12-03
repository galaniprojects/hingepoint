#!/usr/bin/env bash
# Build the release bundles into dist/.
#
#   scripts/build-bundles.sh [tag]
#
# plugins/hingepoint/ is exactly what ships; this script only zips it. Fails if the
# manifests and SKILL.md disagree on the version, or if a tag is given that is not
# v<version>. Produces:
#   dist/hingepoint-plugin-<version>.zip  plugins/hingepoint/ — plugin upload (claude.ai,
#                                         Claude Desktop, Claude Code)
#   dist/hingepoint-skill-<version>.zip   plugins/hingepoint/skills/hingepoint/ — skill-only
#                                         upload / manual install in any harness
set -euo pipefail
cd "$(dirname "$0")/.."

fail() { echo "error: $*" >&2; exit 1; }

plugin=plugins/hingepoint
version=$(jq -er .version "$plugin/.claude-plugin/plugin.json")
check() { [ "$2" = "$version" ] || fail "$1 has version '$2', expected '$version'"; }
check "$plugin/plugin.json" "$(jq -r .version "$plugin/plugin.json")"
check gemini-extension.json "$(jq -r .version gemini-extension.json)"
check .claude-plugin/marketplace.json "$(jq -r .metadata.version .claude-plugin/marketplace.json)"
check .cursor-plugin/marketplace.json "$(jq -r .metadata.version .cursor-plugin/marketplace.json)"
check "$plugin/skills/hingepoint/SKILL.md" \
  "$(sed -n 's/^  version: *"\{0,1\}\([^"]*\)"\{0,1\} *$/\1/p' "$plugin/skills/hingepoint/SKILL.md" | head -1)"
if [ -n "${1:-}" ]; then
  [ "$1" = "v$version" ] || fail "tag '$1' does not match version v$version"
fi
[ -z "$(find "$plugin" -type l)" ] || fail "symlinks under $plugin/ would not survive upload"
# Copies the release process keeps identical: one manifest in two places, and the skill's
# LICENSE and NOTICE at the plugin root and repo root.
cmp -s "$plugin/plugin.json" "$plugin/.claude-plugin/plugin.json" \
  || fail "$plugin/.claude-plugin/plugin.json differs from $plugin/plugin.json"
for f in LICENSE NOTICE; do
  for copy in "$plugin/$f" "$f"; do
    cmp -s "$plugin/skills/hingepoint/$f" "$copy" \
      || fail "$copy differs from $plugin/skills/hingepoint/$f (copy it over)"
  done
done

# Stage under a top-level hingepoint/ folder; fixed timestamps and sorted entries keep the
# zips reproducible.
rm -rf dist
mkdir -p dist/plugin dist/skill
cp -R "$plugin" dist/plugin/hingepoint
cp -R "$plugin/skills/hingepoint" dist/skill/hingepoint
bundle() { # <staging dir> <zip name>
  (cd "$1" \
    && find hingepoint -exec touch -t 198001010000 {} + \
    && find hingepoint -type f | LC_ALL=C sort | zip -X -q "../$2" -@)
}
plugin_zip="dist/hingepoint-plugin-$version.zip"
skill_zip="dist/hingepoint-skill-$version.zip"
bundle dist/plugin "$(basename "$plugin_zip")"
bundle dist/skill "$(basename "$skill_zip")"
rm -rf dist/plugin dist/skill

# List once, then grep the listing: `zipinfo | grep -q` trips pipefail via SIGPIPE.
plugin_list=$(zipinfo -1 "$plugin_zip")
skill_list=$(zipinfo -1 "$skill_zip")
grep -qx 'hingepoint/.claude-plugin/plugin.json' <<<"$plugin_list" \
  || fail "$plugin_zip: manifest not at hingepoint/.claude-plugin/plugin.json"
grep -qx 'hingepoint/skills/hingepoint/SKILL.md' <<<"$plugin_list" \
  || fail "$plugin_zip: skill missing"
grep -qx 'hingepoint/SKILL.md' <<<"$skill_list" \
  || fail "$skill_zip: SKILL.md not at hingepoint/SKILL.md"
! grep -qv '^hingepoint/' <<<"$plugin_list"$'\n'"$skill_list" \
  || fail "bundle contains entries outside hingepoint/"

echo "built $plugin_zip and $skill_zip"
