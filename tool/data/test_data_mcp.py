"""Tests of data_mcp.py, on a copy of the data.

    python3 -I -m unittest discover -s tool/data -p "test_*.py"
"""

import importlib.util
import io
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
spec = importlib.util.spec_from_file_location("data_mcp", HERE / "data_mcp.py")
mcp = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mcp)


class DataMcpTest(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp())
        for path in ("assets/data", "tool/data/curated"):
            shutil.copytree(REPO / path, self.root / path)
        self.old = (mcp.ROOT, mcp.build.ROOT)
        mcp.ROOT = mcp.build.ROOT = self.root

    def tearDown(self):
        mcp.ROOT, mcp.build.ROOT = self.old
        shutil.rmtree(self.root)

    def call(self, name, **arguments):
        reply = mcp.handle(
            {"jsonrpc": "2.0", "id": 1, "method": "tools/call", "params": {"name": name, "arguments": arguments}}
        )
        result = reply["result"]
        text = result["content"][0]["text"]
        return (text if result["isError"] else json.loads(text)), result["isError"]

    def file(self, path):
        return (self.root / path).read_text()

    def built(self):
        return json.loads(self.file("assets/data/passports/IND.json"))

    def test_rebuilding_without_a_change_changes_nothing(self):
        for passport in mcp._passports():
            with self.subTest(passport=passport):
                files = (f"assets/data/passports/{passport}.json", f"tool/data/curated/{passport}.json")
                before = [self.file(path) for path in files]
                mcp.rebuild(passport, mcp._read_curated(passport))
                self.assertEqual([self.file(path) for path in files], before)

    def test_lists_and_reads(self):
        passports, failed = self.call("list_passports")
        self.assertFalse(failed)
        india = next(p for p in passports if p["passport"] == "IND")
        self.assertIn("MYS", [c["code"] for c in india["changes"]])

        rules, _ = self.call("get_rules", passport="ind", place="malaysia")
        self.assertEqual(rules["place"], "MYS")
        self.assertEqual(len(rules["rules"]), 2)

        curated, _ = self.call("get_curated", passport="IND")
        self.assertEqual(set(curated), {"options", "conditions", "changes", "perks"})

    def test_adds_and_removes_a_change(self):
        added, failed = self.call(
            "add_change",
            passport="IND",
            place="THA",
            options=[{"type": "eVisa", "stay": "P60D"}],
            note="Thailand's foreign ministry: eVisa from 1 June 2027.",
            **{"from": "2027-06-01"},
        )
        self.assertFalse(failed)
        change = {"code": "THA", "from": "2027-06-01", "options": [{"type": "eVisa", "stay": "P60D"}],
                  "notes": ["Thailand's foreign ministry: eVisa from 1 June 2027."]}
        self.assertIn(change, added["added"])
        self.assertIn(change, self.built()["requirements"])
        self.assertIn(change, mcp._read_curated("IND")["changes"])
        # The rule of today stays, after the rules from the tables.
        codes = [r["code"] for r in self.built()["requirements"] if "from" not in r]
        self.assertEqual(codes, sorted(codes))

        again, failed = self.call(
            "add_change", passport="IND", place="THA", options=[{"type": "visaRequired"}], note="x",
            **{"from": "2027-06-01"},
        )
        self.assertTrue(failed)
        self.assertIn("already changes", again)

        _, failed = self.call("remove_change", passport="IND", place="Thailand", **{"from": "2027-06-01"})
        self.assertFalse(failed)
        self.assertNotIn(change, self.built()["requirements"])
        missing, failed = self.call("remove_change", passport="IND", place="THA", **{"from": "2027-06-01"})
        self.assertTrue(failed)
        self.assertIn("no change", missing)

    def test_sets_and_removes_a_condition(self):
        before = self.file("assets/data/passports/IND.json")
        _, failed = self.call(
            "set_condition", passport="IND", place="MDV", type="visaFree",
            en="You need a hotel booking.", es="Necesitas una reserva de hotel.",
        )
        self.assertFalse(failed)
        maldives = next(r for r in self.built()["requirements"] if r["code"] == "MDV")
        self.assertEqual(maldives["options"][0]["condition"]["es"], "Necesitas una reserva de hotel.")

        _, failed = self.call("remove_condition", passport="IND", place="MDV", type="visaFree")
        self.assertFalse(failed)
        self.assertEqual(self.file("assets/data/passports/IND.json"), before)

    def test_refuses_what_does_not_fit(self):
        cases = [
            ("get_rules", {"passport": "BRA", "place": "MEX"}, "No rules for the passport BRA"),
            ("get_rules", {"passport": "IND", "place": "Atlantis"}, "No place is called Atlantis"),
            ("add_change", {"passport": "IND", "place": "THA", "from": "1 June", "options": [{"type": "eVisa"}], "note": "x"}, "YYYY-MM-DD"),
            ("add_change", {"passport": "IND", "place": "THA", "from": "2027-06-01", "options": [{"type": "magic"}], "note": "x"}, "Unknown type"),
            ("add_change", {"passport": "IND", "place": "THA", "from": "2027-06-01", "options": [{"type": "eVisa", "stay": "60 days"}], "note": "x"}, "P30D"),
            ("add_change", {"passport": "IND", "place": "THA", "from": "2027-06-01", "options": [], "note": "x"}, "at least one"),
            ("add_change", {"passport": "IND", "place": "THA", "from": "2027-06-01", "options": [{"type": "eVisa", "fee": 1}], "note": "x"}, "maybe a stay"),
            ("add_change", {"passport": "IND", "place": "THA", "from": "2027-06-01", "options": [{"type": "eVisa"}], "note": " "}, "note"),
            ("set_condition", {"passport": "IND", "place": "MDV", "type": "visaFree", "en": "Only by air."}, "every language"),
            ("set_condition", {"passport": "IND", "place": "MDV", "type": "nope", "en": "a", "es": "b"}, "Unknown type"),
            ("set_condition", {"passport": "IND", "place": "MDV", "type": "eVisa", "en": "a", "es": "b"}, "has no eVisa"),
            ("remove_condition", {"passport": "IND", "place": "MDV", "type": "eVisa"}, "no condition"),
        ]
        before = (self.file("assets/data/passports/IND.json"), self.file("tool/data/curated/IND.json"))
        for name, arguments, why in cases:
            with self.subTest(name=name, why=why):
                text, failed = self.call(name, **arguments)
                self.assertTrue(failed)
                self.assertIn(why, text)
        after = (self.file("assets/data/passports/IND.json"), self.file("tool/data/curated/IND.json"))
        self.assertEqual(before, after)

    def test_speaks_the_protocol(self):
        lines = [
            json.dumps({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"protocolVersion": "2025-03-26"}}),
            json.dumps({"jsonrpc": "2.0", "method": "notifications/initialized"}),
            "",
            "not json",
            json.dumps({"jsonrpc": "2.0", "id": 2, "method": "tools/list"}),
            json.dumps({"jsonrpc": "2.0", "id": 3, "method": "ping"}),
            json.dumps({"jsonrpc": "2.0", "id": 4, "method": "tools/call", "params": {"name": "nope"}}),
            json.dumps({"jsonrpc": "2.0", "id": 5, "method": "resources/list"}),
        ]
        out = io.StringIO()
        mcp.serve(lines, out)
        replies = [json.loads(line) for line in out.getvalue().splitlines()]
        self.assertEqual(replies[0]["result"]["protocolVersion"], "2025-03-26")
        self.assertEqual(replies[1]["error"]["code"], -32700)
        self.assertEqual({t["name"] for t in replies[2]["result"]["tools"]}, set(mcp.TOOLS))
        self.assertEqual(replies[3]["result"], {})
        self.assertEqual(replies[4]["error"]["code"], -32602)
        self.assertEqual(replies[5]["error"]["code"], -32601)

    def test_runs_as_a_program(self):
        message = json.dumps({"jsonrpc": "2.0", "id": 1, "method": "tools/list"}) + "\n"
        done = subprocess.run(
            [sys.executable, "-I", str(HERE / "data_mcp.py")],
            input=message, capture_output=True, text=True, check=True,
        )
        self.assertEqual(len(json.loads(done.stdout)["result"]["tools"]), len(mcp.TOOLS))


if __name__ == "__main__":
    unittest.main()
