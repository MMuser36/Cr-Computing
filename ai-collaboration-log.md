# AI Collaboration Log

Every AI-assisted change in this repository is recorded here: the tool, the prompts, the code iterations, and why suggestions were accepted or rejected. Each AI-assisted script also has a header comment naming the tool.

| # | Date | Tool | File(s) | Outcome |
|---|---|---|---|---|
| 1 | Oct 2026 (week 5) | Google Gemini | `Bash scripts/run_pipeline.sh` | Accepted |
| 2 | 8 Dec 2026 | Claude Opus 5.5 (Anthropic) | `run_pipeline.sh`, `system_info.sh`, `README.md` | Partly accepted, one approach rejected |

---

## Entry 1: Validation logic in run_pipeline.sh (Google Gemini, week 5)

**Prompt (reconstructed from memory; I did not save the original):**
> How do I make my bash script check that the Python file exists, and stop if the user leaves the topic empty?

**What Gemini suggested:**
- `if [ ! -f "$PYTHON_SCRIPT" ]` to stop with an error if the Python file is missing
- `USER_NAME="${1:-$USER}"` to use the `$USER` system variable when no name is given
- `if [ -z "$TOPIC_INPUT" ]` to reject a blank topic
- Saving `$?` (the exit code) and writing a timestamped line to `execution.log` with `>>`

**Decision:** accepted. Without these checks the script would pass bad input to Python or crash with an unclear error.

**Evidence it worked:** `execution.log` shows a successful run on 2026-10-19 11:58:56 (user `martinmutlu`, topic `cp language`).

**What I learned:** I did not save my prompt, so this entry had to be reconstructed. From now on I save prompts as I go.

---

## Entry 2: Finding and fixing the path bug (Claude, 8 Dec 2026)

**My prompts (copied from the chat):**
> "i need to create i repostry just with all work i did on my lesson"

> "you are my personal tutor explain everything to me methodically. and at the same time help me complete the assignment"

> "can you give me command to delete everythin i done before and i wanna go over again"

### Iteration 1: AI did the work, and I rejected it
Claude first fixed the repo itself and sent me a finished zip. I **rejected** this: I deleted the copy with `rm -rf` and cloned my repo again with `git clone`, so I could do each step myself and understand it. Every commit after `8a637a6` was typed and committed by me.

### Iteration 2: finding the bug
I ran `"Bash scripts/run_pipeline.sh" martin` and got:**Cause:** `PYTHON_SCRIPT="process_data.py"` is a relative path, so Bash looked in my current folder (`pwd`), not in `Python/`. It worked in October because all the files were in one folder. My "Clean up" commit moved them into separate folders and broke it without me noticing.

### Iteration 3: the fix (accepted)
Claude explained the fix. I typed it in nano myself:
```bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
PYTHON_SCRIPT="$REPO_ROOT/Python/process_data.py"
LOG_FILE="$REPO_ROOT/execution.log"
```
**Why accepted:** the paths are now built from the script's own location, so it works from any folder.
**Tested:** from the repo root, from inside `Bash scripts/`, and from my home folder. All three printed `Status: Processing completed successfully.`

**Also rejected:** Claude's first version used `${BASH_SOURCE[0]}`. I used `$0` instead because it is simpler and I could explain it.

**Not done (deferred):** Claude suggested taking the topic as a second parameter (`$2`). During testing I twice typed my next command while `read` was still waiting, and it was taken as the topic. A `$2` option would stop that. I kept the prompt for now and noted it as an improvement.

### Iteration 4: permissions
`ls -l` showed my Python files were `-rw-r--r--` (not executable). I fixed them with `chmod +x Python/*.py` (Git recorded `mode change 100644 => 100755`).

### Iteration 5: system_info.sh (accepted, AI-generated)
Claude generated a system report script (kernel, OS, Pi model, CPU temperature with `vcgencmd`, disk, memory, IP). I checked that it uses `command -v` before Pi-only commands, so it doesn't crash on my Mac. I ran it on my Mac and it finished with `Report complete.`

### Iteration 6: README, repo URL, pushing
Claude drafted `README.md`. I created `repo_url.txt` myself with `echo ... >` and `>>`. My first `git push` failed (`Password authentication is not supported`), so I created a GitHub personal access token and pushed again.

---

## Summary

| Suggestion | Decision | Reason |
|---|---|---|
| Gemini: file and input checks | Accepted | Stops errors early |
| Claude: finished repo zip | **Rejected** | I wanted to do and understand each step myself |
| Claude: path fix | Accepted (`$0` version) | Fixed a real bug and I can explain it |
| Claude: `$2` topic parameter | Deferred | Good idea, noted for next time |
| Claude: `system_info.sh` | Accepted | Read and tested; safe on Mac and Pi |
