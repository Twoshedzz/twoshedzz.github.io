---
name: write-post
description: Draft a blog post for petesmithdesign.com around a theme and subject Pete defines. Use when Pete wants to write, draft, or start a new post for this blog, or asks to be interviewed for one. Handles the three writing modes (interview, edit, outline), voice, attribution and the draft scaffolding.
---

# Write a post

Drafts a post into `_drafts/` in Pete's voice, with honest attribution.

Read `CLAUDE.md` at the repo root first — the voice rules and attribution policy
there govern this skill. `references/voice.md` has the detail and worked examples.

## 1. Get the brief

Pete supplies the theme and the subject. Ask for whatever is missing, but ask
briefly — one short round of questions, not an interrogation:

- **Theme** — the thread it hangs on (what he's learned, what changed, what broke).
- **Subject** — the concrete thing it's about (a project, a tool, a weekend, a model).
- **Anything he's read or watched** that should be linked.
- **What he wants to still be true in a year** — this is a journal for his future
  self, so that's the real test of a draft.

## 2. Agree the mode — always ask, never assume

This decides the byline, so it is not a detail.

**Interview** (`author: [claude, twoshedzz]`)
: You ask questions, he answers — often out loud via a transcribing mic, so expect
spoken-register answers with false starts. You write it up as a credited guest post.
This produced the strongest post on the blog so far
(`_posts/2026-08-06-i-dont-know-who-im-talking-to.md`) — offer it first when he has a
lot to say and little time to type. Quote him directly and in italics where the exact
words matter; keep the bits where he contradicts or doubts himself; let a trailing-off
answer trail off. Open with a short italic note saying how the post was made.

**Edit** (`author: twoshedzz`)
: He writes the prose. You cut, query and suggest — and you do not rewrite. Leave
every `;`-for-`'` typo. Flag anything unclear as a question for him rather than
smoothing it yourself. If you find yourself producing replacement sentences, stop and
hand it back.

**Outline** (`author: twoshedzz`)
: You research, structure and supply headings, notes and links. He writes the prose
into it. Say plainly in the handover which parts are your notes so none of it leaks
into the published text as if it were his.

If prose that you wrote would end up under his name alone, that's the one outcome the
blog has disowned. Change the mode or change the byline.

## 3. Read the back catalogue before drafting

List `_posts/` and read at least the two most recent posts, plus any earlier one the
subject touches. Posts on this blog argue with each other: the new one should say
whether the last one's claim held up. Specific threads worth checking for a callback:

- the "ceiling of understanding" — publishing code he doesn't understand (Jan 2026)
- the shift from coding to directing (May 2026)
- "This feels powerful. It also feels lonely." (Dec 2025)
- pace, and excitement tipping into anxiety (Aug 2026)

Link internally as `/posts/<slug>/`.

## 4. Draft

Write to `_drafts/<slug>.md` — no date prefix. Front matter per `CLAUDE.md`, with
`image.path` pointing at `/assets/img/posts/<slug>/cover.jpg` even before the image
exists, and `mkdir` that folder so it's ready.

Then target 800–1,700 words, `##` headings, and the voice rules. Before you show it
to him, run the checks in `references/voice.md`.

## 5. Hand it over

- Preview with the `jekyll` launch config and `--drafts` (see `CLAUDE.md`), then give
  him the local URL.
- Say which lines you are least sure sound like him.
- Offer `/post-image` for the cover, and `/publish-post` when he's happy.

Leave it in `_drafts/`. Publishing is a separate, deliberate step.
