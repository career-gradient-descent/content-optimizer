# Job postings

A listing is a pointer. The first-party source has the full text, the real application questions, and whether the job still exists.

**Finding the source.** Follow the apply link to the applicant system. For an anonymous agency ad, search an unusual sentence from it in quotes: agencies paste the client's own text. Most systems answer without a login once you have the company's slug, which is often not its name:

| System | Listings |
|---|---|
| Greenhouse | `boards-api.greenhouse.io/v1/boards/{slug}/jobs?content=true`, questions at `…/jobs/{id}?questions=true` |
| Lever | `api.lever.co/v0/postings/{slug}?mode=json` |
| Ashby | `api.ashbyhq.com/posting-api/job-board/{slug}` |
| SmartRecruiters | `api.smartrecruiters.com/v1/companies/{slug}/postings` |

The same call lists the company's other openings. If one fits better, pursue that one alone; several applications to one company weaken all of them.

**When to stop.** On job boards but missing from the employer's own site, wholly generic text, "talent pool" wording, several agencies with near-identical ads: it is probably not a real opening. Say so.

**Who to reach.** The best find is a person who posted about this opening recently. For an agency listing that is the recruiter, and going around them to a guessed employer backfires. Otherwise it is whoever leads the team. A name without a true, specific reason to write is not worth bringing.

**What to learn about the company.** Only what changes a line: a launch that explains the hiring, what new funding is for, a named priority, how they hire, what they pay.

**Machines read it first.** Use canonical names ("Amazon Web Services (AWS)"). Older systems (Taleo, older Workday) match words literally, so repeat the posting's own term for anything the owner truly has. Work-rights and location questions reject automatically, so settle those before any drafting.
