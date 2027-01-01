# 34. Friends share a code, not an account

Status: accepted

## Context

Two people want to see where they can go together. There is no backend and no account, and there should not be one just for this.

## Decision

One person shares a text code through the system's share sheet and the other pastes it. The code is `VISADO1.` followed by base64url (no padding) of compact JSON with, per document, only its kind, country, issue date, expiry date and, for a visa, its entries. It holds no ids, no name and no numbers of documents. It is not encrypted: whoever gets the message can read it, and the person who sends it chooses who that is. The reader gives the friend a name of their own choosing.

What is pasted is untrusted. The reader finds the code inside a longer message, limits the length of the text and the number of documents, checks every field through the value objects and returns a failure instead of throwing. A higher number after `VISADO` means a newer app wrote it. The wire format is pinned by a test; changing it needs a new number.

Friends are kept in a store of their own, apart from the user's documents and the demo. Adding a name that is there already replaces that friend's documents, which is how a comparison is updated.

Any number of friends can be compared at once; neither the types nor storage limit them. Every answer comes from `accessOn` (ADR 17). What matters is where all can go, so each place counts by the hardest way in of anybody: a place you are from and one a visa of yours opens ask no more than one without visas. The page and the globe show that way, and the row of a country names who has it harder. Who is ticked is not stored; the address of the comparison names them.

The top of a comparison is that of your own map: the number on its tiles, the bar, and the filters over the globe. They count and show places by the way in of the group, and are kept apart from the filter of your own map, which has other ways in (what your visas cover). The number follows them, as it does at home. They start empty in every comparison and are not there when somebody cannot be compared.

Where the app knows too little about somebody (no passport, none valid, or none it has rules for), it says who, shows no numbers, and offers to compare without them. It never says that they cannot go.

## Consequences

- Nothing leaves the device unless the user shares it.
- A friend's documents do not update by themselves; they send a new code.
- Accounts can replace the codes later without changing the comparison.
