# Working on Content Optimizer

This repo is the method. The people who use it keep their own material in a private repo, and this plugin is loaded there. Open this repo only to improve the method.

- **Nobody's data lives here.** Every rule has to hold for a stranger: no one's voice, situation, employers or market. Examples are invented.
- **The model is the engine.** Write down only what a capable model would get wrong without being told. When in doubt, take the line out and see what happens. A script is for work that must come out the same every time.
- **A push here runs on other people's machines.** Copies on Claude accounts follow `main`; local ones when their owner updates. Change it through a pull request, and keep the branch protected.
- **One home per idea.** Skills carry judgement, `scripts/` carry exact steps, `hooks/` carry what must never be skipped.

`claude plugin validate . --strict` should pass apart from the missing version, which is deliberate: users follow `main`. From a scratch folder, try a change with `claude --plugin-dir <this repo> --settings '{"enabledPlugins":{"content-optimizer@inline":true}}'`. `uv run skills/pursue/scripts/render.py skills/setup/assets/resume.yaml` renders every shape a section can take; delete the PDF afterwards.
