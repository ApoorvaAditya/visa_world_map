# Data conversion scripts

One-time conversions, Python standard library only. The app never runs them;
their output in `assets/` is committed. Keep them to refresh the data or to
add another passport.

```bash
# Map outlines: Natural Earth 1:50m "map units" (public domain), v5.1.2
curl -L -o /tmp/units.geojson https://raw.githubusercontent.com/nvkelso/natural-earth-vector/v5.1.2/geojson/ne_50m_admin_0_map_units.geojson
python3 tool/data/build_map.py /tmp/units.geojson assets/map/world.json
```

## Flags without an emoji

`assets/flags/<code>.png`, 240 pixels wide. `draw_flags.swift` (macOS) draws
them as waving cloth, so that they look at home among the emoji. The shape and
the light are its own; no picture comes from a font. The flags are from
Wikimedia Commons, all in the public domain:

| Code | File on Commons | Keeps |
|---|---|---|
| `XAB` | `Flag_of_the_Republic_of_Abkhazia.svg` | left |
| `XNC` | `Flag_of_the_Turkish_Republic_of_Northern_Cyprus.svg` | center |
| `XSL` | `Flag_of_Somaliland.svg` | center |
| `XSO` | `Flag_of_South_Ossetia.svg` | center |
| `XTR` | `Flag_of_Transnistria_(state).svg` | left |

```bash
swift tool/data/draw_flags.swift Flag_of_South_Ossetia.svg assets/flags/XSO.png center
```

macOS does not draw the star of Somaliland's file, which is made of rotated
copies: replace it with one polygon first.

For another flag, draw the picture and set `flag` to the same code in
`countries.json`.

## Visa rules for a passport

```bash
# The page at a fixed revision, so the result can be reproduced
curl -L -o /tmp/ind.html "https://en.wikipedia.org/w/index.php?title=Visa_requirements_for_Indian_citizens&oldid=1391489597"
python3 -I tool/data/build_passport.py /tmp/ind.html IND 1391489597 2026-12-14
```

| File | Written by | Holds |
|---|---|---|
| `assets/data/countries.json` | hand | places, search names (including Wikipedia's spelling), who issues documents, zones, which places another country's visa also covers |
| `tool/data/curated/<passport>.json` | hand | rules that sit in Wikipedia's prose: what other visas and permits unlock (`perks`), what a way in asks for besides the passport (`conditions`), where a note corrects its own row (`options`), and announced changes with a date (`changes`) |
| `assets/data/passports/<passport>.json` | script | the page's tables plus the curated rules |
| `assets/data/passports/index.json` | hand | passports that have data |

The script stops on any status, place or length of stay it does not know. Add
it to the table in the script or to `countries.json`; do not guess.

To add a passport: download its page, write its curated file, run the script,
and add the code to `index.json`. No app code changes.

Choices made for the Indian passport:

- A row's own note wins over the page's "Visa exemptions" lists. Singapore and
  South Korea (transit only), Nicaragua and Bolivia therefore have no perk.
- Nicaragua's row says "visa required", but its note says how to get an e-visa
  before departure, so it counts as an e-visa.
- Taiwan also takes visas that expired up to 10 years ago (`maxExpired`): the
  only place where an expired document still counts.
- Offers for organised groups only (Tunisia, Réunion) count as "visa
  required"; the note explains the offer.
- Schengen has 29 members. Cyprus is not one yet (checked December 2026):
  update `zones` when it joins.
- Malaysia changes from visa-free to visa required on 1 January 2027.
