"""Writes tests/releases/README.md, the index of every tested release, and the link
to the newest release in the root README.md (docs/tests/README.md#release-runs).

Run from the repository root:
uv run --no-project --with pyyaml==6.0.3 python .github/scripts/release-index.py
"""

import json
import os
import re
from pathlib import Path
from urllib.parse import quote_plus

import yaml

REPO = os.environ.get("GITHUB_REPOSITORY", "narrowin/mikrotik-mlag-testsuite")
RELEASES = Path("tests/releases")
INDEX = RELEASES / "README.md"
ROOT_README = Path("README.md")
NEWEST = re.compile(r"<!-- newest-release:start -->.*?<!-- newest-release:end -->", re.DOTALL)


def counts(version):
    """Labs where every test passed, and the tests passed, failed and not verified (ERROR)."""
    verdicts = {}
    for result in sorted((RELEASES / version).glob("*/*/result.json")):
        lab = result.parent.parent.name
        verdicts.setdefault(lab, []).append(json.loads(result.read_text())["verdict"])
    every = [v for lab in verdicts.values() for v in lab]
    full = sum(all(v == "pass" for v in lab) for lab in verdicts.values())
    return f"{full} of {len(verdicts)}", every.count("pass"), every.count("fail"), every.count("error")


def issue(version):
    title = f'"RouterOS {version} release run"'
    return f"https://github.com/{REPO}/issues?q=" + quote_plus(f"is:issue in:title {title}")


# The run appends each new release, so on the same date the later entry is the newer one.
tested = [r for r in yaml.safe_load(Path("tests/releases.yaml").read_text()) if r["status"] == "tested"]
tested.sort(key=lambda r: str(r["date"]))
tested.reverse()

lines = [
    "# Release runs",
    "",
    "Every RouterOS release that a [release run](../../docs/tests/README.md#release-runs) tested, newest first.",
    "Each release runs once every lab of [results.template.yaml](results.template.yaml) that it supports ([needs.yaml](needs.yaml)); its README has the results table and links each report.",
    "The publish job of the release run writes this file from [tests/releases.yaml](../releases.yaml) and the `result.json` of every test.",
    "",
    "| Release | Channel | Date | Labs passed fully | Tests passed | Failed | Not verified | Issue |",
    "| --- | --- | --- | --- | --- | --- | --- | --- |",
]
for r in tested:
    v = r["version"]
    labs, passed, failed, error = counts(v)
    lines.append(
        f"| [{v}]({v}/README.md) | {r['channel']} | {r['date']} | {labs} | {passed} | {failed} | {error} | [issue]({issue(v)}) |"
    )
INDEX.write_text("\n".join(lines) + "\n")

if tested:
    v = tested[0]["version"]
    link = f"<!-- newest-release:start -->[RouterOS {v}](tests/releases/{v}/README.md)<!-- newest-release:end -->"
    text = ROOT_README.read_text()
    if not NEWEST.search(text):
        raise SystemExit("README.md has no <!-- newest-release:start/end --> markers")
    ROOT_README.write_text(NEWEST.sub(link, text))
