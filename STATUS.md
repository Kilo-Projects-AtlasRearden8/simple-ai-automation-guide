# STATUS

## What was built

A beginner manual and static HTML site on simple AI automation, created by **Asdale Dynamics, LLC** (Indiana, formed October 2026), in the plain-English, step-by-step style of Dylan Asdale's *The Massive AI Manual* and dylanasdale.github.io — AI explained "like a friend would": clear, warm, never condescending.

### Contents

- `README.md` — project overview, who it's for, quick start, how to print, credit to Asdale Dynamics, LLC, license pointer
- `LICENSE` — MIT License, copyright line exactly `Copyright (c) 2026 Asdale Dynamics, LLC`
- `docs/` — beginner manual in Markdown, printable-friendly:
  - `01-intro.md` — what AI automation is (and isn't), three skills, start-tiny rule
  - `02-connecting-apps-no-code.md` — no-code tools (Zapier, Make, Power Automate, IFTTT), Zap anatomy, step-by-step first Zap (Gmail → Google Drive), optional AI step, beginner mistakes
  - `03-scheduling-tasks.md` — built-in scheduling per tool, step-by-step weekly Zap, time zones, safe scheduling habits
  - `04-humans-in-the-loop.md` — review gates, step-by-step Zapier draft-approval flow, kill switch, what always needs a human vs. what can run unattended
  - `05-printable-worksheet.md` — fill-in-the-blanks worksheet: task, flow, human-in-the-loop, safety check, one-week review, active automations list
- `site/` — static HTML site (no build step), one page per chapter plus home page:
  - `index.html`, `intro.html`, `connecting-apps.html`, `scheduling.html`, `humans-in-the-loop.html`, `worksheet.html`
  - `style.css` — clean typography, navigation, callout boxes, form-styled worksheet, print stylesheet (`@media print` hides nav/header/footer)
- `scripts/verify_site.sh` — reproducible verification script (HTML tag balance + link resolution + LICENSE + README credit checks)
- `STATUS.md` — this file

## How to run it

No installation, no accounts, no build step required.

- **Read the manual:** open any file in `docs/` with a text editor or Markdown reader, or print directly.
- **Browse the site:** open `site/index.html` in any web browser. All pages are self-contained; internal links point between `site/*.html` only.
- **Print the worksheet:** open `site/worksheet.html` and use your browser's Print command. Print styles hide navigation and footer so the worksheet prints cleanly.
- **Run verification:** `./scripts/verify_site.sh` — validates HTML tag balance, link resolution, LICENSE copyright line, and README credit. Exits non-zero on failure.
- **Host the site:** the `site/` folder is static HTML + CSS; it can be dropped onto any static host (GitHub Pages, Netlify Drop, etc.) with no configuration. No `.github/workflows` files are included.

## Verification results

`./scripts/verify_site.sh` — ALL CHECKS PASSED:

- HTML tag balance validated for all 6 pages with Python `html.parser` — all OK.
- Internal link check — every `href` target (`style.css`, `../LICENSE`, all chapter pages) resolves to an existing file; `#content` is an in-page anchor.
- `LICENSE` line 3 confirmed as exactly `Copyright (c) 2026 Asdale Dynamics, LLC`.
- `README.md` confirmed to credit Asdale Dynamics, LLC.
- Secret scan — no actual API keys, passwords, or personal data stored; only educational advice telling readers not to put secrets in automations.
- Git initialized at `/workspace/kilo-lab/simple-ai-automation-guide`; commits on branch `master`. Committed as existing git identity (Dylan Asdale / dylanasdale@users.noreply.github.com), no co-author trailers. Nothing pushed; no remote created.

## Known gaps

- No automated test suite or linter beyond `scripts/verify_site.sh` (the site is static HTML/Markdown). If the project grows, add htmlhint/prettier or a markdown linter.
- No-code tool screenshots are not included; step names (e.g. "New Attachment", "Create Draft") reflect current Zapier terminology and may drift as tools update.
- Worksheet is browser-print by design (no generated PDF included).
- No personal data, API keys, or secrets are stored anywhere in the repository.
