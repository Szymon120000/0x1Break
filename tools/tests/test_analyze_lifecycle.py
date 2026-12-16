import importlib.util
import unittest
from pathlib import Path

MODULE = Path(__file__).resolve().parents[1] / "analyze_lifecycle.py"
SPEC = importlib.util.spec_from_file_location("analyze_lifecycle", MODULE)
mod = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(mod)


class ParseTests(unittest.TestCase):
    def test_sample(self):
        row = mod.parse_line(
            "t=12.500 total=16387 bad=0 helper=16384 ham=3 extra=[e500:3,] "
            "watch:e500 wpresent=1 wkey=0x123 wowner=0x456 ws0=00000000 "
            "wf98=0x0 wipcf=0 wipc=2 wstarted=1",
            7,
        )
        self.assertEqual(row["time_ms"], 12.5)
        self.assertEqual(row["fields"]["wpresent"], 1)
        self.assertEqual(row["fields"]["wipc"], 2)
        self.assertEqual(row["fields"]["watch"], "e500")

    def test_ignores_non_sample_lines(self):
        self.assertIsNone(mod.parse_line("monitor done polls=20", 1))

    def test_absence_is_not_overstated(self):
        rows = [
            mod.parse_line("t=1.0 total=1 bad=0 helper=0 ham=1 extra=[] watch:e500 wpresent=1 wkey=1 wowner=2 ws0=0 wf98=0 wipcf=0 wipc=1 wstarted=1", 1),
            mod.parse_line("t=2.0 total=0 bad=0 helper=0 ham=0 extra=[] watch:e500 wpresent=0 wkey=0 wowner=2 wva=0 ws0=1 wf98=0 wipcf=1 wipc=0 wstarted=0", 2),
        ]
        report = mod.analyze(rows)
        self.assertEqual(report["watched_tag"]["status"], "observed_then_absent_in_sample")
        event = [e for e in report["events"] if e["kind"] == "watched_tag_not_seen"][0]
        self.assertIn("does not prove", event["interpretation"])


if __name__ == "__main__":
    unittest.main()
