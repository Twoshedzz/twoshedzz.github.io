---
name: post-image
description: Find, generate or wire up the images for a blog post on petesmithdesign.com - cover image and inline images. Use when Pete needs an image for a post, asks for a cover, wants an image prompt written, needs alt text, or needs a post image resized or compressed.
---

# Images for a post

Every post needs a cover image (`image.path` in the front matter) and usually one or
two inline images. They live in `assets/img/posts/<post-name>/`, one folder per post,
folder name matching the post filename without `.md`.

## Be straight about what's possible

**Claude cannot generate raster images in this session.** There's no image model
wired in here. So don't offer to "make you a cover" — offer one of the four routes
below, in this order of preference, and say which it is.

## Route 1 — Pete's own photo or screenshot (best fit, try first)

This is a personal journal. The strongest images on the blog are his own: the
Longniddry beach sunset on the January 2026 post, the resin Blood Bowl figure next to
its reference art in August 2026, the painted imps, the app screenshots.

Ask what he already has. A phone photo of the actual thing beats anything generated.
If he has a screenshot, ask for 16:9 or 3:2 — Chirpy renders the cover full width and
crops the post-listing card.

Then: drop it in the post's image folder, run it through `tools/optimise-post-image.sh`,
wire up the front matter, write the alt text.

## Route 2 — a prompt for him to run elsewhere

He already generates images in ChatGPT and has an image-to-3D pipeline. So write him
a tight prompt to paste in, he brings back the file, and you wire it up.

Write the prompt to match the blog's existing covers rather than inventing a new look
each time. The precedents:

- **Stickman on a synthwave perspective grid** (May 2026) — flat vector, few colours,
  high contrast, black background.
- **A 3×3 grid of project screenshots** (Aug 2026) — a contact sheet of real work.
- **Photographic and plain** (Jan 2026) — a real place, no treatment.

A usable prompt names: the subject, the medium (flat vector / photographic / isometric
diagram), the palette, the aspect ratio (16:9), and what must be legible at post-card
size. Keep text out of generated images — models still mangle it and the cover is
rendered small.

Say in the post, or in its alt text, when an image was AI-generated. The blog is
explicit about provenance and that extends to pictures.

## Route 3 — a diagram authored here (free, versioned, on brand)

For a conceptual post where the image is explaining something rather than showing it,
write the picture rather than sourcing it:

- **Mermaid** — set `mermaid: true` in the front matter and put a fenced ` ```mermaid `
  block in the body. Chirpy renders it, and it respects the light/dark toggle.
- **Inline SVG committed as an asset** — hand-authored, flat, 2–4 colours. Works as a
  cover. Define colours so they hold up in both themes, or pick ones that work on
  either.

This costs nothing and never looks like stock. Prefer it over route 4.

## Route 4 — free-licence stock (last resort)

Unsplash or Pexels via the browser. Only when nothing else fits, because it reads as
generic and this blog doesn't.

If used: download into the post's image folder, and write an
`assets/img/posts/<post-name>/CREDITS.md` recording the photographer, the source URL
and the licence. Never hotlink.

## Wiring it up

1. File into `assets/img/posts/<post-name>/`, named for what it is (`cover.jpg`,
   `blitzer-before-after.jpg`), lowercase and hyphenated.
2. Optimise: `tools/optimise-post-image.sh <file>` — target is under ~700KB, per
   `POSTING.md`. `sips` is the only image tool on this Mac; there's no ImageMagick or
   cwebp.
3. Front matter for the cover:

   ```yaml
   image:
     path: /assets/img/posts/<post-name>/cover.jpg
     alt: ...
   ```

4. Inline images in the body use the same absolute path:
   `![Alt text](/assets/img/posts/<post-name>/diagram.png)`, with an italic caption
   line under it if it needs one.
5. If the post is still in `_drafts/`, the folder is named for the undated slug and
   `/publish-post` renames it on publish. Don't pre-date it.

## Alt text

Match the existing style: describe what's in the frame and why it's there, in one
sentence, no "image of" or "photo of". Real examples from the blog:

> A stickman character running across a synthwave-style perspective grid, from the
> Stickman Runner game

> Side by side: AI-generated reference art of an armoured elf blitzer holding a
> football, next to the unpainted resin figure 3D printed from that same concept

Decorative images still get alt text here — the covers all carry it, and some of them
carry a bit of the story too.

## Known tidy-up

Two of the older post folders are far over the size guidance and could be run through
the optimise script: `2025-07-12-first-ramblings` (5.9MB) and
`2025-07-14-the-pile-of-shame` (4.4MB).
