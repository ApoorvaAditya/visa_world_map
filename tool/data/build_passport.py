"""Converts one rendered Wikipedia "Visa requirements for … citizens" page.

    python3 -I tool/data/build_passport.py <page.html> <passport code> \
        <revision id> <revision date>

Reads `assets/data/countries.json` (names to codes) and
`tool/data/curated/<passport>.json` (rules written by hand), and writes
`assets/data/passports/<passport>.json`. Stops on anything it does not know:
a status, a place or a length of stay is never guessed.
"""

import json
import re
import sys
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

# Wikipedia's wording -> our wording, easiest first.
STATUSES = {
    "Visa not required": ["visaFree"],
    "Visa not required / eVisa": ["visaFree", "eVisa"],
    # Only for organised groups: a solo traveller needs a visa.
    "Visa not required (conditional)": ["visaRequired"],
    "Organized trips": ["visaRequired"],
    "Freedom of Movement": ["freeMovement"],
    "Freedom of movement": ["freeMovement"],
    "Visa on arrival": ["visaOnArrival"],
    "Free Visa on arrival": ["visaOnArrival"],
    "Entry permit on arrival": ["permitOnArrival"],
    "eVisa": ["eVisa"],
    "eVisa / Visa on arrival": ["visaOnArrival", "eVisa"],
    "Online Visa / Visa on arrival": ["visaOnArrival", "onlineVisa"],
    "Online Visa": ["onlineVisa"],
    "Online Visa required": ["onlineVisa"],
    "e-VOA": ["eVisaOnArrival"],
    "e-VOA / Visa on Arrival": ["visaOnArrival", "eVisaOnArrival"],
    "Free ETA / Visa on arrival": ["visaOnArrival", "eta"],
    "Electronic Travel Authorisation": ["eta"],
    "Electronic Travel Authorization": ["eta"],
    "Electronic Border System": ["electronicBorderSystem"],
    "Visa required": ["visaRequired"],
    "Admission restricted": ["admissionRestricted"],
    "Permit required": ["specialPermit"],
    "Special permit required": ["specialPermit"],
    "Permission required": ["specialPermit"],
    "Entry permit required": ["specialPermit"],
    "Visa regime undefined": ["undefined"],
}

# Rows that stand for several places on the map.
JOINT_ROWS = {
    "Australia and territories": ["AUS", "CCK", "CXR", "NFK"],
    "United Kingdom and Crown dependencies": ["GBR", "GGY", "IMN", "JEY"],
    "Finland": ["FIN", "ALA"],
    "Aruba / Bonaire / Curaçao / Sint Eustatius / Saba": ["ABW", "BES", "CUW"],
}

# Rows that share one place with another row: only their notes are kept.
NOTES_ONLY = {
    "Jan Mayen": "SJM",
    "Ascension Island": "SHN",
    "Tristan da Cunha": "SHN",
}

# Too small for the map data.
NOT_ON_MAP = {"Clipperton Island"}

# Named together in one sentence at the end of the last table.
ANTARCTIC = {
    "ATA": "Antarctic",
    "ATF": "French Southern and Antarctic Lands",
    "BVT": "Bouvet Island",
    "HMD": "Heard Island and McDonald Islands",
}

STAY = re.compile(r"(\d+) (day|week|month)s?")


class Tables(HTMLParser):
    """Collects every table as rows of plain-text cells, without footnotes."""

    def __init__(self):
        super().__init__()
        self.tables, self._open, self._cell, self._skip = [], [], None, 0

    def handle_starttag(self, tag, attrs):
        if tag in ("sup", "style"):
            self._skip += 1
        elif self._skip:
            return
        elif tag == "table":
            self._open.append((len(self.tables), self._cell))
            self.tables.append([])
            self._cell = None
        elif tag == "tr" and self._open:
            self.tables[self._open[-1][0]].append([])
        elif tag in ("td", "th") and self._open:
            self._cell = []
            self.tables[self._open[-1][0]][-1].append(self._cell)
        elif tag in ("li", "br", "p") and self._cell is not None:
            self._cell.append("\n")

    def handle_endtag(self, tag):
        if tag in ("sup", "style"):
            self._skip -= 1
        elif self._skip:
            return
        elif tag == "table" and self._open:
            self._cell = self._open.pop()[1]
        elif tag in ("td", "th"):
            self._cell = None

    def handle_data(self, data):
        if self._cell is not None and not self._skip:
            self._cell.append(data)


def lines(cell):
    text = re.sub(r"[ \t\xa0]+", " ", "".join(cell))
    return [line.strip() for line in text.split("\n") if line.strip()]


def stay(text):
    """'30 days' -> 'P30D'; None when the text says anything more."""
    if text.startswith("Unlimited"):
        return "unlimited"
    match = STAY.fullmatch(text)
    return match and f"P{match[1]}{match[2][0].upper()}"


def visa_tables(tables):
    """The country table and the territory tables.

    The reciprocity table looks similar ("Visa requirement for … nationals to
    visit the country"), so headers must match exactly.
    """
    headers = {
        ("Country", "Visa requirement", "Allowed stay"): True,
        ("Territory", "Conditions of access", "Notes"): False,
    }
    for table in tables:
        header = tuple(" ".join(lines(c)) for c in table[0][:3]) if table else ()
        if header in headers:
            yield headers[header], table[1:]


def options(status, stays):
    types = STATUSES[status]
    parsed = [stay(text) for text in stays]
    if None in parsed:
        sys.exit(f"Unknown length of stay: {stays}")
    if len(parsed) > 1:
        # "14 days / 59 days" follows the order of the page's own status text.
        order = {
            "Visa not required / eVisa": ["visaFree", "eVisa"],
            "eVisa / Visa on arrival": ["eVisa", "visaOnArrival"],
        }[status]
        by_type = dict(zip(order, parsed, strict=True))
    else:
        by_type = dict.fromkeys(types, parsed[0] if parsed else None)
    return [
        {"type": t} | ({"stay": by_type[t]} if by_type[t] else {}) for t in types
    ]


def apply_curated(rules, curated, countries):
    """The page's rules ({code: rule}) with the hand-written ones on them, in
    the order of the file. Stops on a condition without its way in, or a perk
    with an unknown code. Changes [rules] in place."""
    for code, types in curated["options"].items():
        rules[code]["options"] = [{"type": t} for t in types]
    for code, by_type in curated["conditions"].items():
        ways = {option["type"]: option for option in rules[code]["options"]}
        for kind, text in by_type.items():
            if kind not in ways:
                sys.exit(f"{code} has no {kind} to put a condition on")
            ways[kind]["condition"] = text

    known = {p["code"] for p in countries["places"]}
    issuers = known | set(countries["zones"])
    for perk in curated["perks"]:
        if unknown := (set(perk["places"]) - known) | (set(perk["issuers"]) - issuers):
            sys.exit(f"Unknown code in a perk: {unknown}")
    return [rules[code] for code in sorted(rules)] + curated["changes"]


def write_passport(passport, head, requirements, perks):
    """Writes `assets/data/passports/<passport>.json`, one rule a line."""

    def block(items):
        return ",\n".join(
            "    " + json.dumps(item, ensure_ascii=False) for item in items
        )

    out = ROOT / f"assets/data/passports/{passport}.json"
    out.write_text(
        "{\n"
        + "".join(
            f'  "{k}": {json.dumps(v, ensure_ascii=False)},\n' for k, v in head.items()
        )
        + f'  "requirements": [\n{block(requirements)}\n  ],\n'
        + f'  "perks": [\n{block(perks)}\n  ]\n}}\n'
    )
    return out


def main(page, passport, revision, date):
    countries = json.loads((ROOT / "assets/data/countries.json").read_text())
    codes = {n: p["code"] for p in countries["places"] for n in p["names"]}
    curated = json.loads((ROOT / f"tool/data/curated/{passport}.json").read_text())

    parser = Tables()
    parser.feed(Path(page).read_text())
    rules, extra_notes = {}, []
    for has_stay, rows in visa_tables(parser.tables):
        for row in rows:
            cells = [lines(cell) for cell in row]
            if len(cells) < 2:
                if cells and cells[0] and cells[0][0].startswith("Special permits required"):
                    for code, name in ANTARCTIC.items():
                        if name not in cells[0][0]:
                            sys.exit(f"{name} left the Antarctic list")
                        rules[code] = {
                            "code": code,
                            "options": [{"type": "specialPermit"}],
                        }
                continue
            name, status = " / ".join(cells[0]), " / ".join(cells[1])
            stays = cells[2] if has_stay else []
            notes = cells[3] if has_stay else cells[2] if len(cells) > 2 else []
            stays = [part for text in stays for part in text.split(" / ")]
            if not stays and notes and stay(notes[0]):
                stays = notes[:1]
                if STAY.fullmatch(notes[0]):
                    notes = notes[1:]
            if name in NOT_ON_MAP:
                continue
            if name in NOTES_ONLY:
                text = " ".join(notes) or status
                extra_notes.append((NOTES_ONLY[name], f"{name}: {text}"))
                continue
            if status not in STATUSES:
                sys.exit(f"Unknown status for {name}: {status}")
            targets = JOINT_ROWS.get(name) or [codes.get(name)]
            if None in targets:
                sys.exit(f"Unknown place: {name}")
            for code in targets:
                if code in rules:
                    sys.exit(f"Two rows for {code}")
                rules[code] = {"code": code, "options": options(status, stays)}
                if notes:
                    rules[code]["notes"] = notes
    for code, note in extra_notes:
        rules[code].setdefault("notes", []).append(note)

    requirements = apply_curated(rules, curated, countries)
    head = {
        "passport": passport,
        "source": {
            "url": "https://en.wikipedia.org/wiki/Special:PermanentLink/" + revision,
            "date": date,
        },
    }

    out = write_passport(passport, head, requirements, curated["perks"])
    print(f"{len(rules)} places, {len(curated['perks'])} perk rules -> {out}")
    known = {p["code"] for p in countries["places"]}
    print("No data for:", " ".join(sorted(known - set(rules) - {passport})))


if __name__ == "__main__":
    main(*sys.argv[1:])
