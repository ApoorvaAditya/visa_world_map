# Data conversion scripts

Conversions, Python standard library only. The app never runs them;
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
| `tool/data/curated/<passport>.json` | hand | rules that sit in Wikipedia's prose: what other visas and permits unlock (`perks`), what a way in asks for besides the passport (`conditions`), where a note corrects its own row (`options`), and announced changes with a date (`changes`), and whole rules for places the page names only in a sentence (`rows`, optional) |
| `assets/data/passports/<passport>.json` | script | the page's tables plus the curated rules |
| `assets/data/passports/index.json` | hand | passports that have data |
| `tool/data/sources.json` | hand | the Wikipedia page of each passport |

The script stops on any status, place or length of stay it does not know. Add
it to the table in the script or to `countries.json`; do not guess.

To add a passport: download its page, write its curated file, run the script,
and add the code to `index.json` and its page's title to `sources.json`. No app
code changes.

## Weekly sync

`.github/workflows/visa-data-sync.yml` runs `sync_passports.py` every Monday
(and by hand, with *force* to rebuild unchanged pages after editing a curated
file):

```bash
python3 -I tool/data/sync_passports.py check            # changed=true|false
python3 -I tool/data/sync_passports.py update --report /tmp/report.md \
    [--model qwen2.5:3b]                                 # needs `ollama serve`
python3 -I -m unittest discover -s tool/data -p "test_*.py"
```

1. One MediaWiki API call per 50 pages gets each page's latest revision. A
   page whose revision is the one in its file's `source.url` is skipped.
2. A changed page is downloaded at that revision and converted by
   `build_passport.py`, with the revision's date as `source.date`. If the
   script stops, the old file is kept and the run fails (GitHub emails you).
3. With `--model`, Qwen 2.5 3B on Ollama reads each place's new notes and
   drafts perks in the curated format. A draft must quote the notes word for
   word and name only known countries, or it is dropped. Drafts go into the
   report only: copy what is right into `curated/<passport>.json` by hand.
4. The report becomes the text of one pull request on the branch
   `visa-data-sync`: each place that changed, Wikipedia's diff, and the
   hand-written rules on those places to read again.

One-time setup: Settings > Actions > General > Workflow permissions, choose
*Read and write permissions* and tick *Allow GitHub Actions to create and
approve pull requests*. A pull request opened by the workflow does not start
CI on its own: close and reopen it to run the checks.

A pull request that changes `tool/data/`, `countries.json` or a passport file
runs the sync once against the live pages with *force*, but opens no data pull
request: its report is in the run's summary, and the rebuilt files are the
run's `visa-data-sync-test` artifact.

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

Choices made for the passports of Algeria, Australia, Canada, Switzerland and
the United States:

- Canada's page names the territories only in a list of sentences. They are in
  `rows` of its curated file, whole rules written by hand. The script stops when
  the page gets a table row for one of them.
- Parts of a country with a way in of their own (Hainan, Crimea, Jeju, ...) are
  left out: the map colours whole countries.
- One way in with two stays counts with the shorter one; the note keeps both.
- Aruba asks every visitor for an authorization (TRIP Aruba) from 1 January
  2027: a change for the four passports that need no visa there.
- South Korea does not ask citizens of the United States, Australia and Canada
  for its K-ETA until 31 December 2027. For Swiss citizens the sources
  disagree, so a condition says to check.
- Perks were read from the notes of Algeria's page only. The other four are let
  in nearly everywhere without one.

## Changing the rules with an AI assistant

`data_mcp.py` is an MCP server, so Claude Code, Claude Desktop or any other MCP
client can read and change the visa rules. Claude Code starts it by itself in
this repo (`.mcp.json`); it asks once whether to use it. For Claude Desktop, add
it under Settings > Developer > Edit Config, with the full path:

```json
{"mcpServers": {"visado-data": {"command": "python3", "args": ["-I", "/path/to/visado/tool/data/data_mcp.py"]}}}
```

| Tool | Does |
|---|---|
| `list_passports` | passports with rules, their source and their changes with a date |
| `get_rules` | how a passport gets into one place, by code or English name |
| `get_curated` | the rules written by hand for a passport |
| `add_change`, `remove_change` | an announced change from a day on, with a note on its source |
| `set_condition`, `remove_condition` | what a way in asks for besides the passport, in English and Spanish |

Each change is checked like `build_passport.py` checks the page (known places,
ways in and stays, a condition only on a way in the place has) and then written
to `curated/<passport>.json` and `assets/data/passports/<passport>.json` at
once, without reading Wikipedia again. It stays in the working tree: commit it
and open a pull request, so the app's tests run on it. The rules from
Wikipedia's tables, and perks, are not changed this way. The documents in the
app are not here either: they never leave the phone.
