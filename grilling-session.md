# Grilling session — Jekyll blog on GitHub Pages

Exported 2026-11-28. Verbatim transcript of the question rounds and answers.

---

## User

> grill me

## Round 0

The folder holds only an empty `README.md`, so there's no plan to grill yet. First round:

❓ **Q1** - **What are we stress-testing?**: Is this about (a) what `panar-help` itself should be — a product, tool, site or app; (b) a plan or decision unrelated to this folder (career, purchase, business idea, etc.); or (c) a design you already have in your head or in notes elsewhere? Give me the one-paragraph pitch, even if rough.

➡️ My guess is (a), since you've got `panar-help` open with an empty README. Tell me what "help" means here and who it's for.

---

❓ **Q2** - **How hard should I push?**: Do you want me to challenge assumptions and argue against weak spots, or mostly ask clarifying questions to map out the idea?

➡️ Push hard — that's the point of a grilling. At the end I'll offer to write the agreed decisions into the README, but only once you confirm we're aligned.

## User

> how to build a small blog using https://github.com/jekyll/jekyll and publish via gh pages

## Round 1

Facts I checked: you're on Windows 11, the folder only has an empty README, it isn't a git repo yet, and it's inside OneDrive.

❓ **Q1** - **How does the site get built?**
- (a) **Classic GitHub Pages build**: push Markdown, GitHub builds it. Least setup, but you're stuck with the `github-pages` gem: Jekyll 3.x pinned, only whitelisted plugins.
- (b) **GitHub Actions workflow**: any Jekyll version (4.x), any plugin. One extra workflow file, slightly slower builds.

➡️ (b) — GitHub now ships a ready-made Jekyll Actions workflow, so the setup cost is small and you won't hit the plugin whitelist later.

---

❓ **Q2** - **Where will the site live?**
- (a) **User site** `<username>.github.io` (repo must be named exactly that).
- (b) **Project site** `<username>.github.io/panar-help` — needs `baseurl: /panar-help`, the #1 source of broken CSS/links.
- (c) **Custom domain** on top of either.

➡️ (a) if you don't already have a user site — no baseurl headaches. Add a custom domain later if you want.

---

❓ **Q3** - **Local preview on Windows?**
- (a) Install **Ruby+Devkit (RubyInstaller)** and run `bundle exec jekyll serve` — works, but native gems on Windows are occasionally painful.
- (b) Use **WSL** or **Docker** — most reliable.
- (c) **No local build** — edit, push, check the live site. Slow feedback, public mistakes.

➡️ (a) — simplest path on Windows for a small blog; fall back to (b) if gems fight you.

---

❓ **Q4** - **Should the repo stay inside OneDrive?** OneDrive sync and `.git` don't get along (locked files, sync conflicts in `.git/objects`, churn from `_site/` and `.jekyll-cache/` regenerating). GitHub already is your backup.

➡️ Move the project to something like `C:\dev\panar-help` outside OneDrive before `git init`.

---

❓ **Q5** - **Look and feel?**
- (a) **Minima** (Jekyll's default theme) — plain, zero config, easy to override.
- (b) An existing richer theme (e.g. Chirpy, Minimal Mistakes) — more features (tags, search, dark mode) but more config and moving parts.
- (c) Your own layouts from scratch.

➡️ (a) for a small blog; override a layout or CSS when something bothers you. You can switch themes later.

---

❓ **Q6** - **What is the blog for and who reads it?** Personal journal, technical notes, portfolio? Rough posting frequency? This decides whether we need tags/categories, an About page, RSS, comments, analytics — those become the next round.

➡️ Tell me in a sentence. My default: technical/personal notes, a few posts a month, About page + RSS feed (`jekyll-feed`), nothing else yet.

## User

> q1 b
> q2 a
> q3 b
> q4 yes onedrive will work fine in this case
> q5 start with a and will always can change it later
> q6 an all around helpbook and personal index of things

## Round 2

Settled: Jekyll 4 via GitHub Actions, user site, Minima, repo stays in OneDrive.

Facts I checked: you're logged into GitHub as **panar85**, and no `panar85.github.io` repo exists yet — so the site will be **`https://panar85.github.io`**. Neither WSL nor Docker is installed on this machine. "Helpbook + personal index" reads more like a wiki than a dated blog, which changes a few things.

❓ **Q1** - **WSL or Docker for local preview?** Neither is installed. Both need a one-time install (WSL needs a reboot).
- (a) **WSL2 + Ubuntu**, install Ruby/Jekyll inside it, run `jekyll serve` there.
- (b) **Docker Desktop**, run Jekyll from an image. Heavier, needs WSL2 underneath anyway, and has licensing terms for larger companies.

Catch with either: your files live in OneDrive on the Windows drive, so Linux-side file-watching won't see changes — you'll need `jekyll serve --force_polling`, and builds will be slower.

➡️ (a) WSL2 + Ubuntu, always run with `--force_polling`, and put `_site/` and `.jekyll-cache/` in `.gitignore`.

---

❓ **Q2** - **Is a public repo OK?** On the free plan, GitHub Pages only publishes from **public** repos, and the site is public either way. A "personal index of things" tends to collect stuff that shouldn't be public (internal work notes, credentials, addresses, serial numbers).
- (a) Public repo + public site, with a rule: nothing private goes in.
- (b) Pay for GitHub Pro to keep the repo private (site still public).
- (c) Keep private notes somewhere else entirely (separate private repo, Obsidian, etc.) and publish only the shareable part.

➡️ (a) + (c): public helpbook, hard rule that anything sensitive lives elsewhere.

---

❓ **Q3** - **Content model?**
- (a) **Dated posts only** (`_posts/2026-11-28-title.md`) — blog-default, but "how to reset X" gets buried by date.
- (b) **Topic pages only** — a collection like `_notes/` or plain pages in folders (`/git/`, `/windows/`), no dates in URLs, edited in place over time.
- (c) **Both** — topic pages for the reference material, dated posts for occasional write-ups/changelog.

➡️ (c) — `_notes/` collection as the core, `_posts/` for the occasional "today I learned" entry, both surfaced on the homepage.

---

❓ **Q4** - **How do you find things?** An index is only useful if it's searchable.
- (a) Folders + navigation only.
- (b) Add **tags** with a generated tag index page.
- (c) Tags + **client-side search** (Simple-Jekyll-Search or Lunr, built from a generated JSON file — no server needed, works on Pages).

➡️ (c) — search is what makes a personal index pay off, and with Actions there's no plugin restriction.

---

❓ **Q5** - **Day-to-day writing flow?**
- (a) Write locally in VS Code → preview in WSL → commit + push to `main` → Actions deploys in ~1 min.
- (b) Write directly in GitHub's web editor / phone, no preview.
- (c) Drafts on a `drafts` branch, merge to publish.

➡️ (a), plus Jekyll's `_drafts/` folder for unfinished pieces. Branches are overkill for a solo author.

## User

> q1 docker installed so we use that
> 2 public ok for now
> 3 both
> 4 tags plus client search
> 5 a

## Round 3

Settled: public repo, `_notes/` + `_posts/`, tags + client-side search, write locally and push to `main`.

**One discrepancy:** this shell still can't find Docker — `docker` isn't on PATH and there's nothing under `C:\Program Files\Docker`. Maybe you installed it on another machine or just now; Docker Desktop also needs WSL2, which isn't installed here either. Not blocking the questions below, but it needs fixing before local preview works.

❓ **Q1** - **Which Docker image?** The official `jekyll/jekyll` image is effectively unmaintained (stuck on Jekyll 4.2 / Ruby 3.1, no updates in years).
- (a) Use `jekyll/jekyll` anyway.
- (b) Use the official **`ruby:3.3` image** with your own `Gemfile`, via a small `docker-compose.yml` that runs `bundle exec jekyll serve --force_polling --livereload`. Same Ruby version as the Actions workflow, so preview matches production.

➡️ (b).

---

❓ **Q2** - **Which search library?**
- (a) **Simple-Jekyll-Search** — ~2 KB, matches on title/tags/excerpt from a generated `search.json`. No build step. Weak at full-text.
- (b) **Lunr.js** — ranked full-text search, bigger index file as content grows.
- (c) **Pagefind** — best quality, but runs as a post-build step (adds Node to the Actions workflow and Docker preview).

➡️ (a) for now — you'll search titles and tags mostly, and it's the least to maintain. Switch to Pagefind if the index grows past ~100 notes.

---

❓ **Q3** - **How are tags built?** `jekyll-archives` only makes tag pages for `_posts`, not collections, so your `_notes` would be left out.
- (a) Hand-written single `/tags/` page in Liquid that covers both notes and posts, anchored per tag. No plugin.
- (b) A plugin that generates one page per tag, patched to include collections.

➡️ (a).

---

❓ **Q4** - **Note URL shape?**
- (a) `/notes/:slug/` — flat; links don't break when you re-categorise.
- (b) `/notes/:category/:slug/` — grouped, but moving a note breaks its link.

➡️ (a), with category kept as front-matter metadata.

---

❓ **Q5** - **Homepage?** Minima's default homepage lists posts only.
➡️ Search box on top, then notes grouped by category, then the latest 5 posts. "About" and "Tags" in the header nav.

---

❓ **Q6** - **Extras?** Minima already includes `jekyll-feed` (RSS, posts only) and `jekyll-seo-tag`. Add `jekyll-sitemap`? Comments (Giscus)? Analytics?
➡️ Feed + SEO + sitemap only. No comments or analytics until you actually want them.

## User

> 1 b
> 2 a
> 3 a
> 4 a

## Round 4 (pending)

Settled: `ruby:3.3` + docker-compose, Simple-Jekyll-Search, single Liquid `/tags/` page, flat `/notes/:slug/` URLs.

You skipped two from last round, plus three new ones:

❓ **Q1** - **Docker on this machine.** Still not found here. Will you install Docker Desktop (+ WSL2) on this PC, or do you preview on another machine?

➡️ Install Docker Desktop here; it'll set up WSL2 for you (reboot required). I'll write the compose file either way.

---

❓ **Q2** - **Homepage** (Q5 from last round)

➡️ Search box on top, notes grouped by category, latest 5 posts. Header nav: Notes · Tags · About.

---

❓ **Q3** - **Extras** (Q6 from last round)

➡️ Feed + SEO + sitemap only. No comments/analytics.

---

❓ **Q4** - **Minima version?**
- (a) **2.5.x from RubyGems** — stable, light only.
- (b) **3.0 from GitHub `master`** — dark/auto skins, what most people use now, but never released to RubyGems, so you'd pin a commit.

➡️ (b) pinned to a commit, with the `auto` skin (follows the reader's light/dark setting). Pick (a) if you'd rather avoid unreleased code.

---

❓ **Q5** - **Site identity.** Title, one-line description, and the author name shown publicly (defaults to your GitHub handle `panar85` unless you say otherwise).

➡️ Title "Panar Help", description "My helpbook and personal index of things", author `panar85`.

After these, the design tree is complete. I'll give you the full summary to confirm before building anything.
