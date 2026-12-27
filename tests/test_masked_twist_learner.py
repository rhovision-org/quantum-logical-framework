"""Evaluation checks for masked_twist_learner.py (JEPA_QLF.md section 5)."""
import unittest

import numpy as np

import masked_twist_learner as mtl


class Evaluation(unittest.TestCase):
    def test_constant_scores_give_one_half(self):
        self.assertEqual(mtl.auc_score(np.zeros(50), np.zeros(70)), 0.5)

    def test_auc_matches_pair_count(self):
        rng = np.random.default_rng(0)
        good, bad = rng.integers(0, 5, 40), rng.integers(1, 7, 60)
        d = good[:, None] - bad[None]
        self.assertAlmostEqual(mtl.auc_score(good, bad), ((d < 0) + 0.5 * (d == 0)).mean())

    def test_neighbours_differ_in_one_twist_and_in_ledger(self):
        idx = np.arange(len(mtl.WORDS))
        near = mtl.neighbours(idx)
        self.assertEqual(near.shape, (len(idx), 28))
        self.assertTrue(((mtl.WORDS[near] != mtl.WORDS[:, None]).sum(2) == 1).all())
        self.assertTrue((mtl.KEY[near] != mtl.KEY[:, None]).all())
        self.assertEqual(len(set(near[0])), 28)

    def test_misses_are_held_out_and_never_close(self):
        rng = np.random.default_rng(1)
        held = rng.permutation(len(mtl.WORDS))[:len(mtl.WORDS) // 4]
        c, m = mtl.Pairs(held).draw(rng, 2000)
        miss, has = mtl.held_misses(rng, m, held)
        self.assertTrue(np.isin(miss[has], held).all())
        self.assertTrue((mtl.KEY[miss[has]] != mtl.NEG[c[has]]).all())

    def test_a_mask_without_a_held_neighbour_is_reported(self):
        miss, has = mtl.held_misses(np.random.default_rng(2), np.array([0]), np.array([0]))
        self.assertFalse(has[0])


if __name__ == "__main__":
    unittest.main()
