#!/usr/bin/env python3
"""Self-test for check_calendar_chapters.py.

Run it with python3 tools/test_check_calendar_chapters.py
"""

import unittest

import yaml
from check_calendar_chapters import chapters, problems, scheduled

MODULES = yaml.safe_load("""
modules:
  basics: {pages: {tensors: {"Shapes": []}}}
  vision: {pages: {cnns: {"Filters": []}, rnns: {"Loops": []}}}
""")
CALENDAR = yaml.safe_load("""
links:
  t: https://morrison-lab.github.io/dds/chapters/tensors.html
  c: https://morrison-lab.github.io/dds/chapters/cnns.html#filters
  r: https://morrison-lab.github.io/dds/chapters/rnns.html
  lds: https://morrison-lab.github.io/lds/
  syl: syllabus.qmd
days:
  - kind: lecture
    topics: ["[Syllabus][syl]", "[Tensors][t] (from [lds][lds])"]
  - {kind: lab, homework: [1], topics: ["[filters][c]"]}
  - {kind: exam, exam: 1, notes: ["Read [loops][r]"]}
  - {kind: review, topics: }
""")


class CalendarChapters(unittest.TestCase):
    def test_reads_the_pages_of_every_module(self):
        self.assertEqual(chapters(MODULES), {"tensors", "cnns", "rnns"})

    def test_reads_dds_links_in_topics_only(self):
        self.assertEqual(scheduled(CALENDAR), {"tensors", "cnns"})

    def test_a_full_calendar_passes(self):
        self.assertEqual(problems({"tensors", "cnns"}, {"tensors", "cnns"}), [])

    def test_a_chapter_on_no_day_is_reported(self):
        found = problems(chapters(MODULES), scheduled(CALENDAR))
        self.assertEqual(found, ["the dds chapter rnns is on no class day"])

    def test_a_link_to_a_renamed_chapter_is_reported(self):
        found = problems({"tensors"}, {"tensors", "cnns"})
        self.assertEqual(
            found, ["the calendar links to cnns, which is not a dds chapter"]
        )


if __name__ == "__main__":
    unittest.main()
