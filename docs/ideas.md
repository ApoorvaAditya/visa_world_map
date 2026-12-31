# Ideas

What Visado could do later. Nothing here is decided in detail or planned. When
one is built, take it off this list; a choice worth explaining becomes an
[ADR](adr/README.md).

## Wanted

### Works with what the app has

1. **Plan for your favorites.** The plan could favour the documents that open
   the countries with a star.
2. **Save plans.** Star a visa or permit, and keep the starred ones at the top
   of the plan. Same gesture as for a country.
3. **Trips.** Save a checked trip, with the days you enter and leave. It is
   what the next one needs.
4. **Days left of a stay,** such as the 90 days in 180 of the Schengen area,
   counted from the trips.

### Needs more data

5. **A backend that updates itself, with the rules for every passport.** The
   rules are a file in the app today, made once from Wikipedia with
   `tool/data`. Check changes before they reach people: a wrong rule can cost
   someone a trip. The file stays as the copy for when you are offline.
6. **Several passports, fully.** You can already add more than one, and the
   map uses the easiest way in. Only six passports have rules so far. With the
   others (5): show which passport to travel on, and what each adds.
7. **Passports in the plan.** Next to visas and residence permits. Needs the
   rules of other passports (5), and which countries allow dual citizenship.
   - Where both countries allow it: what the new passport adds.
   - Where one does not: what changes when it replaces yours, with what you
     lose as well as what you gain. India does not allow it.
8. **Alerts when a rule changes,** only for your favorites. Needs 5.
9. **What a visa takes:** its price, how long it takes, and a link to the
   official page. See below for the time.
10. **Accounts.** Keep documents, trips and favorites, and have them on every
    device. They are personal, so this needs a way to export and delete them,
    and a privacy policy.

## How long a visa takes

There is no single source. It is two waits, for an appointment and then for
the decision, and they depend on where you apply, which the app does not ask.

- **United States:** the State Department lists the wait for an appointment
  per embassy, about once a month, as a web page:
  <https://travel.state.gov/global-visa-wait-times>
- **Schengen area:** a decision normally takes 15 days, and up to 45. The wait
  for an appointment is not in there:
  <https://home-affairs.ec.europa.eu/policies/schengen/schengen-visas/applying-schengen-visa_en>
- **United Kingdom:** 3 weeks for a visit, counted from the appointment:
  <https://www.gov.uk/guidance/visa-processing-times-applications-outside-the-uk>
- **Canada:** the immigration department has a page to look up the time per
  country. No official download was found.
- **Elsewhere:** the embassy or its visa centre.

So start with the link and the price, then the usual time for a decision, and
appointments last. Few visas matter most: those at the top of the plan.

## Maybe

- **The best pair.** Which two visas open the most together. The second best
  alone often opens the same places as the best.
- **Places you have been,** as another colour on the globe. Could come from
  the trips (3).
- **Share your map** as a picture.
- **Add a document with the camera.** Read the lines at the bottom of a
  passport on the device, without sending the picture anywhere.
- **Entry rules for passports,** such as six months left or two empty pages.
- **Whether you need a visa to change planes.** The notes of 34 places say
  something about it, but only as text.
- **Travelling together.** You can compare with one friend at a time (ADR 34).
  Left: more than two people, to see where everyone can go easily.

## Not now

- **Widgets.** The app is for keeping documents and looking something up now
  and then, so there is little to see on a home screen every day. Reminders
  come at the right moment instead. A widget that counts down to the next
  trip could make sense once there are trips (3).
