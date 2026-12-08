# Cr-Computing: Creative Computing Studio

Five weeks of practical work on the **Raspberry Pi 5** (Raspberry Pi OS), covering system administration, shell scripting, Bash-to-Python tool chaining, AI-assisted development and reflection.

## Repository structure

| Path | What it is |
|---|---|
| `Bash scripts/code.sh` | First script: greeting and current directory |
| `Bash scripts/variables.sh` | Variables, system variables (`$USER`, `$HOME`) and `read` input |
| `Bash scripts/git_start.sh` | Git helper: status, add, commit with a message, push |
| `Bash scripts/run_pipeline.sh` | **Tool chaining:** passes parameters from Bash to `Python/process_data.py` and logs each run (AI-assisted: Google Gemini, Claude) |
| `Bash scripts/system_info.sh` | System administration report: OS, kernel, Pi model, CPU temperature, disk, memory, IP (AI-assisted: Claude) |
| `Python/01_hello.py` | First Python script |
| `Python/process_data.py` | Reads `<username> <topic>` from the command line with `sys.argv` |
| `execution.log` | Log written by `run_pipeline.sh` |
| `notes/` | Obsidian notes |
| `ai-collaboration-log.md` | Prompts, iterations and accept/reject reasons for all AI-assisted code |
| `reflection.md` | Critical reflection on the five weeks |
| `repo_url.txt` | Link to this repository |

## Timeline (from the Git history)

| Week | Date | Work |
|---|---|---|
| 1 | 21 Sep 2026 | Repository created |
| 2 | 28 Sep 2026 | First commits ("First trial") |
| 3 | 5 Oct 2026 | `code.sh`, `variables.sh`, `git_start.sh` |
| 4 | 12 Oct 2026 | README, set up as an Obsidian vault, notes |
| 5 | 19 Oct 2026 | `run_pipeline.sh` + `process_data.py` (Bash to Python), files reorganised |
| Final | 8 Dec 2026 | Fixed permissions, fixed the pipeline path bug, added `system_info.sh`, documentation |

## How to run

```bash
chmod +x "Bash scripts"/*.sh Python/*.py      # once
"Bash scripts/run_pipeline.sh" martin          # Bash -> Python (asks for a topic)
"Bash scripts/system_info.sh"                  # system report
"Bash scripts/code.sh"
"Bash scripts/variables.sh"
python3 Python/01_hello.py
```

`run_pipeline.sh` runs `python3 Python/process_data.py "$USER_NAME" "$TOPIC_INPUT"`, and Python reads the values with `sys.argv[1]` and `sys.argv[2]`.

## AI use
Every AI-assisted script has a header naming the tool. Details are in `ai-collaboration-log.md`.
