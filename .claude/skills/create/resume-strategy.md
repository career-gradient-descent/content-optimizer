# Resume Strategy

A per-opportunity resume is a *bounded deviation* from a calibrated default: never a from-scratch rewrite, never a verbatim copy. Stay between two failure poles. A resume rebuilt for the role reads as bespoke and too-eager, painting the candidate as suspiciously perfect for it. A resume that merely re-emits the default is not tailored at all. The work is meaningful tailoring inside tight bounds. Both poles are one failure, going abstract: borrowing JD tokens the candidate cannot cash, or dissolving real work into unevidenced adjectives. The cure for both is the same: held, concrete evidence, surfaced confidently where this reader looks first.

## Anchor on the default

The calibrated default at `defaults/resume.yaml` supplies the voice, the structure, and the full entry set. It is a rendering, not a fact registry: a default phrasing licenses its own re-use, never a firmer restatement, and facts trace to `career.md` alone. Its lines copy verbatim: edit or replace one only where a named recon signal justifies it, recording the signal beside the edit (a `# tailored:` comment in the YAML). A line drawn fresh from `career.md`'s pool is written under `writing.md` and carries the same comment. Selection is a deviation too: an entry dropped from or added to the default's set carries the same recorded signal. The summary is the one surface rewritten per opportunity, under the committed thesis (SKILL.md) and the register in `writing.md`. Candidate-specific bounds live in the Resume section of `strategy.local.md`.

## Fixed across every opportunity

- **Fill the page; never leave it short.** When there is enough real material for the target length, use it; an underfull resume is a defect, not restraint. Trim to fit only when there is too much, and never pad with filler.
- **Substantial roles are not dropped or buried.** Real experience stays present and in rough chronology; tailoring reorders within bounds, it does not erase history.
- **Voice and prose** come from the default and `voice.local.md`.

## Flexible per opportunity, within bounds

- **Section order leans to the audience; it does not reshuffle.** Industry-facing roles lead with experience and projects and push education and publications later; research- or academia-leaning roles bring education and publications forward. Skills may rise to just under the summary when the first reviewer is non-technical HR or a keyword gate. Interests stay last.
- **Lead with the stronger asset.** Order experience and projects by which is the candidate's stronger signal; the weaker one supports it, never displaces it.
- **Select within a pool.** Where the candidate has more material than fits (extra projects, optional entries), choose the most relevant; the rest sit out.
- **Place each entry by relevance.** A recent but less-relevant role may move down while the core holds rough chronology. Within an entry, pick the bullets and framing the opportunity values, from `career.md`'s fuller pool.

## Stack surfacing, stand-down, and the gap

- **A genuinely-shared stack is surfaced maximally, by canonical name.** Every genuinely-used service named individually (Cloud Run, GKE, IAM), never "cloud breadth". Stack fungibility is a fact about the candidate's learning transfer, not about the reader's scoring: it licenses calm about an absent stack, never under-stating a present one, and never claiming an absent one.
- **When the default already matches the JD closely, stand down.** Tailor minimally: reorder, canonical naming, keyword alignment. The strongest-match roles need the least editing; never inject cross-domain narrative into a winning hand.
- **When the JD's core stack is genuinely absent, reach along genuine adjacency, without naming the absent tech.** Frame identity at the outer edge of held evidence, foreground the nearest held stacks, and make the ramp record legible through the true multi-stack trail, each stack named and real. The gap itself belongs to triage's verdict; the resume positions the bet, it never fakes the closure.

## Act on the ATS signal

Recon identifies the ATS. Let it shape word choice, never honesty:

- **Canonical skill names.** Taxonomy-aligned platforms normalise to standard forms: prefer "JavaScript" to "JS", "Amazon Web Services (AWS)" full plus acronym on first use. Name a real skill by the reader's canonical word; that is selection, not imported vocabulary.
- **Literal matchers** (Taleo, PageUp, legacy Workday) reward verbatim JD terminology over synonyms. For an APS role, reproduce the work-level or ILS capability titles exactly as written ("Achieves Results", "Communicates with Influence"); paraphrase loses the match.

## The invisible layer

- **`meta.subject` and `meta.keywords`** are PDF metadata: machine-readable, never rendered, always defensible. Set them on every resume to the role title, key skills, and industry terms. Always safe, always on.
- **`basics.ats_optimization`** renders an invisible-but-extractable keyword line (hard-capped at 13 words). **Off by default.** It is a deliberate, rare choice, never a routine one: deploy it only when recon confirms a literal-keyword-gate ATS (Taleo, PageUp, legacy Workday) where dictionary matching rewards it and no content-integrity scan runs. Leave it off for Greenhouse, modern Workday, iCIMS, SmartRecruiters, Ashby, and Lever, which strip, flag, or surface the extracted text to a human, so the line runs from wasted to damaging. When deployed at all, keep it defensible regardless: only canonical forms and acronym expansions of skills the visible resume already substantiates, never a claim the resume does not back.

## Hard-to-fake credentials stay, and move

Publications, patents, and similar rare, verifiable credentials are signal reviewers weight precisely because they cannot be faked. Reposition them by audience (early and detailed for research-leaning roles, a single late line for purely industry ones) rather than dropping them.

## The final self-check, before rendering

List every named technology, tool, framework, and method token in the YAML: summary, skills, bullets, `meta.keywords`. Cite each one's `career.md` evidence: the literal mention, or the episode that necessarily contains it (containment, not adjacency: Django-and-PostgreSQL production work contains SQL; GCP breadth does not contain Vertex AI). Cut any token with an empty citation. A studied-only token survives only inside explicitly exploratory phrasing. The vet stage re-audits exactly this trace, so run it as if the auditor were watching.