"""Tests of sync_passports.py, without the network or a model.

    python3 -I -m unittest discover -s tool/data -p "test_*.py"
"""

import importlib.util
import json
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest import mock

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("sync_passports", HERE / "sync_passports.py")
sync = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sync)

INDIA = "Visa requirements for Indian citizens"


def api(revisions, normalized=(), redirects=()):
    """A fake MediaWiki answer: {title: revision id}."""

    def fetch(url, params):
        assert url == sync.API
        pages = [
            {"title": t, "revisions": [{"revid": r, "timestamp": "2027-01-04T09:30:00Z"}]}
            for t, r in revisions.items()
        ]
        query = {"pages": pages, "normalized": list(normalized), "redirects": list(redirects)}
        fetch.calls.append(params["titles"].split("|"))
        return json.dumps({"query": query})

    fetch.calls = []
    return fetch


class Revisions(unittest.TestCase):
    def setUp(self):
        # Only India, whatever other passports have rules.
        root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, root)
        shutil.copytree(sync.PASSPORTS, root / "passports")
        (root / "tool/data").mkdir(parents=True)
        (root / "tool/data/sources.json").write_text(json.dumps({"IND": INDIA}))
        (root / "passports/index.json").write_text('{"passports": ["IND"]}')
        for name, value in (("ROOT", root), ("PASSPORTS", root / "passports")):
            patch = mock.patch.object(sync, name, value)
            patch.start()
            self.addCleanup(patch.stop)

    def test_follows_normalised_titles_and_redirects(self):
        fetch = api(
            {"Visa requirements for Indian nationals": 5},
            normalized=[{"from": "visa requirements for Indian citizens", "to": INDIA}],
            redirects=[{"from": INDIA, "to": "Visa requirements for Indian nationals"}],
        )
        found = sync.latest_revisions(["visa requirements for Indian citizens"], fetch)
        self.assertEqual(found, {"visa requirements for Indian citizens": ("5", "2027-01-04")})

    def test_asks_for_fifty_titles_at_a_time(self):
        titles = [f"Page {n}" for n in range(51)]
        fetch = api({t: 1 for t in titles})
        sync.latest_revisions(titles, fetch)
        self.assertEqual([len(c) for c in fetch.calls], [50, 1])

    def test_stops_on_a_missing_page(self):
        with self.assertRaises(SystemExit):
            sync.latest_revisions(["Nowhere"], api({}))

    def test_nothing_to_do_when_the_revision_is_the_stored_one(self):
        stored = sync.stored_revision("IND")
        self.assertEqual(sync.changes(fetch=api({INDIA: int(stored)})), [])

    def test_a_new_revision_is_rebuilt(self):
        stored = sync.stored_revision("IND")
        self.assertEqual(
            sync.changes(fetch=api({INDIA: 2})),
            [("IND", INDIA, stored, "2", "2027-01-04")],
        )

    def test_force_rebuilds_an_unchanged_page(self):
        stored = sync.stored_revision("IND")
        self.assertEqual(len(sync.changes(force=True, fetch=api({INDIA: int(stored)}))), 1)


def data(*requirements):
    return {"requirements": list(requirements)}


class Compare(unittest.TestCase):
    def test_finds_new_ways_in_notes_and_places(self):
        old = data(
            {"code": "AGO", "options": [{"type": "visaRequired"}]},
            {"code": "THA", "options": [{"type": "visaFree", "stay": "P60D"}], "notes": ["Old note."]},
            {"code": "KEN", "options": [{"type": "eta"}]},
        )
        new = data(
            {"code": "AGO", "options": [{"type": "visaFree", "stay": "P30D"}]},
            {"code": "THA", "options": [{"type": "visaFree", "stay": "P60D"}], "notes": ["New note."]},
            {"code": "KEN", "options": [{"type": "eta"}]},
            {"code": "XSL", "options": [{"type": "visaOnArrival"}]},
        )
        self.assertEqual(
            sync.compare(old, new),
            {
                ("AGO", None): {"ways": ("visaRequired", "visaFree P30D"), "added": [], "removed": []},
                ("THA", None): {"ways": None, "added": ["New note."], "removed": ["Old note."]},
                ("XSL", None): {"ways": (None, "visaOnArrival"), "added": [], "removed": []},
            },
        )

    def test_names_the_hand_written_rules_of_a_place(self):
        curated = json.loads((HERE / "curated/IND.json").read_text())
        self.assertEqual(sync.curated_for(curated, "AGO"), ["condition on visaFree"])
        self.assertIn("announced change", sync.curated_for(curated, "MYS"))
        self.assertEqual(sync.curated_for(curated, "ZZZ"), [])


COUNTRIES = json.loads((HERE.parents[1] / "assets/data/countries.json").read_text())
NOTES = [
    "Visa not required for holders of a valid US or UK visa.",
    "Visa on arrival for residents of the Schengen Area, for 30 days.",
]


def perk(issuers, quote, **more):
    return {"issuers": issuers, "accepts": ["singleVisa"], "type": "visaFree",
            "stay_days": None, "condition": None, "quote": quote} | more


class Drafts(unittest.TestCase):
    def test_maps_names_to_codes_and_zones(self):
        answer = {"perks": [
            perk(["US", "UK"], "holders of a valid US or UK visa"),
            perk(["Schengen Area"], "residents of the Schengen Area", type="visaOnArrival",
                 accepts=["temporaryPermit"], stay_days=30, condition="Only at the airport."),
        ]}
        kept, problems = sync.drafts(answer, NOTES, COUNTRIES)
        self.assertEqual(problems, [])
        self.assertEqual([k["perk"] for k in kept], [
            {"issuers": ["USA", "GBR"], "accepts": ["singleVisa"], "type": "visaFree"},
            {"issuers": ["schengen"], "accepts": ["temporaryPermit"], "type": "visaOnArrival",
             "stay": "P30D", "condition": {"en": "Only at the airport."}},
        ])

    def test_drops_a_rule_whose_quote_is_not_in_the_notes(self):
        kept, problems = sync.drafts({"perks": [perk(["Canada"], "holders of a Canadian visa")]}, NOTES, COUNTRIES)
        self.assertEqual(kept, [])
        self.assertIn("quote not in the notes", problems[0])

    def test_drops_a_rule_with_an_unknown_issuer(self):
        kept, problems = sync.drafts({"perks": [perk(["Narnia"], "valid US or UK visa")]}, NOTES, COUNTRIES)
        self.assertEqual(kept, [])
        self.assertIn("unknown issuer", problems[0])


class Build(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp())
        shutil.copy(sync.PASSPORTS / "IND.json", self.tmp / "IND.json")
        self.real, sync.PASSPORTS = sync.PASSPORTS, self.tmp
        self.old = json.loads((self.tmp / "IND.json").read_text())

    def tearDown(self):
        sync.PASSPORTS = self.real
        shutil.rmtree(self.tmp)

    def page(self, url, params):
        self.asked = params
        return "<html></html>"

    def test_keeps_the_old_file_when_the_converter_stops(self):
        def run(command, **_):
            (self.tmp / "IND.json").write_text("{half written")
            return subprocess.CompletedProcess(command, 1, "", "Unknown status for Chad: Visa maybe\n")

        old, new, error = sync.build("IND", INDIA, "2", "2027-01-04", run=run, fetch=self.page)
        self.assertEqual(error, "Unknown status for Chad: Visa maybe")
        self.assertIsNone(new)
        self.assertEqual(json.loads((self.tmp / "IND.json").read_text()), self.old)
        self.assertEqual(self.asked, {"title": INDIA.replace(" ", "_"), "oldid": "2"})

    def test_passes_the_revision_and_its_date_to_the_converter(self):
        def run(command, **_):
            self.assertEqual(command[-3:], ["IND", "2", "2027-01-04"])
            changed = self.old | {"source": {"url": "https://en.wikipedia.org/wiki/Special:PermanentLink/2", "date": "2027-01-04"}}
            (self.tmp / "IND.json").write_text(json.dumps(changed))
            return subprocess.CompletedProcess(command, 0, "", "")

        old, new, error = sync.build("IND", INDIA, "2", "2027-01-04", run=run, fetch=self.page)
        self.assertIsNone(error)
        self.assertEqual(new["source"]["date"], "2027-01-04")


class Report(unittest.TestCase):
    old = data({"code": "ALB", "options": [{"type": "eVisa", "stay": "P90D"}], "notes": ["Old."]})
    new = data({"code": "ALB", "options": [{"type": "eVisa", "stay": "P90D"}], "notes": NOTES})

    def test_says_why_the_data_was_kept(self):
        text = "\n".join(sync.report("IND", INDIA, "1", "2", self.old, None, "Unknown place: Narnia"))
        self.assertIn("The converter stopped", text)
        self.assertIn("Unknown place: Narnia", text)
        self.assertIn("diff=2&oldid=1", text)

    def test_lists_changed_notes_curated_rules_and_drafts(self):
        def ask(model, place, notes):
            self.assertEqual((model, place, notes), ("qwen", "Albania", NOTES))
            return {"perks": [perk(["US", "UK"], "holders of a valid US or UK visa"),
                              perk(["US"], "invented words")]}

        text = "\n".join(sync.report("IND", INDIA, "1", "2", self.old, self.new, None, "qwen", ask))
        self.assertIn("**Albania** (`ALB`): notes changed", text)
        self.assertIn("added: Visa not required for holders of a valid US or UK visa.", text)
        self.assertIn("`ALB`: 3 perks", text)
        self.assertIn('{"places": ["ALB"], "issuers": ["USA", "GBR"]', text)
        self.assertIn("dropped draft: quote not in the notes: 'invented words'", text)

    def test_a_model_that_is_down_does_not_stop_the_report(self):
        def ask(*_):
            raise OSError("connection refused")

        text = "\n".join(sync.report("IND", INDIA, "1", "2", self.old, self.new, None, "qwen", ask))
        self.assertIn("model: no draft (connection refused)", text)


if __name__ == "__main__":
    unittest.main()
