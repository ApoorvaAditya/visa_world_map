"""Weekly check of the Wikipedia pages behind `assets/data/passports/`.

    python3 -I tool/data/sync_passports.py check [--force]
    python3 -I tool/data/sync_passports.py update --report <file> [--model <name>] [--force]

`check` asks the MediaWiki API for the latest revision of each page in
`tool/data/sources.json` (50 titles per request) and compares it with the
revision in the passport file's `source.url`. It prints `changed=true` or
`changed=false` (also into `$GITHUB_OUTPUT` when that is set).

`update` downloads each changed page at its new revision and runs
`build_passport.py` on it, exactly as a person would. When the converter stops
on something it does not know, the old file is put back and the report says
why: nothing is guessed. The report lists what changed per place, links to
Wikipedia's diff, and names the hand-written rules in
`tool/data/curated/<passport>.json` that sit on a place whose notes changed.

With `--model`, a small local model (served by Ollama) reads the changed notes
and drafts perks in the curated format. Every draft quotes the words it came
from; a draft whose quote is not in the notes, or that names an unknown
country, is dropped. Drafts only go into the report, never into the data.

Python standard library only, like the other scripts here.
"""

import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PASSPORTS = ROOT / "assets/data/passports"
API = "https://en.wikipedia.org/w/api.php"
PAGE = "https://en.wikipedia.org/w/index.php"
# Wikimedia asks for a User-Agent that says what the client is.
USER_AGENT = "VisaWorldMapDataSync/1.0 (weekly check of visa requirement tables)"
OLLAMA = os.environ.get("OLLAMA_URL", "http://127.0.0.1:11434")
REVISION = re.compile(r"/Special:PermanentLink/(\d+)$")


def get(url, params, retries=4):
    request = urllib.request.Request(
        f"{url}?{urllib.parse.urlencode(params)}", headers={"User-Agent": USER_AGENT}
    )
    for attempt in range(retries):
        try:
            with urllib.request.urlopen(request, timeout=60) as response:
                return response.read().decode()
        except OSError:
            if attempt == retries - 1:
                raise
            time.sleep(2 ** attempt * 2)
    raise AssertionError("unreachable")


def latest_revisions(titles, fetch=get):
    """{title: (revision id, 'YYYY-MM-DD')}, following redirects."""
    found = {}
    for start in range(0, len(titles), 50):
        batch = titles[start : start + 50]
        data = json.loads(
            fetch(
                API,
                {
                    "action": "query",
                    "prop": "revisions",
                    "rvprop": "ids|timestamp",
                    "redirects": "1",
                    "titles": "|".join(batch),
                    "format": "json",
                    "formatversion": "2",
                    "maxlag": "5",
                },
            )
        )
        if "error" in data:
            sys.exit(f"MediaWiki API: {data['error']}")
        query = data["query"]
        final = {title: title for title in batch}
        for step in query.get("normalized", []) + query.get("redirects", []):
            for title, now in final.items():
                if now == step["from"]:
                    final[title] = step["to"]
        pages = {page["title"]: page for page in query["pages"]}
        for title in batch:
            page = pages.get(final[title], {})
            if page.get("missing") or not page.get("revisions"):
                sys.exit(f"No Wikipedia page: {title}")
            revision = page["revisions"][0]
            found[title] = (str(revision["revid"]), revision["timestamp"][:10])
    return found


def stored_revision(passport):
    data = json.loads((PASSPORTS / f"{passport}.json").read_text())
    match = REVISION.search(data["source"]["url"])
    if not match:
        sys.exit(f"{passport}: source.url is not a permanent link")
    return match[1]


def changes(force=False, fetch=get):
    """[(passport, title, old revision, new revision, new date)] to rebuild."""
    index = json.loads((PASSPORTS / "index.json").read_text())["passports"]
    sources = json.loads((ROOT / "tool/data/sources.json").read_text())
    if missing := sorted(set(index) - set(sources)):
        sys.exit(f"No Wikipedia page in tool/data/sources.json for: {missing}")
    latest = latest_revisions([sources[p] for p in index], fetch)
    out = []
    for passport in index:
        title = sources[passport]
        old, (new, date) = stored_revision(passport), latest[title]
        if force or new != old:
            out.append((passport, title, old, new, date))
    return out


def by_place(data):
    """Requirements keyed by place and start date (curated changes have one)."""
    return {(r["code"], r.get("from")): r for r in data["requirements"]}


def ways(requirement):
    return ", ".join(
        o["type"] + (f" {o['stay']}" if "stay" in o else "") for o in requirement["options"]
    )


def compare(old, new):
    """{key: {"ways": (old, new) | None, "added": [...], "removed": [...]}}."""
    before, after = by_place(old), by_place(new)
    out = {}
    for key in sorted(before.keys() | after.keys(), key=lambda k: (k[0], k[1] or "")):
        a, b = before.get(key), after.get(key)
        if a == b:
            continue
        a_notes = (a or {}).get("notes", [])
        b_notes = (b or {}).get("notes", [])
        out[key] = {
            "ways": None if a and b and ways(a) == ways(b) else (a and ways(a), b and ways(b)),
            "added": [n for n in b_notes if n not in a_notes],
            "removed": [n for n in a_notes if n not in b_notes],
        }
    return out


def curated_for(curated, code):
    """The hand-written rules that sit on one place, as short labels."""
    labels = []
    if code in curated.get("options", {}):
        labels.append("options")
    for kind in curated.get("conditions", {}).get(code, {}):
        labels.append(f"condition on {kind}")
    perks = [p for p in curated.get("perks", []) if code in p["places"]]
    if perks:
        labels.append(f"{len(perks)} perk{'s' * (len(perks) > 1)}")
    if any(c["code"] == code for c in curated.get("changes", [])):
        labels.append("announced change")
    return labels


# What the model fills in. Ollama holds the answer to this shape.
DRAFT_SCHEMA = {
    "type": "object",
    "properties": {
        "perks": {
            "type": "array",
            "items": {
                "type": "object",
                "properties": {
                    "issuers": {"type": "array", "items": {"type": "string"}},
                    "accepts": {
                        "type": "array",
                        "items": {
                            "type": "string",
                            "enum": ["singleVisa", "multipleVisa", "temporaryPermit", "permanentPermit"],
                        },
                    },
                    "type": {
                        "type": "string",
                        "enum": ["visaFree", "visaOnArrival", "eVisa", "eta"],
                    },
                    "stay_days": {"type": ["integer", "null"]},
                    "condition": {"type": ["string", "null"]},
                    "quote": {"type": "string"},
                },
                "required": ["issuers", "accepts", "type", "stay_days", "condition", "quote"],
            },
        }
    },
    "required": ["perks"],
}

PROMPT = """You read the notes of one row of a Wikipedia table of visa rules.
List every rule where holding a visa or residence permit of another country
lets the traveller in more easily. Use only what the notes say.
- issuers: the countries or groups that issue that document, as written
  ("United States", "UK", "Schengen", "GCC", "European Union").
- accepts: singleVisa (any valid visa), multipleVisa (only multiple-entry),
  temporaryPermit and permanentPermit (residence permits).
- type: how the traveller then gets in.
- stay_days: the stay the notes give for this rule, or null.
- condition: anything else the rule asks, in one short sentence, or null.
- quote: the exact words of the notes that the rule comes from, copied
  character for character.
Return an empty list when the notes have no such rule."""


def normalise(text):
    return re.sub(r"\s+", " ", text).strip().casefold()


def ask_ollama(model, place, notes):
    body = {
        "model": model,
        "stream": False,
        "format": DRAFT_SCHEMA,
        "options": {"temperature": 0, "num_ctx": 4096},
        "messages": [
            {"role": "system", "content": PROMPT},
            {"role": "user", "content": f"Place: {place}\nNotes:\n" + "\n".join(notes)},
        ],
    }
    request = urllib.request.Request(
        f"{OLLAMA}/api/chat",
        data=json.dumps(body).encode(),
        headers={"Content-Type": "application/json"},
    )
    with urllib.request.urlopen(request, timeout=600) as response:
        return json.loads(json.load(response)["message"]["content"])


ZONES = {
    "schengen": "schengen", "schengen area": "schengen", "schengen country": "schengen",
    "schengen countries": "schengen", "schengen state": "schengen",
    "eu": "eu", "european union": "eu", "eu member state": "eu", "eu country": "eu",
    "gcc": "gcc", "gulf cooperation council": "gcc", "gcc country": "gcc",
}


def drafts(answer, notes, countries):
    """Turns a model answer into curated perks. Returns (perks, problems)."""
    codes = {normalise(n): p["code"] for p in countries["places"] for n in p["names"]}
    codes |= ZONES
    text = normalise(" ".join(notes))
    kept, problems = [], []
    for item in answer.get("perks", []):
        quote = item.get("quote", "")
        if not normalise(quote) or normalise(quote) not in text:
            problems.append(f"quote not in the notes: {quote!r}")
            continue
        issuers = [codes.get(normalise(name)) for name in item["issuers"]]
        if not issuers or None in issuers:
            problems.append(f"unknown issuer in {item['issuers']} ({quote!r})")
            continue
        if not item["accepts"]:
            problems.append(f"no kind of document ({quote!r})")
            continue
        perk = {"issuers": list(dict.fromkeys(issuers)), "accepts": item["accepts"], "type": item["type"]}
        if item.get("stay_days"):
            perk["stay"] = f"P{item['stay_days']}D"
        if item.get("condition"):
            perk["condition"] = {"en": item["condition"]}
        kept.append({"perk": perk, "quote": quote})
    return kept, problems


def build(passport, title, revision, date, run=subprocess.run, fetch=get):
    """Runs the converter on one revision. Returns (old data, new data, error)."""
    path = PASSPORTS / f"{passport}.json"
    before = path.read_text()
    with tempfile.TemporaryDirectory() as tmp:
        page = Path(tmp) / "page.html"
        page.write_text(fetch(PAGE, {"title": title.replace(" ", "_"), "oldid": revision}))
        result = run(
            [sys.executable, "-I", str(ROOT / "tool/data/build_passport.py"), str(page), passport, revision, date],
            capture_output=True,
            text=True,
        )
    if result.returncode != 0:
        path.write_text(before)
        error = (result.stderr or result.stdout).strip().splitlines()
        return json.loads(before), None, error[-1] if error else f"exit {result.returncode}"
    return json.loads(before), json.loads(path.read_text()), None


def report(passport, title, old_rev, new_rev, old, new, error, model=None, ask=ask_ollama):
    """The pull request text for one passport, in Markdown."""
    diff = f"https://en.wikipedia.org/w/index.php?{urllib.parse.urlencode({'diff': new_rev, 'oldid': old_rev})}"
    lines = [f"## {passport}: {title}", "", f"Revision {old_rev} → {new_rev} ([diff on Wikipedia]({diff}))", ""]
    if error:
        return lines + [
            "**The converter stopped, so the old data is kept.**",
            "",
            f"> {error}",
            "",
            "Add the new wording to `tool/data/build_passport.py` or `assets/data/countries.json`, "
            "then run the workflow again with *force*.",
            "",
        ]
    found = compare(old, new)
    if not found:
        return lines + ["The page changed, but nothing that the app reads.", ""]
    curated = json.loads((ROOT / f"tool/data/curated/{passport}.json").read_text())
    countries = json.loads((ROOT / "assets/data/countries.json").read_text())
    names = {p["code"]: p["names"][0] for p in countries["places"]}
    after = by_place(new)
    check = []
    for (code, start), change in found.items():
        label = f"**{names.get(code, code)}** (`{code}`{', from ' + start if start else ''})"
        if change["ways"]:
            was, now = change["ways"]
            lines.append(f"- {label}: {was or 'not listed'} → {now or 'removed'}")
        else:
            lines.append(f"- {label}: notes changed")
        lines += [f"  - added: {n}" for n in change["added"]]
        lines += [f"  - removed: {n}" for n in change["removed"]]
        if (rules := curated_for(curated, code)) and start is None:
            check.append(f"- `{code}`: {', '.join(rules)}")
        if model and change["added"] and (code, start) in after:
            lines += draft_lines(code, names.get(code, code), after[(code, start)]["notes"], countries, model, ask)
    if check:
        lines += ["", "### Hand-written rules to check", "", "Their places changed, so read them against the new notes:", ""] + check
    return lines + [""]


def draft_lines(code, place, notes, countries, model, ask):
    try:
        kept, problems = drafts(ask(model, place, notes), notes, countries)
    except (OSError, ValueError, KeyError) as error:
        return [f"  - model: no draft ({error})"]
    out = []
    for item in kept:
        perk = {"places": [code]} | item["perk"]
        out += [f"  - draft perk, from “{item['quote']}”:", f"    `{json.dumps(perk, ensure_ascii=False)}`"]
    out += [f"  - dropped draft: {problem}" for problem in problems]
    return out


def output(**values):
    text = "".join(f"{key}={value}\n" for key, value in values.items())
    print(text, end="")
    if target := os.environ.get("GITHUB_OUTPUT"):
        with open(target, "a") as file:
            file.write(text)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("command", choices=["check", "update"])
    parser.add_argument("--force", action="store_true", help="rebuild even when unchanged")
    parser.add_argument("--report", help="where to write the Markdown report")
    parser.add_argument("--model", help="Ollama model that drafts perks from changed notes")
    args = parser.parse_args(argv)

    todo = changes(args.force)
    if args.command == "check":
        output(changed=str(bool(todo)).lower(), passports=" ".join(p for p, *_ in todo))
        return
    lines, failed = ["# Visa data: weekly Wikipedia sync", ""], []
    for passport, title, old_rev, new_rev, date in todo:
        old, new, error = build(passport, title, new_rev, date)
        if error:
            failed.append(passport)
        lines += report(passport, title, old_rev, new_rev, old, new, error, args.model)
    lines += [
        "Made by `.github/workflows/visa-data-sync.yml`. Notes are Wikipedia's words; "
        "check a change against the page before merging. Drafts are for "
        "`tool/data/curated/`, written by a small model: copy only what the quote says, "
        "and add the Spanish (`es`) text to a condition.",
    ]
    text = "\n".join(lines) + "\n"
    if len(text) > 60_000:  # GitHub's limit for a pull request's text is 65,536
        text = text[:60_000] + "\n\n… cut here: the full report is in the run's summary.\n"
    if args.report:
        Path(args.report).write_text(text)
        print(text)  # also in the run's log
        if summary := os.environ.get("GITHUB_STEP_SUMMARY"):
            with open(summary, "a") as file:
                file.write("\n".join(lines) + "\n")
    else:
        print(text)
    output(failed=" ".join(failed))


if __name__ == "__main__":
    main()
