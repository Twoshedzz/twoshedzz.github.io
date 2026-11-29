# Handover: "A List of Things I Made" (draft post)

Written on the Zscaler-managed Mac on 29 Nov 2026, for whichever session picks this up on a
machine **without** Zscaler. Read `CLAUDE.md` first. The voice and attribution rules there
apply to everything below.

## What the post is

`_drafts/a-list-of-things-i-made.md` — an inventory of everything Pete has built with AI
since July 2025. Same brief as every post: a note to his future self, not a portfolio. The
interesting entries are the abandoned ones.

**The draft is not in git.** It is untracked on the managed Mac, along with its image folder
`assets/img/posts/a-list-of-things-i-made/`. Pete will need to copy both across himself
(Dropbox worked for the last transfer). If you can't see the draft, that's why.

## The structure Pete wants

1. **Hero items** — a thumbnail, a title, and a paragraph of description *and context*.
2. **Quick things** — a plain list of the throwaway ones.

The draft already has two sections, "The main ones" and "Quick things", but "The main ones"
has about 14 entries and is uneven: only some have images. It needs cutting down to real
heroes and laying out as thumbnail + title + paragraph.

Pete has **not yet said which entries are heroes.** My suggestion, which he hasn't agreed:
Roster Builder, Stickman Runner, Family Command Centre, Ruins of Ethium, Tuesday Night
Arguing, Timegate, Time x Slash. Design Help, Who Am I, Hound Bound and the Stones of
Creation could go either way. Ask him.

Pete decided: **Time x Slash is a hero** ("it means a lot to me and my daughter").
Pete decided: **the blog itself is not on the list** (already removed).

For thumbnails, Chirpy supports `![alt](url){: .left w="200" }` style classes. I have not
tested a float-left thumbnail beside a paragraph in this theme. Preview it before trusting it,
and check the text wraps sensibly on a phone.

## Who writes the prose — do not skip this

Every blurb in the draft is a `[notes — rewrite]` block: Claude's scaffolding, not Pete's
writing. Under the attribution policy in `CLAUDE.md`, prose Claude writes cannot go out under
`author: twoshedzz` alone. Pete has **not** said which he wants:

- he writes the paragraphs himself over the scaffolding (stays `author: twoshedzz`), or
- Claude interviews him and writes it up (becomes a guest post, `author: [claude, twoshedzz]`,
  with the italic note at the top).

Ask which. Until he answers, lay out the structure and leave the paragraphs as notes.

## Entries added or changed this session

- **Timegate** (Nov 2026, hero). Browser remaster of Time-Gate (John Hollis, Quicksilva, 1982,
  ZX Spectrum). TypeScript. Created 10 Nov, 119 commits by 24 Nov. Private repo, no live URL.
  Elite is the benchmark for the combat feel. About ten `timegate-*.html` look experiments sit
  on Pete's Desktop and might make screenshots.
- **The Stones of Creation** (Nov 2026). The son's own D&D world, which *he* runs; Ruins of
  Ethium is the campaign Pete runs for *him*. Public player site plus a password-protected DM
  area, on Netlify. Created 20 Nov, 44 commits. Private repo. **Public URL not yet known.**
- **Time x Slash** (Nov 2026, hero). Times-tables game for his daughter, who is credited with
  the idea and design in the README; her original design page is `docs/design-by-her.jpeg` in
  the repo. Four modes: Dream, Sunset, Believe, Moonlight. Created 11 Nov, 14 commits. Private.
  Possible image: her design page beside a game screenshot, but it's a child's artwork, so Pete
  should ask her first.
- **Secret Santa** (Nov 2026, quick). Live at https://santa.petesmithdesign.com. The comedy
  line is Pete's own: the first AI thing he built that put someone out of a job, his mam's
  friend who ran the family's Secret Santa by email every year. Suggest checking she's happy to
  be in it.
- **Hound Bound** (Oct 2026). Was already in the draft. Godot 4, repo at
  `~/Documents/GitHub/hound-bound` on the managed Mac.

## Things to fix when you get to the closing section

The "And?" section says "twenty-odd projects in sixteen months". It's now about **28 entries
over about 17 months**. Update the number, and note that four of them (Timegate, Time x Slash,
Secret Santa, Stones of Creation) all started within a fortnight in November.

## Screenshots

Still needed, with what I found:

| Entry | Status |
|---|---|
| Pile of Shame, Roster Builder, Design Team Timeline, Secret Santa | All on petesmithdesign.com. From the managed Mac these come back as a **blank white page** (Zscaler browser isolation). They should capture fine from a machine without Zscaler. |
| Timegate, Time x Slash | Private repos, no live URL. Need running locally. |
| Stones of Creation | Needs the player-site URL, then should capture (Netlify). |
| Design Help | Internal Defra service. Pete must capture it himself, and **blur the names**. |
| Stickman Runner | Check the web build actually runs. It failed on the managed Mac with "Skia failed to load (CanvasKit WASM)", possibly Zscaler blocking the WASM fetch. Try it on a phone or this machine. |

Already captured and in the image folder: Stickman Runner, Family Command Centre, Ruins of
Ethium, Tuesday Night Arguing. The Netlify-hosted ones work fine from the managed Mac too.

Headless capture that worked for Netlify sites:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu \
  --hide-scrollbars --window-size=1400,900 --virtual-time-budget=8000 \
  --screenshot=out.png "https://example.com"
```

Check every result by opening it: a blank white PNG of about 5.7 KB means the page didn't
render. Then shrink with `tools/optimise-post-image.sh` (there is no ImageMagick or cwebp,
only `sips`).

## Cover image

The front matter points at the Ruins of Ethium screenshot as a **placeholder**. Pete's
August post used a 3x3 contact sheet of screenshots, and that suits this post. The theme crops
the hero to **40:21**, so build the sheet at roughly 1530x804 or the bottom row gets clipped.

## Privacy rules for the post

- "My son" and "my daughter" only. The repos name the children; the blog never does.
- No addresses, no financial detail. "Household admin" should be one vague line or dropped.
- Don't open the contents of the Who Am I memories. The post can describe the machinery only.
- The five Defra prototypes (River Status, Content Finder, Outcomes Framework, RPA guidance hub,
  Flood Risk) are still an open question for Pete: do work prototypes belong in a personal list?

## Other notes

- Pass `-R Twoshedzz/twoshedzz.github.io` to every `gh` command; the default remote is the
  theme repo.
- Publish with `/publish-post`, which also needs a new `llms.txt` entry.
- Nothing about this post has been pushed. Pushing to `master` deploys straight to the live
  site, so ask Pete before every push.
