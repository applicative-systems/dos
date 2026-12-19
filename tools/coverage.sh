#!/usr/bin/env bash
# Lists catalog controls (id, level, status, uuid, title) and whether mapping/mapping.json covers them.
# The uuid is what mapping entries pin (see tools/consistency.jq).
set -euo pipefail
cd "$(dirname "$0")/.."
catalog=$(nix build .#catalog --no-link --print-out-paths)
jq -r --slurpfile m mapping/mapping.json '
  def prop($n): [.props[] | select(.name == $n) | .value] | first;
  [.catalog.groups[]|..|objects|select(has("parts") and has("props") and (prop("label")|test("^[A-Z]+\\.[0-9]+\\.[0-9]+$")))]
  | .[] | prop("label") as $id
  | [$id, prop("sec_level"), ($m[0][$id].status // "unmapped"), prop("alt-identifier"), .title] | @tsv
' "$catalog"
