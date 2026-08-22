# shellcheck shell=bash

manifest_python() {
  if ! command -v python3 >/dev/null 2>&1; then
    printf 'python3 is required\n' >&2
    return 2
  fi
}

manifest_config_get() {
  local config_file=$1
  local key=$2
  manifest_python || return $?
  python3 - "$config_file" "$key" <<'PY'
import json
import sys

path, key = sys.argv[1], sys.argv[2]
with open(path, "r", encoding="utf-8") as handle:
    data = json.load(handle)
value = data.get(key)
if value is None:
    raise SystemExit(1)
if isinstance(value, list):
    print(*map(str, value), sep=chr(10))
else:
    print(value)
PY
}

manifest_upsert_entry() {
  local manifest_file=$1
  local prompt_name=$2
  local prompt_file=$3
  local sections_json=$4
  manifest_python || return $?
  python3 - "$manifest_file" "$prompt_name" "$prompt_file" "$sections_json" <<'PY'
import datetime
import json
import os
import sys

manifest_path, name, filename, sections_raw = sys.argv[1:5]
sections = [item for item in sections_raw.split(",") if item]
entry = {
    "name": name,
    "file": filename,
    "sections": sections,
    "created": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
}
if os.path.exists(manifest_path):
    with open(manifest_path, "r", encoding="utf-8") as handle:
        data = json.load(handle)
else:
    data = {"version": 1, "prompts": []}
prompts = data.setdefault("prompts", [])
for index, item in enumerate(prompts):
    if item.get("name") == name:
        prompts[index] = entry
        break
else:
    prompts.append(entry)
data["version"] = 1
os.makedirs(os.path.dirname(manifest_path) or ".", exist_ok=True)
with open(manifest_path, "w", encoding="utf-8") as handle:
    json.dump(data, handle, indent=2, sort_keys=True)
    handle.write(chr(10))
PY
}

manifest_json_valid() {
  local json_file=$1
  manifest_python || return $?
  python3 - "$json_file" <<'PY'
import json
import sys

with open(sys.argv[1], "r", encoding="utf-8") as handle:
    json.load(handle)
PY
}
