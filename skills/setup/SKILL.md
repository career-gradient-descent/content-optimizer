---
name: setup
description: Builds a new owner's private career repo through an interview, ready for the pursue and tend skills. Use when career.md is missing, or when someone wants to start using Content Optimizer.
allowed-tools: Bash(uv run "${CLAUDE_PLUGIN_ROOT}/skills/pursue/scripts/render.py" *)
---

# Set up

Everything this plugin writes comes from the owner's own material, so the material is the work. Expect a few hours over several sittings, and save as you go so that they can stop at any point.

## The repo

The current directory should be a private git repo of the owner's, empty or nearly so. Offer to create one if it is not. Then copy from `${CLAUDE_SKILL_DIR}/assets/`:

- `CLAUDE.md` to the root: the map, and the rules that keep it true.
- `settings.json` into `.claude/settings.json`, merged with whatever is there: switches this plugin on here and nowhere else, whether it was installed on this machine or added to their Claude account.

## The interview

Ask about one thing at a time and follow what is interesting. Start from anything they already have (a resume, a public profile, an old application), and treat it as a prompt for questions: it was written to impress, and this is written to be true.

**`career.md`** comes first and matters most. Cover each role, project, qualification and publication: what they owned, what they built, what it changed and by how much, what went wrong, what they would do differently. Ask for real numbers and exact names, and record what they were not sure of as unsure. Then who they are: what drives the work, what they stop enjoying and why, the distinctions they keep drawing. Use their words. Length is welcome here.

**`preferences.md`** is what they have chosen: where they are heading, what "better" means and how much of it is worth a move, what they will not do, what to leave out and when. Date whatever will expire.

**`voice.md`** is how they sound. Ask for things they have written and liked, and work out the rules from those. Keep the best and worst examples in the file.

**`resume.yaml`** is their base resume, chosen from `career.md`. `${CLAUDE_SKILL_DIR}/assets/resume.yaml` shows the format. `uv run "${CLAUDE_PLUGIN_ROOT}/skills/pursue/scripts/render.py" resume.yaml` prints it. Settle it together, and keep only the YAML.

Leave a file out until there is something true to put in it. Finish by pursuing one real opportunity together.

## Beyond this machine

Once the material is good, offer to connect it to their phone, to a schedule and to Gemini. The steps are under "Connecting it" in `${CLAUDE_PLUGIN_ROOT}/MANUAL.md`: walk them through whichever they want.
