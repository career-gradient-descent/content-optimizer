---
name: create
description: "Produce or revise the tailored artifacts for an opportunity: resume and cover letter by default, plus application answers and outreach actions when research provides their inputs. Use once an opportunity is researched, and for any later content change to an existing artifact (a reworded bullet, a swapped emphasis, an applied vet finding)."
argument-hint: <opportunity-folder>
disable-model-invocation: false
allowed-tools: Read, Write, Edit, Glob, Grep, Bash(co *)
model: opus
effort: high
---

$ARGUMENTS

---

## What this does

Produce every artifact an opportunity needs, each one tailored to it: resume and cover letter by default, application answers when the opportunity has application questions to answer, and outreach actions when research has identified outreach targets. Each artifact surfaces the candidate's real material from `career.md`, shaped for this specific opportunity. Everything is written inside the opportunity's `artifacts/`.

## Inputs

For the given opportunity, read in full:

- `career.md`, the only source of the candidate's facts.
- the entire opportunity folder and the organisation-level files above it: the JD, all research, and anything else present (recorded rulings in `notes.md`, manual notes, extra material). Let the research signals drive what to tailor, and honour recorded rulings.
- `${CLAUDE_SKILL_DIR}/writing.md` for prose mechanics, `${CLAUDE_SKILL_DIR}/voice.local.md` for voice, and `${CLAUDE_SKILL_DIR}/strategy.local.md` for the candidate's cross-artifact calibration, then each artifact's own discipline at `${CLAUDE_SKILL_DIR}/<artifact>-strategy.md`.

## The discipline

Tailoring is the whole job, and it has a precise shape:

- **Commit before drafting.** Write one line before any prose: after reading, this reviewer should believe X. X is about the candidate, never about fit; a different strong applicant could not truthfully carry it; at least three `career.md` facts back it. The summary is written from X and never quotes it (the reader sees X's consequences, not its wording); signals that do not serve X live in bullets and skills, and the cover letter argues X for this company. Record it as a `# thesis:` comment atop each artifact source.
- **Tailor by selection and arrangement, never by imitation.** Choose which true material to surface, and how to order and weight it, for this opportunity's audience. Hold the candidate's own calibrated voice.
- **Map signals to decisions, not to claims.** Research yields signals: who reads this, what they value, the ATS, the culture. Signals drive selection, ordering, and emphasis. Claims come only from `career.md`, which overrides every other source on candidate-facts: research describes the opportunity, and a capability it asserts is never evidence the candidate has it.
- **Aim at the deepest genuine match, stated as concrete evidence.** Readers score concrete: named systems, real metrics, canonical technology names. Spend a meta-skill (learning velocity, leverage, adaptability, craft) as a named-artifact-plus-metric cluster on one line, never as an adjective.
- **The provenance bar.** A named technology, tool, framework, or method appears as held only where `career.md` records it done or used. An episode licenses what it necessarily contains ("when did you use X?" answers by pointing at the episode, with no reframing), never what it merely makes adjacent. Technology `career.md` shows only as studied or aspired may appear solely inside explicitly exploratory phrasing, never in a skills row, a bullet implying use, or metadata. Adjacency and learning speed never promote a token.
- **A missing card is the candidate's call, not yours.** When a role values a capability the candidate plausibly holds but `career.md` does not record, flag the suspected under-record for the candidate to confirm; never self-license the claim. A valued facet the default resume lacks is a calibration gap to raise, never a licence for greenfield.
- **Revision is creation.** A change to an existing artifact's content, at any stage and of any size, runs under this same discipline: same sources, same provenance bar, the self-check re-run over what changed, then re-render.
- **Fixed and flexible.** Each artifact holds some dimensions fixed across every opportunity and lets others flex per opportunity. Its strategy file draws that line; honor it exactly. The resume in particular allows only specific, bounded variation.
- **Fit reads as discovered, not engineered.** The result should look like a strong candidate who naturally suits the role, never a document reverse-engineered from the posting.

## Producing each artifact

Read the matching strategy file before producing. Each artifact has a fixed output, all inside the opportunity's `artifacts/`:

- **resume** → `resume.yaml`, rendered with `co render` to `resume.tex` and `resume.pdf`.
- **cover letter** → `cover-letter.yaml`, rendered with `co render` to `cover-letter.tex` and `cover-letter.pdf`.
- **application answers** → `answers.md`.
- **outreach actions** → `outreach.md`.

Before rendering, run `writing.md`'s retell and job-ad self-checks on every prose surface. For the rendered artifacts, after rendering read the resulting PDF and check it renders cleanly and fills its target length before finishing.
