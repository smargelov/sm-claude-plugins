#!/usr/bin/env bash
#
# Build ZIP bundles for upload into Claude Desktop (chat) and Claude Cowork.
#
# Produces:
#   <out>/plugins/<plugin-name>.zip   — whole plugin (Cowork → Browse plugins → upload).
#   <out>/skills/<skill-name>.zip     — single skill (Desktop → Settings → Skills,
#                                       and Cowork → Customize → Skills).
#   <out>/SHA256SUMS.txt              — checksums for all ZIPs.
#
# This is the SAME script that the GitHub Actions workflow invokes, so the local build
# and the CI build are bit-identical (modulo zip metadata).
#
# Usage:
#   scripts/build-skill-bundles.sh                # default output: ./dist
#   scripts/build-skill-bundles.sh ./out          # custom output directory
#
# Requirements: bash 3.2+, zip, python3, shasum (or sha256sum). macOS and Ubuntu both
# ship these by default.

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." &>/dev/null && pwd)"
OUTPUT_DIR="${1:-${REPO_ROOT}/dist}"

cd "${REPO_ROOT}"

# --- Tooling preflight -----------------------------------------------------------------

for tool in zip python3; do
  if ! command -v "${tool}" >/dev/null 2>&1; then
    echo "ERROR: required tool '${tool}' is not installed." >&2
    exit 1
  fi
done

# Pick whichever sha256 tool is available (macOS uses shasum, Ubuntu uses sha256sum).
if command -v sha256sum >/dev/null 2>&1; then
  SHA_CMD=(sha256sum)
elif command -v shasum >/dev/null 2>&1; then
  SHA_CMD=(shasum -a 256)
else
  echo "ERROR: neither sha256sum nor shasum is available." >&2
  exit 1
fi

# --- 1. Validate JSON manifests --------------------------------------------------------

echo "==> Validating JSON manifests"
python3 -c "import json; json.load(open('.claude-plugin/marketplace.json'))"
echo "  OK  .claude-plugin/marketplace.json"
for manifest in plugins/*/.claude-plugin/plugin.json; do
  python3 -c "import json; json.load(open('${manifest}'))"
  echo "  OK  ${manifest}"
done

# --- 2. Verify each marketplace entry resolves on disk ---------------------------------

echo
echo "==> Verifying marketplace plugin sources"
python3 - <<'PY'
import json, os, sys
m = json.load(open(".claude-plugin/marketplace.json"))
for p in m["plugins"]:
    src = p["source"]
    manifest = os.path.join(src, ".claude-plugin", "plugin.json")
    if not os.path.isfile(manifest):
        print(f"FAIL {p['name']}: {manifest} missing"); sys.exit(1)
    print(f"  OK  {p['name']} -> {src}")
PY

# --- 3. Build ZIPs ---------------------------------------------------------------------

echo
echo "==> Building bundles into ${OUTPUT_DIR}"
rm -rf "${OUTPUT_DIR}"
mkdir -p "${OUTPUT_DIR}/plugins" "${OUTPUT_DIR}/skills"

# Skill names must be unique across plugins, otherwise per-skill ZIPs would clobber
# each other. Use a newline-separated "<skill>|<plugin>" string instead of `declare -A`
# so this works on macOS's stock bash 3.2 too.
SEEN_PAIRS=""

shopt -s nullglob
for plugin_dir in plugins/*/; do
  plugin_dir="${plugin_dir%/}"
  plugin_name="$(basename "${plugin_dir}")"
  echo "  [${plugin_name}]"

  # Per-plugin ZIP. Archive root = the plugin folder itself.
  plugin_zip="${OUTPUT_DIR}/plugins/${plugin_name}.zip"
  rm -f "${plugin_zip}"
  (
    cd plugins
    zip -rq "${plugin_zip}" "${plugin_name}" \
      -x "*/.DS_Store" \
      -x "*/node_modules/*" \
      -x "*.zip"
  )
  echo "    plugin -> $(basename "${plugin_zip}")"

  # Per-skill ZIPs.
  for skill_dir in "${plugin_dir}"/skills/*/; do
    skill_dir="${skill_dir%/}"
    skill_name="$(basename "${skill_dir}")"

    # SKILL.md is mandatory for a valid skill; skip and warn otherwise.
    if [[ ! -f "${skill_dir}/SKILL.md" ]]; then
      echo "    SKIP  ${skill_name}: missing SKILL.md" >&2
      continue
    fi

    # Collision check.
    prior_plugin="$(printf '%s\n' "${SEEN_PAIRS}" | awk -F'|' -v n="${skill_name}" '$1==n {print $2; exit}')"
    if [[ -n "${prior_plugin}" ]]; then
      echo "ERROR: skill '${skill_name}' is in both '${prior_plugin}' and '${plugin_name}'." >&2
      echo "       Per-skill ZIP names would collide. Rename one or update this script to prefix." >&2
      exit 1
    fi
    SEEN_PAIRS="${SEEN_PAIRS}${skill_name}|${plugin_name}
"

    skill_zip="${OUTPUT_DIR}/skills/${skill_name}.zip"
    rm -f "${skill_zip}"
    (
      cd "${plugin_dir}/skills"
      zip -rq "${skill_zip}" "${skill_name}" \
        -x "*/.DS_Store" \
        -x "*.zip"
    )
    echo "    skill  -> $(basename "${skill_zip}")"
  done
done

# --- 4. Generate checksums -------------------------------------------------------------

echo
echo "==> Generating SHA256 checksums"
(
  cd "${OUTPUT_DIR}"
  # find -print0 + sort -z + xargs -0 stays robust against unusual filenames.
  find plugins skills -type f -name '*.zip' -print0 |
    sort -z |
    xargs -0 "${SHA_CMD[@]}" > SHA256SUMS.txt
  cat SHA256SUMS.txt
)

# --- 5. Summary ------------------------------------------------------------------------

echo
echo "==> Done. Bundles ready in ${OUTPUT_DIR}"
echo "    Upload paths:"
echo "      Plugin ZIPs  -> Cowork -> Customize -> Browse plugins -> Upload custom plugin"
echo "      Skill  ZIPs  -> Desktop -> Settings -> Capabilities -> Skills -> Upload skill"
echo "      Skill  ZIPs  -> Cowork  -> Customize -> Skills -> '+' -> Upload"
