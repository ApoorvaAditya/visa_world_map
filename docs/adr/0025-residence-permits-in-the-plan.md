# 25. Residence permits in the plan

Status: accepted. Extends [20](0020-visa-advice-is-the-map-with-one-more-visa.md), which left them out.

## Context

A residence permit opens other countries too, and some that a visa does not: one from a Gulf state opens its neighbours, and an Indian citizen needs no visa for Qatar but gains from living there.

## Decision

- `ideasToPlan` lists visas and residence permits together, the ones that open the most first. An idea is a `VisaIdea` or a `PermitIdea`, because only a visa has a way to apply and a number of entries.
- A permit is counted as one that has to be renewed, since that comes before permanent residence. Its page also says how many places are new with permanent residence, when that is more.
- You need no visa for a country to get an idea for its permit. A country that you have a passport of gets none.
- The comparison on the page of a country stays about visas: nobody moves somewhere to visit another place.

## Consequences

- Working out the plan takes about twice as many runs of `accessOn`.
- The app does not know who may live in a country, and says so below the list.
