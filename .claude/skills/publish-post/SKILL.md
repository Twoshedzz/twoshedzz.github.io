---
name: publish-post
description: Publish a finished draft to petesmithdesign.com - move it from _drafts to _posts with a date prefix, rename the image folder, update llms.txt, build locally, then commit and push to master. Use when Pete says a post is ready, wants to publish or ship a post, or asks to go live.
---

# Publish a post

Moves a draft from `_drafts/` to `_posts/` and ships it. Pushing to `master` triggers
`.github/workflows/deploy.yml`, which builds and deploys to GitHub Pages. **There is
no staging and no undo short of another commit**, so run the checks before the push,
not after.

## 1. Pre-flight checks

Read the draft and confirm all of these. Report anything that fails and stop — don't
fix his prose on the way past.

- [ ] The **filename slug** is final. Permalinks come from the filename, not the title
      (`_drafts/<slug>.md` publishes at `/posts/<slug>/`), so renaming the file after
      publish breaks the URL and every internal link pointing at it. The title can
      still change later.
- [ ] `description` is one sentence, written for the listing and the feed.
- [ ] `author` matches who actually wrote the prose — `[claude, twoshedzz]` for a
      guest post, with the italic how-it-was-made note at the top. See the
      attribution policy in `CLAUDE.md`.
- [ ] `categories` and `tags` set, reusing existing tags where they fit.
- [ ] `image.path` points at a file that exists, and `image.alt` is filled in.
- [ ] Cover image under ~700KB — `tools/optimise-post-image.sh` if not.
- [ ] Every inline image path resolves.
- [ ] Internal `/posts/<slug>/` links match real published slugs.
- [ ] External links are not obviously dead.
- [ ] `pin: false` unless he's asked otherwise.
- [ ] No `[notes — rewrite]` markers or scaffolding blocks left anywhere in the
      file. A draft Claude scaffolded is not finished until every one is gone.
- [ ] His `;`-for-`'` typos are still intact. Do not tidy them on the way out.

## 2. Move the files

Use today's date unless he gives one. `_config.yml` sets `future: true`, so an
afternoon timestamp today is safe even though the Actions runner builds in UTC.

```bash
mv _drafts/<slug>.md _posts/YYYY-MM-DD-<slug>.md
mv assets/img/posts/<slug> assets/img/posts/YYYY-MM-DD-<slug>
```

Then update the paths inside the post to match the renamed folder — `image.path` in
the front matter **and** every inline image in the body. Missing the inline ones is
the easy mistake here.

Add an explicit `date:` with the London offset (`+0000` in winter, `+0100` in
summer) if he wants a specific time; otherwise Jekyll uses midnight of the filename
date.

## 3. Update `llms.txt`

Add the new post to the top of the `## Posts` list, matching the existing format:

```text
- [Title](https://petesmithdesign.com/posts/<slug>/): The post's description.
```

Note the URLs currently in that file are stale — they all still say
`twoshedzz.github.io` rather than the custom domain. Worth fixing the whole list in
the same commit; ask first, since it's beyond the post itself.

## 4. Build locally before pushing

Start the `jekyll` config from `.claude/launch.json` with `preview_start` — Ruby is
keg-only here, so don't run `bundle` straight from Bash (see `CLAUDE.md`). Check:

- the build completes with no warnings about the new post
- the post appears on the home page with its cover
- the cover and inline images actually load
- the TOC is populated from the `##` headings
- light and dark both look right

## 5. Commit and push

```bash
git add _posts/YYYY-MM-DD-<slug>.md assets/img/posts/YYYY-MM-DD-<slug> llms.txt
git commit -m "Add post: <title>"
git push origin master
```

Keep the commit to the post, its images and `llms.txt`. If a guest post, note the
co-authorship in the commit body.

## 6. Confirm the deploy

`gh` defaults to the wrong repo here — `upstream` is cotes2020's theme repo — so
always pass `-R`:

```bash
gh run watch -R Twoshedzz/twoshedzz.github.io
```

Then check the live URL and tell him the post is up, with the link. If the build
fails, read the run log and report what broke before changing anything.
