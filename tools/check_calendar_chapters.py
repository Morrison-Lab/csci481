#!/usr/bin/env python3
# repo-only: only this repository has the course's calendar.yml.
# check-one-function-per-file: allow-multiple (short steps of one script)
"""Fail when the course calendar and the dds chapters do not match.

Every lecture page that dds lists in chapters/_modules.yml must be linked from
the topics of a class day in chapters/data/calendar.yml,
and every dds page linked there must be one of those lecture pages.

Run it from anywhere, with PyYAML installed:

    python3 tools/check_calendar_chapters.py
    python3 tools/check_calendar_chapters.py --modules FILE

The first reads _modules.yml from dds's main branch, the second a local copy.

It exits 1 when a chapter is on no class day, or a linked page is not a chapter.
"""

from __future__ import annotations

import argparse
import re
import sys
import urllib.request
from pathlib import Path

import yaml

CALENDAR = Path(__file__).resolve().parent.parent / "chapters/data/calendar.yml"
MODULES_URL = (
    "https://raw.githubusercontent.com/Morrison-Lab/dds/main/"
    "chapters/_modules.yml"
)
LINK_KEY = re.compile(r"\]\[([^]]+)\]")
DDS_PAGE = re.compile(
    r"https://morrison-lab\.github\.io/dds/chapters/([^/#]+)\.html(?:#.*)?"
)


def read_modules(source: str) -> dict:
    """Read dds's module list from a URL or a file."""
    if source.startswith("https://"):
        with urllib.request.urlopen(source, timeout=30) as response:
            return yaml.safe_load(response.read())
    return yaml.safe_load(Path(source).read_text(encoding="utf-8"))


def chapters(modules: dict) -> set[str]:
    """The names of dds's lecture pages."""
    return {
        page
        for module in modules["modules"].values()
        for page in module["pages"]
    }


def scheduled(calendar: dict) -> set[str]:
    """The names of the dds pages that the class days' topics link to."""
    topics = [
        topic for day in calendar["days"] for topic in day.get("topics") or []
    ]
    keys = {key for topic in topics for key in LINK_KEY.findall(topic)}
    matches = (DDS_PAGE.fullmatch(calendar["links"][key]) for key in keys)
    return {match.group(1) for match in matches if match}


def problems(listed: set[str], linked: set[str]) -> list[str]:
    """Each chapter on no class day, and each linked page that is no chapter."""
    unscheduled = [
        f"the dds chapter {name} is on no class day"
        for name in sorted(listed - linked)
    ]
    unknown = [
        f"the calendar links to {name}, which is not a dds chapter"
        for name in sorted(linked - listed)
    ]
    return unscheduled + unknown


def main() -> int:
    """Print each problem as an error annotation, and return the exit code."""
    parser = argparse.ArgumentParser(
        description="Check the course calendar against the dds chapters."
    )
    parser.add_argument(
        "--modules", default=MODULES_URL, help="an https address or a file"
    )
    source = parser.parse_args().modules
    listed = chapters(read_modules(source))
    if not listed:
        print(f"::error::{source} lists no chapters")
        return 1
    calendar = yaml.safe_load(CALENDAR.read_text(encoding="utf-8"))
    found = problems(listed, scheduled(calendar))
    for problem in found:
        print(f"::error file=chapters/data/calendar.yml::{problem}")
    if not found:
        print(f"All {len(listed)} dds chapters are on the calendar")
    return 1 if found else 0


if __name__ == "__main__":
    sys.exit(main())
