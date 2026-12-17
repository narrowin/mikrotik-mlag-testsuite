"""Print a comparison for the current release using the published release index."""

import json
import os
import re
import sys
from pathlib import Path


def version_key(version):
    match = re.fullmatch(r"(\d+)\.(\d+)(?:\.(\d+))?(?:(alpha|beta|rc)(\d+))?", version)
    major, minor, patch, stage, iteration = match.groups()
    stage_order = ("alpha", "beta", "rc", None).index(stage)
    return int(major), int(minor), int(patch or 0), stage_order, int(iteration or 0)


def verdicts(release):
    directory = Path("tests/releases") / release["version"]
    return {
        path.relative_to(directory).parent: json.loads(path.read_text())["verdict"]
        for path in directory.glob("*/*/result.json")
    }


def compare(releases, version, reports):
    current = next(release for release in releases if release["version"] == version)
    earlier = [
        release for release in releases
        if release["channel"] == current["channel"]
        and release["status"] == "tested"
        and version_key(release["version"]) < version_key(version)
    ]
    print("## Comparison\n")
    if not earlier:
        print("This release establishes the first tested baseline for this channel.")
        return

    previous = max(earlier, key=lambda release: version_key(release["version"]))
    baseline = previous["version"]
    print(f"Previous tested release on this channel is [{baseline}]({reports}/{baseline}/README.md).\n")
    if not previous.get("setup"):
        print("Verdict comparison is unavailable because the earlier run has no recorded setup identifier.")
        return
    if previous["setup"] != current.get("setup"):
        print("Verdict comparison is unavailable because the recorded setups differ.")
        return

    before, after = verdicts(previous), verdicts(current)
    common = before.keys() & after.keys()
    print(f"The recorded setups match. Both releases have results for {len(common)} matching tests.")
    if before.keys() != after.keys():
        print(f"There are {len(before.keys() - common)} tests only on {baseline} "
              f"and {len(after.keys() - common)} only on {version}.")

    changes = [test for test in sorted(common) if before[test] != after[test]]
    if not common:
        return
    if not changes:
        print("\nEach matched test had the same verdict.")
        return

    print("\nObserved verdict changes from one run per release. ERROR means not verified.\n")
    for test in changes:
        print(f"- `{test}` · [{before[test].upper()}]({reports}/{baseline}/{test}/report.md)"
              f" → [{after[test].upper()}]({reports}/{version}/{test}/report.md)")


if __name__ == "__main__":
    root = f"{os.environ['GITHUB_SERVER_URL']}/{os.environ['GITHUB_REPOSITORY']}/blob/main/tests/releases"
    compare(json.load(sys.stdin), os.environ["VERSION"], root)
