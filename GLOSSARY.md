# Content Optimizer

A per-opportunity pipeline for career-marketing artifacts. It selects, arranges, and polishes the candidate's real material for a specific opportunity, rather than generating new claims.

## Language

### People and parties

**Candidate**:
The person whose career the pipeline markets, and who operates it and makes its judgement calls.
_Avoid_: User, applicant, job seeker

**Organisation**:
A company or recruiting agency. The parent of its opportunities, holding context shared across them.
_Avoid_: Company, employer, client

**Research identity**:
The isolated browser persona, with its own profile and signed-in accounts, that recon uses to gather intel. Never the candidate's real accounts or network.
_Avoid_: Claude's account, burner account

### What is pursued

**Lead**:
A posting the candidate has not yet decided to pursue.
_Avoid_: Prospect, listing, opening

**Opportunity**:
A specific demand the candidate has decided to pursue, usually a job opening. The unit of work.
_Avoid_: Pursuit, application, role, job

**Job description (JD)**:
The verbatim, ground-truth text of an opportunity's posting.
_Avoid_: Posting text, ad, listing

### What is learned

**Recon**:
Decision-relevant intel gathered about an opportunity and its organisation to inform its artifacts.
_Avoid_: Research, intel, background

**Signal**:
A recon finding that informs an artifact decision, expressed as a fact, never as an instruction on how to write.
_Avoid_: Insight, tip, hint

**Target**:
An outreach recipient or channel identified by recon: a person, a post, an email address.
_Avoid_: Contact, prospect

**Ruling**:
A decision the candidate has made on a judgement call for an opportunity, recorded so later work inherits it rather than re-litigates it.
_Avoid_: Decision, override, preference

### What is produced

**Artifact**:
Anything the pipeline produces for an opportunity to submit or act on: resume, cover letter, application answers, outreach actions.
_Avoid_: Output, deliverable, document

**Outreach action**:
A drafted, ready-to-send message aimed at a target. The pipeline drafts it; the candidate sends it.
_Avoid_: Message, DM, cold email
