# 20. Visa advice is the map with one more visa

Status: accepted. [24](0024-say-what-a-visa-is-the-best-at.md) supersedes how one visa is picked for a country, and [25](0025-residence-permits-in-the-plan.md) adds residence permits.

## Context

The app should say which visa to get next: the one that opens the most places, or the best one for a country the user wants to visit. A visa of another country can be worth more than the country's own, because it opens others on the way.

## Decision

- `visaIdeas` adds one made-up visa to the user's documents, asks `accessOn` (ADR 17) again, and compares. No second set of rules, and the count is exactly what the map would gain.
- The plan (`visasToPlan`) leaves out visas that only open the places they are for.
- A place is new when it takes an embassy visit today and would not with the visa. Places that only get easier are counted apart.
- It counts on multiple-entry visas that are valid for long enough, and says what is left with a single entry. Only visas are suggested, no residence permits.
- Only visas that open more than their own country are listed. The Schengen area is one entry, counted for its best member; the others are named when theirs open less.
- For one country, its own visa wins when it can be applied for online. Otherwise the visa that lets you in and opens the most new places wins. A Schengen country is not compared with the Schengen area: that visa has to come from the country you go to.

## Consequences

- The rules do not know prices, waiting times or refusals. The app says so, and never calls a visa easy to get.
- The advice is as complete as the perks in `tool/data/curated/`.
- It takes about 60 runs of `accessOn`, so widgets keep the result instead of `MapView`, which is rebuilt on every tap on a filter.
