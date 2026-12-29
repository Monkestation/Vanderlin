"""Regression tests for the TGM navigation baker."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from build_navmaps import bake


MODELS = '''"a" = (
/turf/open/floor,
/area/test)
"b" = (
/turf/closed/wall,
/area/test)

'''


class NavmapBakeTest(unittest.TestCase):
    def bake_blocks(self, blocks):
        with TemporaryDirectory() as directory:
            source = Path(directory) / "test.dmm"
            source.write_bytes((MODELS + blocks).encode())
            return bake(source)["levels"]

    def test_orientation_and_levels(self):
        # A north-west wall blocks north at (1,1) and west at (2,2).
        levels = self.bake_blocks('(1,1,1) = {"\nba\naa\n"}\n(1,1,2) = {"\naa\nab\n"}\n')
        self.assertEqual(levels, [["ef", "f7"], ["bf", "fd"]])

    def test_reject_incomplete_or_invalid_terrain(self):
        block = '(1,1,1) = {"\na\n"}\n'
        for bad in [block + block, block + '(2,1,1) = {"\na', block.replace("1,1,1", "2,1,1"),
                    block.replace("1,1,1", "1,1,2"), block.replace("\na\n", "\nz\n")]:
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                self.bake_blocks(bad)


if __name__ == "__main__":
    unittest.main()
