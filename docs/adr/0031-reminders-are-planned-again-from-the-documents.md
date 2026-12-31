# 31. Reminders are planned again from the documents

Status: accepted

## Context

A notification has to come months from now, when the app is most likely closed. Only the system can do that, and it keeps its own list: iOS holds at most 64 for an app, with texts that were written when they were handed over. That list goes out of date whenever a document, a rule or the language changes.

## Decision

The list of the system is never edited. `planReminders` works out all reminders from the `MapView`, and `LocalReminderScheduler` replaces everything that was scheduled with them. `RemindersSync` does that when the app starts and whenever the documents, the day or the language change. Nothing about reminders is stored except that they are on.

Reminders come at ten in the morning:

- six months and one month before a passport ends, because many countries want six months left;
- one month and one week before a visa, a transit visa or a permit ends;
- one week before places get harder to enter for another reason: a visa has too little time left for them, or a rule changes.

They are off until the user turns them on, and only then does the app ask to send notifications. When the user says no, the setting stays off and says why.

The documents of a demo (ADR 30) never reach the system. `RemindersSync` only hands over reminders while the map shows the same documents as the saved ones; during a demo the ones that were scheduled before stay.

`flutter_local_notifications` does the work behind `IReminderScheduler`. The setting is shown on iPhone, Android and Mac. The plugin cannot show a notification on a later day in a browser or on Linux, and Windows needs an installer for it.

## Consequences

- There is no difference to work out between what is scheduled and what should be, and no identifier to keep.
- A rule that changes with a new version of the app only moves reminders once that version has been opened.
- Android may show them up to some hours late: exact alarms need a permission that these are not worth.
- Android builds need `compileSdk` 37 and core library desugaring.
