"""The exact active-inference model agrees with the theorems of QLF_ActiveInference."""
import unittest

import active_inference_closure as ai


class Model(unittest.TestCase):
    def test_step_share_is_the_count(self):
        # part_a asserts against enumeration with the runtime's own closure test
        self.assertEqual(ai.part_a()[0]["ways"], 21)

    def test_ledger_screens_the_halves(self):
        self.assertEqual(ai.part_b()["given_ledger"], 0)

    def test_fair_bit_threshold_is_four(self):
        self.assertEqual(ai.part_c()[0]["stops_at_odds"], 4)

    def test_precision_one_is_recovered(self):
        for row in ai.part_d():
            self.assertLess(abs(row["recovered_mean"] - 1), 0.05)

    def test_joint_ways(self):
        self.assertEqual([r["joint"] for r in ai.part_e()], [8, 1, 168, 2820])


if __name__ == "__main__":
    unittest.main()
