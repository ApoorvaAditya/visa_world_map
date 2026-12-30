# 26. The visa data is checked every week

Status: accepted. Extends [17](0017-visa-rules-are-bundled-data-read-by-one-function.md), whose data was a snapshot made by hand.

## Context

Wikipedia's pages change every few days, and a snapshot falls behind without anyone seeing it. Reading the whole page again each week costs time, and most weeks nothing the app reads has changed.

## Decision

- A weekly workflow (`.github/workflows/visa-data-sync.yml`) asks the MediaWiki API for the latest revision of each page in `tool/data/sources.json`. A page whose revision is the one in its file's `source.url` is skipped.
- A changed page is rebuilt by `build_passport.py`, the same script a person runs, at that exact revision. When it stops on something it does not know, the old file is kept and the run fails, so GitHub sends an email.
- The result is a pull request on the branch `visa-data-sync`, never a push to `main`. Its text lists each place that changed, links to Wikipedia's diff and names the hand-written rules in `tool/data/curated/` that sit on those places.
- Rules in prose stay hand-written. A small local model (Qwen 2.5 3B on Ollama, free on the runner) only drafts perks for changed notes into the pull request's text. A draft that does not quote the notes, or names an unknown country, is dropped.

## Consequences

- `source.date` becomes the date of the revision, so the app shows how old the data is with no code change.
- A data change still reaches people only with a release.
- A pull request opened by the workflow does not start CI by itself (GitHub's rule for its own token): close and reopen it, or push to it, to run the checks.
- Actions must be allowed to open pull requests (Settings > Actions > General).
