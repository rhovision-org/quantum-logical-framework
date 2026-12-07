import json
from pathlib import Path
import unittest

from perspective_event_abstraction import run


class EventAbstractionTest(unittest.TestCase):
    def test_review_replication(self):
        expected = json.loads((Path(__file__).resolve().parents[1] /
                               "data/perspective_event_abstraction.json").read_text())
        self.assertEqual(json.loads(json.dumps(run())), expected)
        self.assertEqual(expected["events"], 1248)
        self.assertEqual(expected["original_queries"], 1824)
        self.assertEqual(expected["access_classes"], 504)
        self.assertEqual(expected["prefix_suffix_classes"], 528)
        self.assertEqual(expected["access_phase_mixed_classes"], 240)
        self.assertEqual(expected["prefix_suffix_phase_mixed_classes"], 216)
        self.assertEqual(expected["access_plus_phase_classes"], 744)
        self.assertEqual(expected["phase_witness"]["phases"], [[-1, 0], [1, 0]])
        self.assertTrue(expected["phase_witness"]["equal_boolean_signature"])
        self.assertEqual(expected["one_step_queries"], 1248)
        self.assertEqual(expected["augmented_classes"], 1248)
        self.assertTrue(expected["restriction_surjectivity_and_composition"])
