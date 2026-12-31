"""Converts one rendered Wikipedia "Visa requirements for … citizens" page.

    python3 -I tool/data/build_passport.py <page.html> <passport code> \
        <revision id> <revision date>

Reads `assets/data/countries.json` (names to codes) and
`tool/data/curated/<passport>.json` (rules written by hand), and writes
`assets/data/passports/<passport>.json`. Stops on anything it does not know:
a status, a place or a length of stay is never guessed.
"""

import copy
import json
import re
import sys
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

# Wikipedia's wording -> our wording, easiest first. Compared without capitals.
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
    "Special permits required": ["specialPermit"],
    "Permission required": ["specialPermit"],
    "Entry permit required": ["specialPermit"],
    "Visa regime undefined": ["undefined"],
    "Undefined": ["undefined"],
    "Visa not required (EASE)": ["visaFree"],
    "Visa Free with Payment": ["visaFree"],
    "Free Visitor's permit on arrival": ["permitOnArrival"],
    "Easy Visitor Permit": ["permitOnArrival"],
    "eVisa/ Visa on arrival": ["visaOnArrival", "eVisa"],
    "ETA / Visa on arrival": ["visaOnArrival", "eta"],
    "Electronic Travel Authorization / Visa on arrival": ["visaOnArrival", "eta"],
    # Needed to fly in, so it counts, although not at a land border.
    "eTA / Visa not required": ["eta"],
    "ETA": ["eta"],
    "ETA required": ["eta"],
    "ETA (Electronic travel authorization)": ["eta"],
    "eVisitor": ["eta"],
    "Electronic Travel Authority": ["eta"],
    "Electronical Travel Authorization": ["eta"],
    "Electronic authorization": ["eta"],
    "Electronic System for Travel Authorization": ["eta"],
    "Visa Waiver Program": ["eta"],
    # Still needed, and not to be had for now: the notes say so.
    "Visa Issuance Suspended": ["visaRequired"],
    "Admission refused": ["admissionRestricted"],
    "Travel restricted by U.S. government/Admission refused for U.S. citizens "
    "with foreign nationality": ["admissionRestricted"],
}
WAYS = {status.lower(): types for status, types in STATUSES.items()}

# Said only of a part of a country, such as its closed cities. The map shows
# whole countries, so these rows are left out.
PART_STATUSES = {
    "access permit required",
    "access restricted",
    "oivr permit required",
    "pap/rap required",
    "pre-registration required",
    "restricted area",
    "special access required",
    "special authorisation required",
    "special authorization required",
    "special permission required",
    "tourist card on arrival",
    "travel permit required",
    "ttp required",
}

# Parts of a country with a way in of their own. Left out as well.
PARTS = {
    "Brest and Grodno",
    "Closed cities of Turkmenistan",
    "Crimea",
    "Hainan",
    "Iraqi Kurdistan",
    "Jeju Special Autonomous Province",
    "Kish Island",
    "Maldives outside Malé",
    "Margarita Island",
    "Misiones Isla Apipé and Isla del Medio",
    "Mount Athos",
    "North Korea outside Pyongyang",
    "Phú Quốc",
    "Sabah and Sarawak",
}

# Rows that stand for several places on the map. A row of its own wins.
JOINT_ROWS = {
    "Australia and territories": ["AUS", "CCK", "CXR", "NFK"],
    "United Kingdom and Crown dependencies": ["GBR", "GGY", "IMN", "JEY"],
    "Finland": ["FIN", "ALA"],
    "Aruba / Bonaire / Curaçao / Sint Eustatius / Saba": ["ABW", "BES", "CUW"],
    "Netherlands Caribbean Netherlands": ["BES"],
    "Caribbean Netherlands (Bonaire, St. Eustatius and Saba)": ["BES"],
    "Denmark and territories": ["DNK", "FRO", "GRL"],
    "France and territories": [
        "FRA", "BLM", "GLP", "GUF", "MAF", "MTQ", "MYT", "NCL", "PYF", "REU", "SPM", "WLF",
    ],
    "French West Indies": ["BLM", "GLP", "MAF", "MTQ"],
    "France French West Indies": ["BLM", "GLP", "MAF", "MTQ"],
    "French West Indies (Martinique, Guadeloupe, Saint Martin and Saint Barthélemy)": [
        "BLM", "GLP", "MAF", "MTQ",
    ],
    "United States and territories": ["USA"],
    "United States United States Minor Outlying Islands": ["UMI"],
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

STAY = re.compile(r"(\d+) (day|week|month|year)s?", re.IGNORECASE)


class Tables(HTMLParser):
    """Collects every table as rows of plain-text cells, without footnotes. A
    cell that spans several rows is in each of them."""

    def __init__(self):
        super().__init__()
        self.tables, self._open, self._cell, self._skip = [], [], None, 0
        # Table -> {column: (rows it still reaches into, cell)}.
        self._spans, self._new = {}, set()

    def _reach(self, new=True):
        """Puts the cells from rows above into the row, where it is their
        turn."""
        table = self._open[-1][0]
        row, spans = self.tables[table][-1], self._spans.get(table, {})
        if new:
            self._new = set(spans)
        while len(row) in spans and len(row) in self._new:
            column = len(row)
            left, cell = spans[column]
            row.append(cell)
            self._new.discard(column)
            if left > 1:
                spans[column] = (left - 1, cell)
            else:
                del spans[column]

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
            self._reach()
        elif tag in ("td", "th") and self._open:
            table, self._cell = self._open[-1][0], []
            row = self.tables[table][-1]
            if (span := int(dict(attrs).get("rowspan") or 1)) > 1:
                self._spans.setdefault(table, {})[len(row)] = (span - 1, self._cell)
            row.append(self._cell)
            self._reach(new=False)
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
    if text.startswith(("Unlimited", "Indefinitely")):
        return "unlimited"
    match = STAY.fullmatch(text.removeprefix("up to "))
    return match and f"P{match[1]}{match[2][0].upper()}"


def days(text):
    """Roughly how many days a stay such as "3 months" is, to compare it."""
    match = STAY.fullmatch(text)
    if not match:
        sys.exit(f"Cannot compare this stay: {text}")
    return int(match[1]) * {"d": 1, "w": 7, "m": 30, "y": 365}[match[2][0].lower()]


def visa_tables(tables):
    """The country table and the territory tables.

    The reciprocity table looks similar ("Visa requirement for … nationals to
    visit the country"), so headers must match exactly.
    """
    names = {"Country", "Country / Region", "Countries", "Territory", "Visitor to"}
    ways = {"Visa requirement", "Entry requirement", "Conditions of access"}
    has_stay = {"Allowed stay": True, "Stay duration": True, "Notes": False}
    for table in tables:
        header = [" ".join(lines(c)) for c in table[0][:3]] if table else []
        match header:
            case [name, way, third] if name in names and way in ways and third in has_stay:
                yield has_stay[third], table[1:]


def place_of(name, codes):
    """The name to look a row up by: some pages put the country before it."""
    known = (codes, JOINT_ROWS, NOTES_ONLY, NOT_ON_MAP, PARTS)
    for text in (name, *(name.split(by, 1)[-1] for by in (" - ", " / "))):
        if any(text in names for names in known):
            return text
    return name


def stay_and_notes(has_stay, cells, notes):
    """How long, and the notes. What a cell says about more than the time
    becomes a note. A stay that is only in the notes is taken from there."""
    if has_stay and cells:
        first, *rest = cells
        stays = [] if first == "N/A" else first.split(" / ")
        for text in rest:
            if all(stay(part) for part in text.split(" / ")):
                stays += text.split(" / ")
            else:
                notes = [text, *notes]
        if len(stays) == 1 and (within := re.fullmatch(r"(.+) within .+", stays[0])):
            notes = [stays[0], *notes]
            stays = [within[1]]
        return stays, notes
    if notes and (match := re.match(r"[^;.]+", notes[0])) and stay(match[0]):
        return [match[0]], notes if match[0] != notes[0] or notes[0][0] == "U" else notes[1:]
    return [], notes


def options(status, stays):
    types = WAYS[status.lower()]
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
    known = {p["code"] for p in countries["places"]}
    for rule in curated.get("rows", []):
        if rule["code"] in rules or rule["code"] not in known:
            sys.exit(f"{rule['code']} is unknown, or the page has a row for it now")
        rules[rule["code"]] = copy.deepcopy(rule)
    for code, types in curated["options"].items():
        # A type, or a type with its stay: {"type": "visaFree", "stay": "P90D"}.
        rules[code]["options"] = [
            {"type": t} if isinstance(t, str) else dict(t) for t in types
        ]
    for code, by_type in curated["conditions"].items():
        ways = {option["type"]: option for option in rules[code]["options"]}
        for kind, text in by_type.items():
            if kind not in ways:
                sys.exit(f"{code} has no {kind} to put a condition on")
            ways[kind]["condition"] = text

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
    rules, extra_notes, shared = {}, [], set()
    for has_stay, rows in visa_tables(parser.tables):
        for row in rows:
            cells = [lines(cell) for cell in row]
            antarctic = next(
                (c[0] for c in cells if c and c[0].startswith("Special permits required for Bouvet")),
                None,
            )
            if antarctic:
                for code, name in ANTARCTIC.items():
                    if name not in antarctic:
                        sys.exit(f"{name} left the Antarctic list")
                    rules[code] = {"code": code, "options": [{"type": "specialPermit"}]}
                continue
            if len(cells) < 2:
                continue
            name, status = " / ".join(cells[0]), " / ".join(cells[1])
            place = place_of(name, codes)
            last = cells[3:4] if has_stay else cells[2:3]
            stays, notes = stay_and_notes(has_stay, cells[2] if has_stay else [], sum(last, []))
            if place in NOT_ON_MAP or place in PARTS or status.lower() in PART_STATUSES:
                continue
            if place in NOTES_ONLY:
                text = " ".join(notes) or status
                extra_notes.append((NOTES_ONLY[place], f"{place}: {text}"))
                continue
            if status in ("", "—N/a") and notes and notes[0].startswith("Undefined visa regime"):
                status = "Undefined"
            if stays and stays[0].startswith("Freedom of movement"):
                status, stays = "Freedom of movement", ["Unlimited"]
            if status.lower() not in WAYS:
                sys.exit(f"Unknown status for {name}: {status}")
            if len(WAYS[status.lower()]) == 1 and len(stays) > 1:
                # One way in with two stays: count on the shorter one.
                notes = [" / ".join(stays), *notes]
                stays = [min(stays, key=days)]
            targets = JOINT_ROWS.get(place) or [codes.get(place)]
            if None in targets:
                sys.exit(f"Unknown place: {name}")
            for code in targets:
                if code in rules:
                    if len(targets) > 1 and code != targets[0]:
                        continue
                    if code not in shared:
                        sys.exit(f"Two rows for {code}")
                    shared.discard(code)
                elif len(targets) > 1:
                    shared.add(code)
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
