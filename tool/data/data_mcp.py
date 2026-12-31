"""An MCP server that lets an AI assistant read and change Visado's visa rules.

    python3 -I tool/data/data_mcp.py

It speaks the Model Context Protocol over stdin and stdout, so Claude Code,
Claude Desktop or any other MCP client can start it (`.mcp.json` at the root
of the repo does that for Claude Code). Standard library only, like the other
scripts here.

What it changes are the hand-written rules in `tool/data/curated/` (announced
changes with a date, and what a way in asks for besides the passport), and the
passport files in `assets/data/passports/` that the app ships, which it
rewrites from them at once. The rules from Wikipedia's tables stay as they are:
the weekly sync owns those. Nothing leaves the working tree; a person commits
and opens the pull request, so the usual checks run on every change.

The documents in the app are not here: they never leave the phone.
"""

import copy
import importlib.util
import json
import re
import sys
from datetime import date
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]

_spec = importlib.util.spec_from_file_location("build_passport", HERE / "build_passport.py")
build = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(build)

PROTOCOL = "2025-06-18"
NAME = "visado-data"

# Every way in that the app knows (`AccessType` in the app).
TYPES = sorted({t for types in build.STATUSES.values() for t in types})
STAY = re.compile(r"P\d+[DWMY]|unlimited")
# The languages of the app; every condition is written in each of them.
LANGUAGES = ("en", "es")


class Refused(Exception):
    """A call that would make the data wrong. Its text says why."""


# ---------------------------------------------------------------------------
# Files


def _countries():
    return json.loads((ROOT / "assets/data/countries.json").read_text())


def _passports():
    return json.loads((ROOT / "assets/data/passports/index.json").read_text())["passports"]


def _passport(code):
    code = str(code).upper()
    if code not in _passports():
        raise Refused(f"No rules for the passport {code}. These have rules: {', '.join(_passports())}.")
    return code


def _read_curated(passport):
    return json.loads((ROOT / f"tool/data/curated/{passport}.json").read_text())


def _write_curated(passport, curated):
    """Writes [curated] as the file is written by hand: one entry a line."""
    parts = []
    for key, value in curated.items():
        if isinstance(value, dict):
            inner = ",\n".join(
                f"    {json.dumps(k, ensure_ascii=False)}: {json.dumps(v, ensure_ascii=False)}"
                for k, v in value.items()
            )
            parts.append(f'  "{key}": {{\n{inner}\n  }}' if value else f'  "{key}": {{}}')
        else:
            inner = ",\n".join(f"    {json.dumps(v, ensure_ascii=False)}" for v in value)
            parts.append(f'  "{key}": [\n{inner}\n  ]' if value else f'  "{key}": []')
    (ROOT / f"tool/data/curated/{passport}.json").write_text("{\n" + ",\n".join(parts) + "\n}\n")


def _read_built(passport):
    return json.loads((ROOT / f"assets/data/passports/{passport}.json").read_text())


def rebuild(passport, curated):
    """Puts [curated] on the rules from Wikipedia that the passport's file
    holds, without reading Wikipedia again, and writes both files. Nothing is
    written when the result does not fit together."""
    built = _read_built(passport)
    rules = {}
    for rule in built["requirements"]:
        if "from" in rule:
            continue  # A change written by hand: it comes back from [curated].
        if any(row["code"] == rule["code"] for row in curated.get("rows", [])):
            continue  # So does a whole rule written by hand.
        rule = copy.deepcopy(rule)
        for option in rule["options"]:
            # Conditions only ever come from the hand-written file.
            option.pop("condition", None)
        rules[rule["code"]] = rule
    try:
        requirements = build.apply_curated(rules, curated, _countries())
    except SystemExit as stop:
        raise Refused(str(stop)) from None
    head = {k: v for k, v in built.items() if k not in ("requirements", "perks")}
    _write_curated(passport, curated)
    build.write_passport(passport, head, requirements, curated["perks"])


# ---------------------------------------------------------------------------
# Checks


def _place(name):
    """The code of a place, from its code or any of its names."""
    wanted = str(name).strip().casefold()
    for place in _countries()["places"]:
        if place["code"].casefold() == wanted or wanted in (n.casefold() for n in place["names"]):
            return place["code"]
    raise Refused(f"No place is called {name}. Use its three-letter code, such as MEX.")


def _day(text):
    try:
        return date.fromisoformat(str(text)).isoformat()
    except ValueError:
        raise Refused(f"{text} is not a day written as YYYY-MM-DD.") from None


def _options(options):
    if not isinstance(options, list) or not options:
        raise Refused("Give at least one way in, such as [{\"type\": \"visaRequired\"}].")
    checked = []
    for option in options:
        if not isinstance(option, dict) or set(option) - {"type", "stay"}:
            raise Refused(f"A way in has a type and maybe a stay, not {option}.")
        if option.get("type") not in TYPES:
            raise Refused(f"Unknown type {option.get('type')}. Known: {', '.join(TYPES)}.")
        if "stay" in option and not STAY.fullmatch(str(option["stay"])):
            raise Refused(f"A stay is written like P30D, P3M or unlimited, not {option['stay']}.")
        checked.append({k: option[k] for k in ("type", "stay") if k in option})
    return checked


def _texts(arguments):
    texts = {}
    for language in LANGUAGES:
        text = str(arguments.get(language, "")).strip()
        if not text:
            raise Refused(f"Write the condition in every language of the app: {', '.join(LANGUAGES)}.")
        texts[language] = text
    return texts


# ---------------------------------------------------------------------------
# Tools


def list_passports(_):
    out = []
    for code in _passports():
        built = _read_built(code)
        out.append(
            {
                "passport": code,
                "source": built["source"],
                "places": sum("from" not in r for r in built["requirements"]),
                "changes": [r for r in built["requirements"] if "from" in r],
            }
        )
    return out


def get_rules(arguments):
    passport = _passport(arguments.get("passport"))
    code = _place(arguments.get("place"))
    rules = [r for r in _read_built(passport)["requirements"] if r["code"] == code]
    if not rules:
        raise Refused(f"The {passport} passport has no rule for {code}.")
    return {"passport": passport, "place": code, "rules": rules}


def get_curated(arguments):
    passport = _passport(arguments.get("passport"))
    return _read_curated(passport)


def add_change(arguments):
    passport = _passport(arguments.get("passport"))
    code = _place(arguments.get("place"))
    day = _day(arguments.get("from"))
    note = str(arguments.get("note", "")).strip()
    if not note:
        raise Refused("Say in a note what changes and where it was announced.")
    curated = _read_curated(passport)
    if any(c["code"] == code and c["from"] == day for c in curated["changes"]):
        raise Refused(f"{code} already changes on {day}. Remove that change first.")
    curated["changes"].append(
        {"code": code, "from": day, "options": _options(arguments.get("options")), "notes": [note]}
    )
    curated["changes"].sort(key=lambda c: (c["from"], c["code"]))
    rebuild(passport, curated)
    return {"added": curated["changes"]}


def remove_change(arguments):
    passport = _passport(arguments.get("passport"))
    code = _place(arguments.get("place"))
    day = _day(arguments.get("from"))
    curated = _read_curated(passport)
    kept = [c for c in curated["changes"] if not (c["code"] == code and c["from"] == day)]
    if len(kept) == len(curated["changes"]):
        raise Refused(f"{code} has no change on {day}.")
    curated["changes"] = kept
    rebuild(passport, curated)
    return {"changes": kept}


def set_condition(arguments):
    passport = _passport(arguments.get("passport"))
    code = _place(arguments.get("place"))
    kind = arguments.get("type")
    if kind not in TYPES:
        raise Refused(f"Unknown type {kind}. Known: {', '.join(TYPES)}.")
    curated = _read_curated(passport)
    curated["conditions"].setdefault(code, {})[kind] = _texts(arguments)
    curated["conditions"] = dict(sorted(curated["conditions"].items()))
    rebuild(passport, curated)
    return {"place": code, "conditions": curated["conditions"][code]}


def remove_condition(arguments):
    passport = _passport(arguments.get("passport"))
    code = _place(arguments.get("place"))
    kind = arguments.get("type")
    curated = _read_curated(passport)
    if kind not in curated["conditions"].get(code, {}):
        raise Refused(f"{code} has no condition on {kind}.")
    del curated["conditions"][code][kind]
    if not curated["conditions"][code]:
        del curated["conditions"][code]
    rebuild(passport, curated)
    return {"place": code, "conditions": curated["conditions"].get(code, {})}


_PASSPORT = {"type": "string", "description": "Three-letter code of the passport, such as IND."}
_PLACE = {"type": "string", "description": "Three-letter code or English name of the place, such as MYS or Malaysia."}
_TYPE = {"type": "string", "enum": TYPES, "description": "The way in."}
_DAY = {"type": "string", "description": "First day of the new rule, YYYY-MM-DD."}


def _schema(properties, required):
    return {"type": "object", "properties": properties, "required": required, "additionalProperties": False}


TOOLS = {
    "list_passports": (
        list_passports,
        "Lists the passports Visado has visa rules for, where the rules come from and the "
        "changes with a date that are written by hand.",
        _schema({}, []),
    ),
    "get_rules": (
        get_rules,
        "Shows how a passport gets into one place: the ways in, how long a stay may be, the "
        "conditions and Wikipedia's notes, and any change with a date.",
        _schema({"passport": _PASSPORT, "place": _PLACE}, ["passport", "place"]),
    ),
    "get_curated": (
        get_curated,
        "Shows the rules written by hand for a passport: overrides, conditions, changes with a "
        "date and what other visas and permits unlock.",
        _schema({"passport": _PASSPORT}, ["passport"]),
    ),
    "add_change": (
        add_change,
        "Adds an announced change: from a day on, the place takes these ways in instead. The "
        "app shows it on the timeline and the map of later days. Only for a change that is "
        "announced by the place's government; say where in the note.",
        _schema(
            {
                "passport": _PASSPORT,
                "place": _PLACE,
                "from": _DAY,
                "options": {
                    "type": "array",
                    "items": _schema(
                        {"type": _TYPE, "stay": {"type": "string", "description": "Longest stay: P30D, P3M, P1Y or unlimited."}},
                        ["type"],
                    ),
                },
                "note": {"type": "string", "description": "What changes, and the source."},
            },
            ["passport", "place", "from", "options", "note"],
        ),
    ),
    "remove_change": (
        remove_change,
        "Removes a change with a date, for example one that was called off.",
        _schema({"passport": _PASSPORT, "place": _PLACE, "from": _DAY}, ["passport", "place", "from"]),
    ),
    "set_condition": (
        set_condition,
        "Says what a way in asks for besides the passport, such as a return ticket, in each "
        "language of the app. The place must already have that way in.",
        _schema(
            {
                "passport": _PASSPORT,
                "place": _PLACE,
                "type": _TYPE,
                "en": {"type": "string", "description": "In English, one or two short sentences."},
                "es": {"type": "string", "description": "The same in Spanish."},
            },
            ["passport", "place", "type", "en", "es"],
        ),
    ),
    "remove_condition": (
        remove_condition,
        "Removes what a way in asks for besides the passport.",
        _schema({"passport": _PASSPORT, "place": _PLACE, "type": _TYPE}, ["passport", "place", "type"]),
    ),
}


# ---------------------------------------------------------------------------
# The protocol: JSON-RPC 2.0, one message a line.


def handle(message):
    """The answer to one message, or None for a notification."""
    method, ident = message.get("method"), message.get("id")
    if ident is None:
        return None

    def answer(result):
        return {"jsonrpc": "2.0", "id": ident, "result": result}

    match method:
        case "initialize":
            asked = message.get("params", {}).get("protocolVersion", PROTOCOL)
            return answer(
                {
                    "protocolVersion": asked,
                    "capabilities": {"tools": {}},
                    "serverInfo": {"name": NAME, "version": "1.0.0"},
                    "instructions": "Visa rules of the Visado app. Read before you change; every change "
                    "rewrites the passport's file in assets/data/passports, for a person to commit.",
                }
            )
        case "ping":
            return answer({})
        case "tools/list":
            return answer(
                {
                    "tools": [
                        {"name": name, "description": text, "inputSchema": schema}
                        for name, (_, text, schema) in TOOLS.items()
                    ]
                }
            )
        case "tools/call":
            params = message.get("params", {})
            tool = TOOLS.get(params.get("name"))
            if tool is None:
                return {"jsonrpc": "2.0", "id": ident, "error": {"code": -32602, "message": f"Unknown tool {params.get('name')}"}}
            try:
                result = tool[0](params.get("arguments") or {})
            except Refused as why:
                return answer({"content": [{"type": "text", "text": str(why)}], "isError": True})
            text = json.dumps(result, ensure_ascii=False, indent=1)
            return answer({"content": [{"type": "text", "text": text}], "isError": False})
        case _:
            return {"jsonrpc": "2.0", "id": ident, "error": {"code": -32601, "message": f"Unknown method {method}"}}


def serve(lines=sys.stdin, out=sys.stdout):
    for line in lines:
        if not line.strip():
            continue
        try:
            message = json.loads(line)
        except json.JSONDecodeError:
            reply = {"jsonrpc": "2.0", "id": None, "error": {"code": -32700, "message": "Not JSON"}}
        else:
            reply = handle(message) if isinstance(message, dict) else None
        if reply is not None:
            out.write(json.dumps(reply, ensure_ascii=False) + "\n")
            out.flush()


if __name__ == "__main__":
    serve()
