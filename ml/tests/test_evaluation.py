"""Edge cases for evaluation reports, independent of the training corpus."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "pipeline"))
from eval_structure import complexity_stats  # noqa: E402


class EvaluationTests(unittest.TestCase):
    def test_no_matches(self):
        with self.assertRaisesRegex(ValueError, "No functions matched"):
            complexity_stats([], 3)

    def test_undefined_correlation(self):
        for pairs in [[(2, 3)], [(1, 2), (1, 3)], [(2, 1), (3, 1)]]:
            report = complexity_stats(pairs, 3)
            self.assertIsNone(report["pearson_r"])
            self.assertEqual(report["functions_matched"], len(pairs))

    def test_normal_sample(self):
        report = complexity_stats([(2, 2), (16, 15)], 3)
        self.assertEqual(report["pearson_r"], 1)
        self.assertEqual(report["exact"], 0.5)
        self.assertEqual(report["within_1"], 1)
        self.assertEqual(report["complex_flag"]["only_ours"], 1)
