"""Plumbing checks for conjecture_tests.py. No model is needed."""
import unittest

import numpy as np

import conjecture_tests as ct


def depth(lines):
    level = peak = 0
    for line in lines:
        level += 1 if line.startswith("Open") else -1
        peak = max(peak, level)
    return level, peak


class Boxes(unittest.TestCase):
    def test_same_lines_different_depth(self):
        names = ct.BOXES[:17]
        base = None
        for d in (1, 2, 4, 8, 16):
            lines = ct.box_lines(np.random.default_rng(3), 16, d, names)
            level, peak = depth(lines)
            self.assertEqual(level, 1)
            self.assertIn(peak, (d, d + 1))
            base = base or sorted(lines)
            self.assertEqual(sorted(lines), base)


class Statistics(unittest.TestCase):
    def test_interval(self):
        v, lo, hi = ct.interval([[1] * 30, [0] * 30], lambda m: m[0] - m[1])
        self.assertEqual((v, lo, hi), (1, 1, 1))


if __name__ == "__main__":
    unittest.main()
