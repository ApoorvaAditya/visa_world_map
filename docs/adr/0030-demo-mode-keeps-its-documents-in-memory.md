# 30. Demo mode keeps its documents in memory

Status: accepted

## Context

People want to see what the map would look like with other documents: add,
change and remove any of them. What is stored is the only copy of their real
ones, so trying things out must not be able to change it.

## Decision

The demo is a mode of the repository. `DemoTravelDocumentsRepository` stands
in front of the one that reads and writes storage, behind the same
`ITravelDocumentsRepository`, so every use case works in the demo as it does
otherwise. While the demo is on, its documents are in memory only: reading
returns them, saving replaces them and setting unreadable data aside does
nothing. The stored documents are only read, to copy them into the demo. The
mode is not stored, so restarting the app ends it.

The repository says which mode it is in, and every state of
`TravelDocumentsBloc` carries that. The bloc handles events in order, so a
change cannot fall between the two modes.

What shows documents must not carry any from one mode to the other: the
document form starts again when the mode changes, and ending a demo when the
saved documents cannot be read shows none, not those of the demo.

## Consequences

- Nothing done in a demo survives it.
- No use case and no screen needs a second way of saving.
- A feature that stores something derived from the documents (reminders, say)
  has to stay off while the demo is on.
