import json
from pathlib import Path
import unittest
from perspective_event_quotient import run


class EventQuotientTest(unittest.TestCase):
    def test_frozen_screen(self):
        expected = json.loads((Path(__file__).resolve().parents[1] /
                               "data/perspective_event_quotient.json").read_text())
        self.assertEqual(json.loads(json.dumps(run())), expected)
        self.assertEqual(expected["events"], 1248)
        self.assertEqual(expected["direct_query_matches"], 1824)
        q = expected["quotients"]
        self.assertGreater(q["length_phase_ledger"]["violating_queries"], 0)
        self.assertEqual(q["access_signature"]["violating_queries"], 0)
        self.assertEqual(q["prefix_suffix_sets"]["violating_queries"], 0)
        self.assertLess(q["access_signature"]["classes"], q["identity"]["classes"])
