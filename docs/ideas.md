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
   - Several stops in one trip, such as Delhi, Doha (only changing planes),
     Paris, London. Check every border, and count the entries of a
     single-entry visa. A transit visa would matter here; on the map it opens
     nothing.
   - Warn when a document or a changed rule breaks a saved trip.
   - Remind you when to apply for the visa a trip needs. You enter how long it
     takes, until the app knows (11).
4. **Days left of a stay,** such as the 90 days in 180 of the Schengen area,
   counted from the trips. You type the two dates; no tracking by GPS.
   - Say it as a date too: "23 days left, safe until March 14".
   - When the officer stamped fewer days than the rule gives, count those.
   - Check a planned trip against them: "in May you would be 6 days over".
     Today the trip check does not count days you have already spent.
5. **Back up and restore.** Save documents, friends and favorites to one
   encrypted file, and read it back. An iPhone backup should hold them too,
   but it only comes back with the whole phone, not after deleting just this
   app, and restoring an app that is not from the App Store is untested.
6. **A screen for the border.** One large, calm page that works offline: the
   passport and visa you travel on, and until when they are valid. With the
   trips also the day you entered and the days left (4).

### Needs more data

7. **A backend that updates itself, with the rules for every passport.** The
   rules are a file in the app today, made once from Wikipedia with
   `tool/data`. Check changes before they reach people: a wrong rule can cost
   someone a trip. The file stays as the copy for when you are offline.
8. **Several passports, fully.** You can already add more than one, and the
   map uses the easiest way in. Only six passports have rules so far. With the
   others (7): show which passport to travel on, and what each adds.
9. **Passports in the plan.** Next to visas and residence permits. Needs the
   rules of other passports (7), and which countries allow dual citizenship.
   - Where both countries allow it: what the new passport adds.
   - Where one does not: what changes when it replaces yours, with what you
     lose as well as what you gain. India does not allow it.
10. **Alerts when a rule changes,** only for your favorites. Needs 7. A
    smaller start needs no backend: after an update of the app, list what its
    new rules changed for you, such as "Japan is now visa-free".
11. **What a visa takes:** its price, how long it takes, and a link to the
    official page. See below for the time.
12. **Accounts.** Keep documents, trips and favorites, and have them on every
    device. They are personal, so this needs a way to export and delete them,
    and a privacy policy.
13. **Passport ranking.** Every passport in order of how many places it
    opens, with yours marked. See below for the data.
    - Also rank everything you hold together, with visas and permits. The
      rankings found rank passports only. For example (made-up places): "Your
      passport is 150th. With your US visa you get as far as number 100."
    - Say what counts. Visa-free, on arrival and a travel authorisation (eTA)
      are easy to agree on; rankings differ on e-visas, so their places differ
      too.
    - Use one source for all passports in it. The app's own count has 255
      places, with territories; rankings have about 199, so the two numbers
      must not stand side by side without a word.
    - Tap a passport to see its map, or to compare it with yours.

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

## Where the rules of more passports can come from

Needed for 7, 8, 9 and 13. Checked on January 1, 2027.

- **Wikipedia,** as today: free to use with credit, also in an app that is
  sold (CC BY-SA). `tool/data` reads six of its pages; each new passport takes
  work by hand for the rules in prose. A ranking needs only the tables.
- **[visafreely.com](https://visafreely.com):** 199 passports as one
  CSV file, checked against official sources by its own account. Its licence
  (CC BY-NC) does not allow use in an app that makes money.
- **[Passport Index](https://www.passportindex.org/faq/):** allows use for
  academic research only, and only after asking. Copies of its data on GitHub
  do not change that.

## Maybe

- **The best pair.** Which two visas open the most together. The second best
  alone often opens the same places as the best.
- **Places you have been,** as another colour on the globe, and as a count:
  "12 of the 58 you can enter". Could come from the trips (3), and so could
  the number of trips, their length and the share of the world you have seen.
- **Share your map** as a picture, with the count.
- **Somewhere to go.** Pick days and a continent, and get a random place you
  can enter without a visa.
- **How much of the world you can enter,** by land area. "61% of the world's
  land" says something else than a number of countries, and works with the data
  the app has, plus the area of each place.
- **Days towards residence or citizenship.** You set the country and the
  number of days; the app counts them from the trips (3). The rules of each
  country differ too much to promise more.
- **Both ways.** For a country: does it let you in as easily as yours lets in
  its citizens? And how open it is to everyone. Needs 7.
- **How a passport changed over the years.** Needs old data.
- **Add a document with the camera.** Read the lines at the bottom of a
  passport on the device, without sending the picture anywhere.
- **Entry rules for passports,** such as six months left or two empty pages.
- **Whether you need a visa to change planes.** The notes of 34 places say
  something about it, but only as text.

## Not now

- **Widgets.** The app is for keeping documents and looking something up now
  and then, so there is little to see on a home screen every day. Reminders
  come at the right moment instead. A widget that counts down to the next
  trip could make sense once there are trips (3).
- **Sync through iCloud.** It needs a paid Apple developer account. The file
  of (5) works without one.
- **What other apps have and this one does not need:** a chat assistant,
  a translator, a currency converter, cash machines nearby, and noticing
  borders by GPS, which needs your location all the time.

## Where some of these come from

Read on January 1, 2027, from their own pages, without using the apps.

- [Borderwise](https://apps.apple.com/us/app/borderwise/id6757322787): days
  left (4), the screen for the border (6), days towards residence.
- [Passport Index](https://www.passportindex.org/about.php): the ranking (13),
  land area, both ways, changes over the years, passports in the plan (9).
