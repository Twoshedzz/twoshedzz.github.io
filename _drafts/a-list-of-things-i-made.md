---
title: A List of Things I Made
description: An inventory of everything I've built with AI since July 2025 — what it was, where it is, and which bits are quietly broken.
author: twoshedzz
categories: [Blogging]
tags: [AI, Coding, Reflection]
pin: false
math: false
mermaid: false
image:
  path: /assets/img/posts/a-list-of-things-i-made/ruins-of-ethium.jpg
  alt: PLACEHOLDER COVER — see the notes at the bottom of this draft
---

> **[notes — rewrite]** Everything in this draft marked like this is Claude's
> scaffolding, not your writing. Facts, dates, links and screenshots are checked and
> correct. The prose is not yours yet. Rewrite over the top of each one and delete
> the markers. There is a checklist at the bottom of the file.
{: .prompt-warning }

> **[notes — rewrite]** Opening. The thing worth saying up front is why this is a
> list and not a portfolio: it's a note to your future self, same as every other post
> here, and the interesting entries are the abandoned ones, not the finished ones.
> Worth landing early that you did not set out to build twenty things — you looked up
> one day and there were twenty.

## The main ones

### The Pile of Shame — July 2025

[petesmithdesign.com/teams](https://petesmithdesign.com/teams/)

![The Pile of Shame home page: a dark photo of shelves stacked with boxed Blood Bowl teams and storage tubs, under the headline "The Blood Bowl pile of shame"](/assets/img/posts/a-list-of-things-i-made/pile-of-shame.jpg)

> **[notes — rewrite]** A Jekyll site on the Jekflix theme cataloguing the Blood Bowl
> collection — twelve-plus teams, each with photos and a note on whether they've been
> played. The Jugganaut Crag Boys, the Badlands Debating Society with the philosopher
> puns, the Skaven PiRats. Built the same month as the blog, same learning curve.
> Covered in [The Pile of Shame](/posts/the-pile-of-shame/).

### Blood Bowl Roster Builder — December 2025

[petesmithdesign.com/blood-bowl-roster](https://petesmithdesign.com/blood-bowl-roster/)

![The Blood Bowl Roster Builder welcome screen, with a team picker and a note about the rulesets it supports, from the NAF World Cup to Blood Bowl Sevens](/assets/img/posts/a-list-of-things-i-made/roster-builder.jpg)

> **[notes — rewrite]** React 19. Accurate team data, ruleset-aware budgets, skills,
> star players, cloud saves, short share links, print-ready sheets. The big one, and
> the one that taught you the hard lesson — people were complimenting it while the
> bugs piled up and you couldn't tell whether the tests it had written for you were
> any good. This is the "ceiling of understanding" project from
> [Reflecting on progress so far](/posts/reflecting-on-progress-so-far/).
>
> Worth saying what state it's in now, honestly. Last pushed 31 October 2026.

### Stickman Runner — February 2026

[stickman-runner-two.vercel.app](https://stickman-runner-two.vercel.app)

![A stickman character running across a synthwave-style perspective grid](/assets/img/posts/a-list-of-things-i-made/stickman-runner.jpg)

> **[notes — rewrite]** Expo, React Native and Shopify Skia, with a small custom game
> loop rather than an engine. Built with your eleven-year-old; the README still says
> "readable code, playable milestones, phone-first". The post is
> [Keeping on Running](/posts/keeping-on-running/).
>
> The web build does run: it failed on the work Mac (Zscaler, it turns out), but on
> 29 November it loaded fine to the "Get ready…" screen off the corporate network.
>
> The image above is the one already in the May post, reused.

### Family Command Centre — June 2026

[familycommandcentre.netlify.app](https://familycommandcentre.netlify.app/)

![The Family Command Centre home screen, showing a care timeline, visits rota, medication checklist and shopping list for a fictional person called Jean](/assets/img/posts/a-list-of-things-i-made/family-command-centre.png)

> **[notes — rewrite]** The neighbour one. Care timeline, log an interaction, what
> matters to Jean, visits rota, medication checklist, shopping list. Built in about
> two hours, seeded with mock data, no backend — identity is just a dropdown saying
> who you are. Still the best idea, and the one with the real reason behind it.

### The Ruins of Ethium — July 2026

[ruinsofethium.netlify.app](https://ruinsofethium.netlify.app/)

![The Ruins of Ethium site, a static novel styled like a Fighting Fantasy book with parchment pages and serif type](/assets/img/posts/a-list-of-things-i-made/ruins-of-ethium.jpg)

> **[notes — rewrite]** Astro, styled after classic Fighting Fantasy books —
> parchment, serif type, black-and-white plates. The published story of the family
> campaign, written up after each session for the boys, parents and friends.

### Design Help — September 2026

[design-help](https://github.com/DEFRA/design-help) ·
[design-help-backend](https://github.com/DEFRA/design-help-backend)

> **[notes — rewrite]** An internal directory where the Defra design community finds
> and offers support — profiles, availability, offers and requests, long-term helping,
> line-manager and admin flags. Two services: a Hapi and Nunjucks frontend on GOV.UK
> Frontend with sessions in Redis, and a Hapi and MongoDB API behind it on the Core
> Delivery Platform. Built over three days, 22nd to 24th September. Both repos are
> public on Defra's GitHub, though the service itself is internal-only.
>
> This is the one on the list that is actually a product rather than a prototype —
> SonarCloud badges, a real API surface, someone else's data in it. Worth saying what
> that felt like after a year of building things only you would ever use.
>
> **Screenshot needed** — it's internal, so this one has to come from you, and you may
> want to blur the names.

### Tuesday Night Arguing — October 2026

[tuesday-night-arguing.netlify.app](https://tuesday-night-arguing.netlify.app)

![Tuesday Night Arguing, a site telling one D&D campaign twice — once as Noct the dwarf bard and once as the man playing him](/assets/img/posts/a-list-of-things-i-made/tuesday-night-arguing.jpg)

> **[notes — rewrite]** One campaign told twice by the same person: Noct, a dwarf
> bard with a generous memory, and the man playing him on a Tuesday night over
> Discord. The first person flips between them and so does the design. This is the
> most *designed* thing on the list and probably deserves more than a line.

### Pokémon board game — July 2026

> **[notes — rewrite]** A physical board game plus a private digital playtest build —
> rules documents, a rulebook build script, board, card and token artwork. The
> hex-map Kanto adventure with gym badges. Fan project, not for sale, repo is private
> so no link.

### Hound Bound — October 2026

> **[notes — rewrite]** A top-down JRPG about a dog looking for the stick its owner
> threw, built in Godot 4 with GDScript. Newest thing on the list and the first one
> that isn't a web app — worth a sentence on why you jumped engines.

### Timegate — November 2026

![Timegate in flight: a starfield with a pale planet rising below the crosshair, over a green-and-cyan cockpit display reading "Warp 2, 4th Millennium" and "Contact, out of range"](/assets/img/posts/a-list-of-things-i-made/timegate.jpg)

> **[notes — rewrite]** A browser remaster-and-expansion of *Time-Gate* (John Hollis,
> Quicksilva, 1982, ZX Spectrum 48K), TypeScript, sixty frames a second, with a
> time-travel campaign built on the original's best and cruellest idea: your ship is
> repaired by draining a planet's core, which destroys it. Elite is the benchmark for
> how the combat should feel.
>
> The numbers are the story: created 10 November, **119 commits by 24 November**.
> That's the most intense two weeks on the whole list, and it's the newest. The README
> has your own target for the look — a screenshot should sit beside an Elite Dangerous
> reference without looking like a retro throwback — and says the Spectrum palette went
> on 20 November. Worth saying why a game from 1982.
>
> Private repo, no live URL. The screenshot is the game itself, run locally on
> 29 November — the first sector, a few seconds in.

### The Stones of Creation — November 2026

[stones-of-creation.netlify.app](https://stones-of-creation.netlify.app/)

![The Stones of Creation home page: five fantasy adventurers walking through a sunlit forest, under the line "Five heroes. Four lost Rocks. One mysterious old man."](/assets/img/posts/a-list-of-things-i-made/stones-of-creation.jpg)

> **[notes — rewrite]** Your son's own D&D world and the material he runs it from, for
> games with his friends, on the 2014 rules. There's a public player site and a
> password-protected DM area, deployed on Netlify from GitHub. Created 20 November,
> 44 commits by 23 November. Private repo, so no repo link.
>
> The thing worth saying: [The Ruins of Ethium](#the-ruins-of-ethium--july-2026) is the
> campaign *you* run for him. This is the one he runs. **Check the link above is the
> right one** — I found it by matching the live page to the repo, not from you.
>
> Use "my son" in the post, not his name.

### Time x Slash — November 2026

![The Time x Slash start screen: the game's title in big white letters, a cartoon girl holding a sword, and buttons for Slash, Dennis, Peanut & Willow and Teddy Barbe](/assets/img/posts/a-list-of-things-i-made/time-x-slash.jpg)

> **[notes — rewrite]** A maths game for my daughter, and you said it means a lot to
> you both — that's the line to build the entry around, in your words. A times-tables
> game where answer bubbles fly across the screen and you swipe or tap the right one
> to slash it, with four modes — Dream, Sunset, Believe and Moonlight — from the easy
> tables up to all twelve. Created 11 November, 14 commits by 17 November. Private
> repo, no live URL.
>
> The README credits the game idea and design to her, and her original design page is
> kept in the repo as a JPEG. So it isn't a game you made *for* her so much as one she
> designed and you built. Use "my daughter" in the post, not her name.
>
> Image questions for this entry are in the private notes.

### The Blood Bowl figure — August 2026

![Side by side: AI-generated reference art of an armoured elf blitzer holding a football, next to the unpainted resin figure 3D printed from that same concept](/assets/img/posts/2026-08-06-i-dont-know-who-im-talking-to/blitzer-before-after.jpg)

> **[notes — rewrite]** Not a repo and not software, but it belongs on the list: a
> generated reference image, through an image-to-3D pipeline, onto the resin printer
> and into your hand. Already told in
> [I Don't Know Who I'm Talking To](/posts/i-dont-know-who-im-talking-to/) — here it
> just needs a line and the picture.

## Quick things

> **[notes — rewrite]** Intro line for this section: these are the afternoon ones.
> Some were experiments, some were scratching an itch, most stopped the moment the
> question was answered. That's the pattern worth naming.
>
> **Your call:** five of these are Defra work rather than hobby — River Status,
> Content Finder, the Outcomes Framework, the RPA guidance hub and Flood Risk.
> Decide whether work prototypes belong in a personal inventory at all, and whether
> to link the repos.

- **Brownie Points** *(January 2026)* — a shared ledger for couples trading tasks and
  favours for points, "to re-establish equality" per the README.
  [Repo](https://github.com/Twoshedzz/BrowniePoints)
- **Flood Risk Profile** *(February 2026)* — a spec rather than an app: helping
  homeowners understand flood risk today and in 10, 20 and 50 years, built around
  clarity, trust and explainability. Docs only, no code. Private repo.
- **River Status Dashboard** *(February 2026)* — Environment Agency level and flow
  readings turned into a green/amber/red status for boaters and paddleboarders, with
  trend arrows and a Leaflet map of colour-coded river geometry. Looks like the
  hackathon one — "a government-like service" in about three hours — from
  [I Don't Know Who I'm Talking To](/posts/i-dont-know-who-im-talking-to/).
  [Repo](https://github.com/Twoshedzz/waterways)
- **Ruins of Ethium adventure runner** *(March 2026)* — the app where everyone gets to
  play because the engine owns encounters, combat state and DM narration. "AI
  suggests, engine decides, state persists."
  [Repo](https://github.com/Twoshedzz/DnDgame)
- **GOV.UK Content Finder** *(March 2026)* — Next.js app turning a plain-English
  research prompt into GOV.UK Search API queries, merged and deduplicated.
  [Repo](https://github.com/Twoshedzz/Content-Finder)
- **Defra Outcomes Framework** *(April 2026)* — an accessible version of a policy
  document, explicitly an experiment in how fast Cursor could do it from minimal
  prompts. [Repo](https://github.com/Twoshedzz/Defra-outcomes)
- **Board game recommender** *(June 2026)* — GOV.UK Prototype Kit, asks a few
  questions, recommends board games.
  [Repo](https://github.com/Twoshedzz/board-game-recommender-prototype)
- **Orkshire** *(June 2026)* — a redesign prototype for yorkbloodbowl.com, with a
  scraper mirroring the old site for reference.
  [Repo](https://github.com/Twoshedzz/Orkshire)
- **Train Platform Finder** *(July 2026)* — mobile-first, accessible, works out your
  likely platform before the departure board commits to one.
  [Repo](https://github.com/Twoshedzz/Train-Preditor)
- **RPA AI guidance hub** *(September 2026)* — GOV.UK Prototype Kit on the Core
  Delivery Platform. [Repo](https://github.com/Twoshedzz/rpa-ai-guidance-hub-prototype)
- **Design assessment odds and ends** *(September 2026)* — the `assistant` folder: a design
  assessor checklist as HTML and PDF, a discovery workshop pack, a post-it wall
  spreadsheet, notes on a future DDTS structure.
  > **[notes — rewrite]** This is a working folder rather than a built thing, so it
  > may not belong on the list at all. Your call — I've put it here because you said
  > to, but cut it if it's just where you keep documents.
- **Household admin** *(September 2026)* — the `Home` folder: house, finances, travel, a tree,
  paperwork. Using the same tools on the boring stuff.
  > **[notes — rewrite]** Keep this to one vague line or drop it.
- **Design Team Timeline** *(October 2026)* — a timeline of the Defra design team.
  Two HTML pages. [Live](https://petesmithdesign.com/design-team-story/)
- **Secret Santa** *(November 2026)* — the family does Secret Santa so everyone buys
  one good present for one person, and the hard part was always organising the
  secret. One person sets up a draw with a setup code, and the app handles the rest.
  Nineteen commits in a week. Live at
  [santa.petesmithdesign.com](https://santa.petesmithdesign.com). Private repo.
  > **[notes — rewrite]** There's a comedy line for this one; see the private notes.

## And?

> **[notes — rewrite]** Closing. Don't summarise the list — you've just written it.
> The honest observations available to you, pick whichever is true:
>
> - Twenty-odd projects in sixteen months, and the ones you still open are the two
>   with other people in them (the campaign sites and the care record).
> - Almost none of it is finished. Several are one broken deploy away from gone.
> - The gap between "there's a real problem here" and "here's a thing to look at"
>   is now about two hours, and you still haven't decided whether that's good.
>
> Let it stop rather than conclude.

---

> **[notes — rewrite]** **Before publishing, delete this block and every other
> `[notes — rewrite]` marker.**
>
> Still to do:
> 1. Rewrite every blurb in your own words.
> 2. One screenshot left: Design Help (internal, so it has to come from you, and blur
>    the names). The rest were captured on 29 November.
> 3. Decide whether the five Defra prototypes stay in.
> 4. A proper cover image. The front matter currently points at the Ruins of Ethium
>    screenshot as a placeholder. A contact sheet of screenshots, like the August
>    post's 3×3 grid, would suit this one better — that one you made yourself.
