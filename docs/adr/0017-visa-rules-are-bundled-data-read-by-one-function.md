# 17. Visa rules are bundled data, read by one function

Status: accepted

## Context

The app must work for any passport, but only has data for the Indian one. Rules come from Wikipedia: a table that can be converted, and exceptions in prose ("visa-free with a valid US visa") that cannot be parsed safely.

## Decision

Rules are JSON files in `assets/data/`, one per passport, made once by the scripts in `tool/data/`. Exceptions are written by hand in `tool/data/curated/<passport>.json`. The scripts stop on anything they do not know. A passport without a file can still be chosen; the app says that it has no rules.

`accessOn(date, documents, catalog)` is the only place that decides how you get in. The map, the country panel, the preview of a later day and the timeline all call it, so they cannot disagree. The timeline compares its answers for the day before and the day itself. An exception belongs to a passport *and* a document: when either expires, it ends.

## Consequences

Another passport is another file, without code. New rules need a new release. The data is a snapshot, so the app shows its date, links to its source and tells people to check with the embassy.
