# Ideas

What Visado could do later. Nothing here is decided or planned. When one is
built, take it off this list; a choice worth explaining becomes an
[ADR](adr/README.md).

## Wanted

1. **Several passports, fully.** You can already add more than one, and the
   map uses the easiest way in. Only the Indian passport has rules so far, so
   a second nationality adds little until idea 5. Then: show which passport to
   travel on, and what each one adds.
2. **Passports in the plan.** Next to visas and residence permits.
   - Where both countries allow dual citizenship: what the new passport adds.
   - Where one of them does not: what changes when it replaces yours, with
     what you lose as well as what you gain. India does not allow it.
   - Needs the rules of other passports (idea 5), and which countries allow
     dual citizenship.
3. **Save plans.** Star a visa, permit or passport, and keep the starred ones
   at the top of the plan.
4. **Accounts.** Keep documents and saved plans, and have them on every
   device. They are personal, so this needs a way to export and delete them,
   and a privacy policy.
5. **A backend that updates itself, with the rules for every passport.** The
   rules are a file in the app today, made once from Wikipedia with
   `tool/data`. Check changes before they reach people: a wrong rule can cost
   someone a trip. The file stays as the copy for when you are offline.

Ideas 1 and 2 depend on 5. Saved plans (3) can be stored on the device first,
and move to the account (4) later.

## Suggested

### Works with what the app has

- **Reminders** before a document expires, and before a visa has too little
  time left for some countries. The timeline already knows the days.
- **Check a trip.** Pick a country and dates: are your documents good for all
  of it, and does the allowed stay cover it?
- **Places you want to go.** Mark them on the map, and let the plan favour the
  documents that open those.
- **The best pair.** Which two visas open the most together. The second best
  alone often opens the same places as the best.
- **Days left of a stay.** Enter your trips, and see how many of the 90 days
  in 180 are left in the Schengen area.
- **Places you have been**, as another colour on the globe.
- **Widgets** for the next document to expire, and the number of places.
- **Share your map** as a picture.
- **Add a document with the camera.** Read the lines at the bottom of a
  passport on the device, without sending the picture anywhere.

### Needs more data

- **What a visa takes:** price, waiting time, and a link to the official page.
  Then the plan can weigh effort against places.
- **Entry rules for passports,** such as six months left or two empty pages.
- **Transit:** whether you need a visa to change planes.
- **News** when a rule changes for a passport you have (needs idea 5).
- **Travelling together.** Add the documents of family or friends, and see
  where everyone can go easily.
