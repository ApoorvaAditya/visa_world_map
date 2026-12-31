# 34. Friends share a code, not an account

Status: accepted

## Context

Two people want to see where they can go together. There is no backend and no account, and there should not be one just for this.

## Decision

One person shares a text code through the system's share sheet and the other pastes it. The code is `VISADO1.` followed by base64url (no padding) of compact JSON with, per document, only its kind, country, issue date, expiry date and, for a visa, its entries. It holds no ids, no name and no numbers of documents. It is not encrypted: whoever gets the message can read it, and the person who sends it chooses who that is. The reader gives the friend a name of their own choosing.

What is pasted is untrusted. The reader finds the code inside a longer message, limits the length of the text and the number of documents, checks every field through the value objects and returns a failure instead of throwing. A higher number after `VISADO` means a newer app wrote it. The wire format is pinned by a test; changing it needs a new number.

Friends are kept in a store of their own, apart from the user's documents and the demo. Adding a name that is there already replaces that friend's documents, which is how a comparison is updated.

The comparison takes both people's answers from `accessOn` (ADR 17). The globe shows the harder way in of the two. Where the app knows nothing for one of them it says so, and never that they cannot go.

## Consequences

- Nothing leaves the device unless the user shares it.
- A friend's documents do not update by themselves; they send a new code.
- Accounts can replace the codes later without changing the comparison.
