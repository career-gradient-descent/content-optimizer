---
name: refresh
description: Brings this repo up to date with current models, Claude Code and the outside services it relies on, preferring to delete. Use on a schedule or after a notable model or Claude Code release.
---

# Refresh

Better models and platforms should make this repo smaller. Find what they have made unnecessary, wrong or newly possible since the last commit that came from this skill (`git log --grep="^Refresh"`).

- **The model.** Which instructions does today's model follow without being told? Take them out one at a time and run the skill on an invented person and opportunity, more than once, because a single run proves little.
- **Claude Code.** Read the changelog and the pages for plugins, skills, hooks and cloud environments. Look for a built-in that replaces something here, and for behaviour this repo relies on that has changed.
- **Everything else.** Call each address in `skills/pursue/postings.md`. Check the pinned Typst version and the Gemini model name against their current releases. Look for new sanctioned ways to reach people and openings.

Open one pull request, titled `Refresh: …`, holding only what is worth the maintainer's attention, with the evidence for each change. For anything taken out of a skill, show the output before and after: the maintainer judges whether something was lost, since you cannot be both author and judge. Finding nothing is a good result, and needs no pull request. Leave alone the three rules under "What always holds" in `skills/pursue/SKILL.md`.
