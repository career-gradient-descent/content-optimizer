# Manual

How the whole thing works, why it is shaped this way, and how to connect it. The [README](README.md) has the picture.

## The idea

**An opportunity goes in. One move comes out. You say yes.**

- An **opportunity** is anything that might improve your trajectory if you acted on it. It arrives as loose prose with whatever evidence came along.
- A **move** is the next act worth taking, complete enough to approve as it stands: a comment, an email, an application, an introduction, a thing to learn first. Or "nothing worth doing, because…".
- A **pursuit** is the continuing story of one opportunity: the moves, your decisions, what came of them.
- Your **material** is what is true of you, what you have chosen and how you sound.
- The **method** is how to get from an opportunity to a move.

The method is this public repo. Your material and pursuits are a private repo of yours. A session opens your repo, with the method installed.

Finding and delivering are outside on purpose. Anything can hand over an opportunity, and delivery can get easier as platforms do, without changing what is in the middle.

Two more skills keep it current. `tend` looks after your repo: alone it works only in `pursuits/`, and your own words change only when you are in the conversation. `refresh`, for whoever maintains this repo, uses each better model to make the method smaller.

## Your repo

| File | Holds | Without it |
|---|---|---|
| `career.md` | what is **true**; the only source of facts | `setup` runs |
| `preferences.md` | what you have **chosen** | you get asked |
| `voice.md` | how you **sound** | it writes plainly |
| `resume.yaml` | your base resume | one is chosen from `career.md` |
| `pursuits/` | one folder per opportunity | created when needed |
| `CLAUDE.md` | the map, and the rules that keep it true | |
| `.claude/settings.json` | switches the plugin on here | |

There is no tracker. Ask "where does everything stand?" and Claude reads the headers in `pursuits/`.

## What is fixed and what is judged

Judgement belongs to Claude: whether something is worth doing, what to do about it, which facts carry it, how to say it. Exactness belongs to code.

| Must be exact | What does it |
|---|---|
| How a document looks | `page.typ`, one fixed template. Claude supplies content in YAML and cannot touch layout. The same file always gives the same PDF. |
| Whether a document is complete | `render.py` reports length and any entry lacking what its neighbours have, and refuses fields the template does not know. |
| Whether a connected account may act | A hook. Reading and saving drafts pass; anything else stops and shows you what it would do. |

One thing sits between: whether every claim is true. Code can match words, but not tell "helped" from "led". So an agent that did not write the draft checks each claim against `career.md`, and then you read it.

## Why it works in this order

`pursue` has the steps. These are the reasons, so that you can argue with them.

1. **Your past pursuits before the opportunity itself,** because the same people come back.
2. **Judging before doing,** because the best outcome is often "no", and it should cost a line.
3. **The move is chosen, not assumed.** Most opportunities are not applications. Someone who knows you beats a message, and a message beats the front door.
4. **Facts before prose,** because fluent writing hides a thin claim. It is also what lets a different model do the writing: Gemini gets the settled facts, your voice and the reader, and decides nothing.
5. **A fresh reader,** because an author sees what they meant. It asks four things: is it true, does it land, is it the best hand, would you be glad to have sent it.
6. **Saved before shown,** so that you can answer in an hour or a week, from any session.
7. **Checked again after your edits,** because the version that goes out is the one that has to be true.

## Connecting it

Do the first part, and the rest when you want it.

**1. Your computer.** Needs [Claude Code](https://code.claude.com) 2.1.295 or later and [uv](https://docs.astral.sh/uv/). From your private repo:

```bash
claude plugin marketplace add career-gradient-descent/content-optimizer
claude plugin install content-optimizer@career-gradient-descent --scope project
claude plugin enable content-optimizer@career-gradient-descent --scope project
```

If your repo already switches it on, the last line only says so. Start `claude` there. New here: say "set me up". Otherwise hand it something.

**2. Your Claude account,** so that it works from your phone. At [claude.ai/customize/plugins](https://claude.ai/customize/plugins) choose **Add → Add marketplace**, enter `career-gradient-descent/content-optimizer`, and add the plugin. It stays off in Claude Code except where a repo switches it on. Outside Claude Code that is not promised: chat may not run the hook, and Cowork in the cloud can load the plugin whatever the setting says.

**3. A cloud environment.** At [claude.ai/code](https://claude.ai/code), create one named `career`:

- **Network access:** Limited, with **Allow package managers unticked**. That box also opens storage hosts that anyone can rent. List `pypi.org` and `files.pythonhosted.org`, which printing needs, and the hosts you want read. For job postings: `boards-api.greenhouse.io`, `api.lever.co`, `api.ashbyhq.com`, `api.smartrecruiters.com`. Web search works regardless.
- **Network secret,** only if you want Gemini to write: host `generativelanguage.googleapis.com`, header `x-goog-api-key`, prefix empty. Use a key from a billed Google AI Studio project; on the free tier Google may read what you send.
- **Setup script:** none.

Install the [Claude GitHub App](https://github.com/apps/claude) on your private repo, and only there.

**4. A way in.** Start a session on your private repo alone, in that environment. This link does it, and any finder can end its report with one, adding `&prompt=` and the opportunity's own link:

```
https://claude.ai/code?repositories=OWNER/REPO&environment=career
```

**5. A schedule for `tend`.** At [claude.ai/code/routines](https://claude.ai/code/routines), create a weekly task on the same repo and environment with the prompt `Tend my career material with the content-optimizer:tend skill. Nobody is here to approve anything. Push to main.` Under **Connectors**, remove everything it does not need: all of them are included by default.

**6. Check it.** In a cloud session, ask: "Which content-optimizer skills do you have, and can you print `resume.yaml`?" If there are no skills there is no hook either, so stop and fix the plugin first. Then hand it one real opportunity.

## Limits

- **The hook covers connected accounts,** and will sometimes ask about something harmless, because it asks about whatever it does not recognise. An agent driving a browser is outside it, and so is a script. There the rule is an instruction, not a lock.
- **Hostile text can still bend a draft.** What it cannot easily do is get anything out: accounts wait for you, and in the cloud the network list is short. A laptop has no such list, and a web search can carry words out anywhere.
- **What is saved is believed later.** A bent note in `pursuits/` could mislead another session. Nothing but the instructions protects `career.md`, so look at its history now and then.
- **You run what this repo publishes.** The copy on your Claude account updates itself; a local one updates when you run `claude plugin update content-optimizer@career-gradient-descent --scope project`. Fork it if you would rather decide.
- **One repo per session.** Attaching this one beside yours puts a public place to push next to private files.
- **A scheduled run marked "Succeeded" only means it ended.** Open it to see what it did. Silence from `tend` should mean nothing needs you; if it lasts, ask.
- **Nothing persists in a cloud session** except what was pushed.
- **Cloud scheduled tasks are a research preview,** and may change.

## Changing it

To change what is true, chosen or how you sound, say so in any session, or edit the file. To change how documents look, edit `page.typ`. To change how it thinks, edit the skills: `pursue` with its three references (`writing.md`, `postings.md`, `review.md`), `tend`, `setup`. Fork this repo if the change is only yours.
