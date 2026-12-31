# 33. A trip is checked on the day of arrival

Status: accepted

## Context

The map answers whether you can enter on one day. A trip has two, and more can go wrong between them: the allowed stay is shorter than the trip, or a passport or visa ends before it.

## Decision

`checkTrip` asks `accessOn` (ADR 17) for the ways in on the day of arrival, and then checks each way against the day of leaving. A rule that changes during the visit does not count: it is for those who arrive later. The day of arrival is the first day of a stay. The ways that last for the whole trip come first, so a visa for a year is suggested before an easier entry for 30 days when the trip is longer than that.

A passport that ends less than six months after the trip gives a warning, not a no: many countries ask for that much, but the data does not say which.

The page asks for the two days and forgets them. Days already spent in a country are not known, so it says that they are not counted.

## Consequences

- Saved trips and days left of a stay ([ideas](../ideas.md)) can use `Trip` and `checkTrip` as they are.
- A way that needs a visa from an embassy never counts as good for a trip, because the visa is still to be granted.
