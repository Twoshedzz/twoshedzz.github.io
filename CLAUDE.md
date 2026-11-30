# CLAUDE.md

Project notes for Claude working in this repo. Read this before writing, editing or
publishing anything.

## What this is

Pete Smith's personal blog — [petesmithdesign.com](https://petesmithdesign.com).
Jekyll + the [Chirpy](https://github.com/cotes2020/jekyll-theme-chirpy) theme.

It started as a place to track hobbies (Blood Bowl, painting, D&D) and has become
mostly a running account of Pete's learning curve with AI tools. It is a journal
written for his future self, not an audience. From the January 2026 post:

> I'm not writing for you though, I'm writing for me. [...] I don't care really
> about this being a snappy post to get lots of readers and follows. I'm no 'guru'
> or 'thought leader'.

Treat that as the brief for everything here.

## Voice rules — read these twice

These are not style preferences. Getting them wrong produces the exact failure the
blog has already written about.

1. **Never "fix" the `;` typos.** Pete hits `;` instead of `'` when typing in flow:
   `it;s`, `didn;t`, `can;t`, `isn;t`, `wouldn;t`. He has written that their absence
   is what gave away the AI-written post. They are a signature. Leave every one of
   them. Do not add them to text he didn't type either — never fake the tell.
2. **Meandering is the target.** "I think I'm quite verbose when writing. Meandering
   and more self indulgent." Long sentences, tangents, sidebars, parenthetical
   asides, the occasional fragment for emphasis. Do not streamline into a snappy
   blog post. The January 2026 post is specifically a complaint about being
   streamlined.
3. **British English**, informal. Mild swearing appears asterisked (`F*** that`).
4. **Self-deprecating, not falsely modest.** He is genuinely unsure how much he
   understands, and says so. Never write him as an expert or a guide.
5. **Endings trail off.** Posts stop rather than conclude. No "in conclusion", no
   call to action, no summary of three key takeaways.
6. **Posts talk to each other.** Each one references what an earlier one claimed and
   whether it held up. Internal links use the permalink form `/posts/<slug>/`.
7. **Link out to sources** by name when he's read something — Simon Willison, Lada
   Kesseler, ai-2027.com are all precedents.
8. Section headings are plain and sometimes deliberately flat (`## Why?`, `## How?`,
   `## Reflection one`, `## Reflection two`). Chirpy builds the TOC from `##`.

Typical length: 800–1,700 words.

## Attribution policy — non-negotiable

In January 2026 Pete confessed that a post had been ghostwritten by ChatGPT and that
it bothered him. In August 2026 he answered that by making the AI a credited
co-author, with an opening note explaining exactly how the post was made. This is a
running subject of the blog, so:

- **Never write a post that goes out under `author: twoshedzz` alone if Claude wrote
  the prose.** That is the one thing the blog has explicitly disowned.
- A post Claude writes up from Pete's words is a guest post:
  `author: [claude, twoshedzz]`, plus a short italic note at the top saying how it
  was made. `_data/authors.yml` already defines the `claude` author id.
- A post Pete writes and Claude only edits stays `author: twoshedzz`.
- When in doubt, ask which it is. Don't assume.

## Conventions

```
_drafts/<slug>.md                        # work in progress, no date prefix
_posts/YYYY-MM-DD-<slug>.md              # published
assets/img/posts/<same-name-as-post>/    # one folder per post, name matches the .md
```

Front matter, and the current defaults:

```yaml
---
title: A short, punchy title
description: One sentence, used for SEO and the post listing
author: twoshedzz              # or [claude, twoshedzz] for a guest post
date: 2026-11-02 12:00:00 +0000
categories: [Blogging]         # every post so far uses this
tags: [AI, Reflection, Coding] # Title-Case, reuse existing tags where they fit
pin: false
math: false
mermaid: false                 # set true to use Mermaid diagrams in the body
image:
  path: /assets/img/posts/<post-name>/cover.jpg
  alt: Descriptive alt text, no "image of"
---
```

Permalinks come from the **filename**, not the title: `_config.yml` sets
`permalink: /posts/:title/`, and Jekyll fills `:title` from the filename with the date
prefix removed (`_posts/2025-12-19-back-on-the-ai-wagon.md` →
`/posts/back-on-the-ai-wagon/`, even though its title says "(again)"). A `slug:` in the
front matter would override that. So the title can change freely; **renaming a published
post's file** is what breaks its URL and any internal links to it.

`POSTING.md` is the human-facing version of all this. Keep the two in step.

## Private notes — this repo is public

Everything committed here is public on GitHub, including `.claude/` and `_drafts/`.
Handovers, decisions about what to leave out of a post, and anything about family go in
`.notes/` instead. That folder is a clone of the **private** repo
`Twoshedzz/petesmithdesign-notes`, and this repo's `.gitignore` excludes it. If it's
missing on a machine, set it up with:

```bash
gh repo clone Twoshedzz/petesmithdesign-notes .notes
```

Read `.notes/handovers/<slug>.md` before picking up a draft. Commit and push note changes
inside `.notes/`; they go to the private repo, not this one. Drafts stay in `_drafts/`, so
keep their scaffolding free of private detail: point at the notes instead.

## Skills

- `/write-post` — draft a post in one of three modes (interview, edit, outline).
- `/post-image` — find, make or wire up the images for a post.
- `/publish-post` — move a draft to `_posts/`, check it, commit and push.

## Toolchain gotchas

- **Ruby is keg-only.** Use `/opt/homebrew/opt/ruby@3.3/bin/bundle`, not the system
  `bundle`. Easiest is the `jekyll` config in `.claude/launch.json`, which serves on
  <http://127.0.0.1:4000> — use `preview_start`, never a background `bundle exec` in
  Bash. Add `--drafts` when previewing something still in `_drafts/`.
- **Chirpy gem is pinned** to `~> 7.3.0` in the Gemfile because the layouts in this
  repo are forked from 7.3.0 and 7.6.0's JS broke the light/dark toggle. Keep the pin
  until the layouts are upgraded.
- **`gh` defaults to the wrong repo.** `upstream` is cotes2020's theme repo, so pass
  `-R Twoshedzz/twoshedzz.github.io` to every `gh` command.
- **No ImageMagick, no cwebp** on this machine. `sips` is it — see
  `tools/optimise-post-image.sh`.
- Zscaler on this Mac blocks `raw.githubusercontent.com`.

## Publishing

Pushing to `master` triggers `.github/workflows/deploy.yml`, which builds and deploys
to GitHub Pages. There is no staging. `future: true` is set in `_config.yml` so a
post dated later today still builds.

`llms.txt` lists every post and needs a new entry on each publish. Note its URLs are
currently stale — they point at `twoshedzz.github.io` rather than the custom domain.
