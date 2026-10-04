# prompt-dir-kit

A small bash toolkit for starting a prompt library without hand-building folders. It creates a prompts directory, copies a starter file, and records the result in a manifest.

## Quick start

```bash
git clone https://github.com/adeadua/prompt-dir-kit.git
cd prompt-dir-kit
./bin/prompts-init --dir prompts
./bin/prompts-lint --dir prompts
```

The first command writes `prompts/starter.md` and `prompts/manifest.json`. The second command checks that every prompt has the sections named in `config/prompts.json`.

## Commands

`bin/prompts-init` builds the folder and manifest.

| Flag | Default | What it does |
| --- | --- | --- |
| `--dir DIR` | `prompts` | Folder that holds prompt files and the manifest. |
| `--template FILE` | `templates/prompt.md` | Source file copied for the starter prompt. |
| `--name NAME` | `starter` | Base name for the starter prompt. |
| `--force` | off | Replaces an existing starter file. |
| `--dry-run` | off | Prints planned writes without touching disk. |
| `--help` | - | Shows command help. |

`bin/prompts-lint` checks the manifest and prompt sections.

| Flag | Default | What it does |
| --- | --- | --- |
| `--dir DIR` | `prompts` | Folder to inspect. |
| `--manifest FILE` | `DIR/manifest.json` | Manifest to validate. |
| `--strict` | off | Treats unlisted prompt files as errors. |
| `--json` | off | Prints a JSON report. |
| `--help` | - | Shows command help. |

Exit codes: `0` clean, `1` lint failures, `2` usage or missing files.

## Sample run

```bash
$ ./bin/prompts-init --dir demo/prompts
wrote prompt: demo/prompts/starter.md
updated manifest: demo/prompts/manifest.json
$ ./bin/prompts-lint --dir demo/prompts
checked 1 prompt(s): ok
```

If a section is missing, the lint output names the file and heading:

```text
error: starter.md: missing section Constraints
checked 1 prompt(s): failed
```

## Tests

```bash
./tests/smoke.sh
```

The smoke test uses a temporary directory, so it does not touch your real prompts.
