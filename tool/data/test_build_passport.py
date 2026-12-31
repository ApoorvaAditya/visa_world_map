"""Tests of build_passport.py, on small pages.

    python3 -I -m unittest discover -s tool/data -p "test_*.py"
"""

import importlib.util
import json
import shutil
import tempfile
import unittest
from pathlib import Path
from unittest import mock

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("build_passport", HERE / "build_passport.py")
build = importlib.util.module_from_spec(spec)
spec.loader.exec_module(build)


def table(*rows, head=("Country", "Visa requirement", "Allowed stay", "Notes")):
    def line(cells, tag):
        return "<tr>" + "".join(f"<{tag}>{cell}</{tag}>" for cell in cells) + "</tr>"

    return f"<table>{line(head, 'th')}{''.join(line(row, 'td') for row in rows)}</table>"


class Build(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        self.addCleanup(shutil.rmtree, self.root)
        for path in ("assets/data/passports", "tool/data/curated"):
            (self.root / path).mkdir(parents=True)
        shutil.copy(build.ROOT / "assets/data/countries.json", self.root / "assets/data")
        patch = mock.patch.object(build, "ROOT", self.root)
        patch.start()
        self.addCleanup(patch.stop)

    def rules(self, page, **curated):
        curated = {"options": {}, "conditions": {}, "changes": [], "perks": [], **curated}
        (self.root / "tool/data/curated/USA.json").write_text(json.dumps(curated))
        (self.root / "page.html").write_text(page)
        with mock.patch("builtins.print"):
            build.main(self.root / "page.html", "USA", "1", "2026-12-30")
        built = json.loads((self.root / "assets/data/passports/USA.json").read_text())
        return {rule["code"]: rule for rule in built["requirements"]}

    def test_reads_a_way_in_with_its_stay(self):
        rules = self.rules(table(("The Bahamas", "Visa Not Required", "8 months", "")))
        self.assertEqual(rules["BHS"]["options"], [{"type": "visaFree", "stay": "P8M"}])

    def test_two_ways_in_have_a_stay_each(self):
        rules = self.rules(table(("Oman", "Visa not required / eVisa", "14 days / 30 days", "")))
        self.assertEqual(
            rules["OMN"]["options"],
            [{"type": "visaFree", "stay": "P14D"}, {"type": "eVisa", "stay": "P30D"}],
        )

    def test_one_way_in_with_two_stays_counts_the_shorter_one(self):
        rules = self.rules(table(("Pakistan", "eVisa", "3 months / 30 days", "")))
        self.assertEqual(rules["PAK"]["options"], [{"type": "eVisa", "stay": "P30D"}])
        self.assertEqual(rules["PAK"]["notes"][0], "3 months / 30 days")

    def test_leaves_out_parts_of_a_country(self):
        rules = self.rules(
            table(("China", "Visa required", "", ""), ("Hainan", "Visa not required", "30 days", ""))
        )
        self.assertEqual(set(rules), {"CHN"})

    def test_stops_on_what_it_does_not_know(self):
        for row in (
            ("Atlantis", "Visa required", "", ""),
            ("Mexico", "Ask nicely", "", ""),
            ("Mexico", "Visa not required", "a while", ""),
        ):
            with self.subTest(row=row), self.assertRaises(SystemExit):
                self.rules(table(row))

    def test_a_corrected_way_in_can_have_a_stay(self):
        way = {"type": "visaFree", "stay": "P6M"}
        rules = self.rules(
            table(("Mexico", "eVisa", "30 days", ""), ("Brazil", "Visa required", "", "")),
            options={"MEX": [way], "BRA": ["eVisa"]},
        )
        self.assertEqual(rules["MEX"]["options"], [way])
        self.assertEqual(rules["BRA"]["options"], [{"type": "eVisa"}])

    def test_a_whole_rule_by_hand_is_for_places_without_a_row(self):
        hand = {"code": "HKG", "options": [{"type": "visaFree", "stay": "P3M"}]}
        mexico = table(("Mexico", "Visa required", "", ""))
        self.assertEqual(self.rules(mexico, rows=[hand])["HKG"], hand)
        with self.assertRaises(SystemExit):
            self.rules(mexico, rows=[{**hand, "code": "MEX"}])


if __name__ == "__main__":
    unittest.main()
