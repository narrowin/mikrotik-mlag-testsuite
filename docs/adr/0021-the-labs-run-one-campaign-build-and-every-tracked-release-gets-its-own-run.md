# The labs run one campaign build, and every tracked release gets its own run

The MLAG labs stay on one campaign version, and a person changes it on purpose.
[`tests/shared/chr-image`](../../tests/shared/chr-image) holds that version as one line, `mikrotik/chr:<tag>@sha256:<digest>`.
`tests/shared/start.sh` exports the line as `CHR_IMAGE`, and every MLAG topology says `image: ${CHR_IMAGE}`, which containerlab expands when it reads the topology.
In addition, every new RouterOS release on a tracked channel (stable, long-term and testing) gets a release run, the whole suite on free GitHub-hosted Ubuntu runners, started automatically.
Its results are kept per release, apart from the main results table.
When every lab finished with PASS or FAIL, the workflow pushes the results to `main`; any not-verified or error result opens an issue instead.
Each release has one GitHub issue with the summary and links to its reports.
The standalone [VRRP lab](../../tests/vrrp/README.md) keeps its own RouterOS 7.24.7 pin.
This supersedes [ADR 0005](0005-every-live-test-runs-on-one-pinned-routeros-development-build.md).

## Why

On 7 December 2026 the operator decided that one campaign version stays the reference, so every result in the main results table remains comparable with every other, as in ADR 0005.
The same image line was written in 15 topologies and the version in the checks of five lab files, so a version change took 20 edits, and a missed one mixes two builds in one campaign.
MikroTik publishes releases on several channels, and a release that no person moved the campaign to was never tested.
A public repository gets GitHub-hosted runners with 4 vCPUs, 16 GB and `/dev/kvm` at no cost, enough for one lab per job.
The limits were set on the OrbStack VM, so the runners are calibrated first with `.github/workflows/lab-calibration.yml` before any release run is trusted.

## Considered options

- **Keep ADR 0005 unchanged.** Rejected: a new release stays untested until a person moves the whole campaign.
- **Move the campaign to each new release automatically.** Rejected: the main results table would mix builds without a commit that says so.
- **Paid or larger runners.** Rejected: the free runners fit one lab per job, and calibration shows whether the limits hold there.
- **Keep the image in each topology.** Rejected: YAML anchors do not reach across files, and containerlab already expands environment variables in topologies.

## Consequences

A campaign change edits only `tests/shared/chr-image`. The lab files of the two-pair strict labs and the Small bonded peer link lab expect `${CHR_VERSION}` in their `version` checks, which `tests/shared/chr-version` prints from the image tag and Networka expands when it loads the lab file, so `nw test check` and `nw test run` need it set.
An MLAG topology deployed without `start.sh` needs `CHR_IMAGE` set; otherwise containerlab keeps the literal `${CHR_IMAGE}` as the image name.
Saved runs keep their own `lab.yaml` and `test.yaml`, so `nw test replay` does not read the pin.
Release runs use the same lab job as calibration, `.github/workflows/lab-run.yml`, with `CHR_IMAGE` and `CHR_VERSION` set to the release; `start.sh` and `tests/shared/chr-version` take both from the environment when they are set.
A release run publishes to `tests/releases/<version>/` and appends the version to `tests/releases.yaml`; a run that does not publish leaves the version out, so the daily watch starts it again while it is still the current version of its channel; once a newer release replaces it, it keeps its open issue and needs a manual start.
The publish job pushes to `main` as the GitHub App `narrowin-release-runs` (Contents read and write, Issues read and write, Metadata read), the only bot bypass actor of the `main` ruleset, because `GITHUB_TOKEN` cannot bypass a ruleset. The app ID is the repository variable `RELEASE_APP_ID` and its private key the secret `RELEASE_APP_PRIVATE_KEY`; without them a complete run writes its issue but publishes nothing and fails.

## Update: ERROR no longer blocks publishing, 7 December 2026

Release run 47863616832 of RouterOS 7.26rc1 finished every lab, and 101 of its 102 tests are PASS or FAIL.
The one ERROR is `small-mac-move/lacp-timeout`, step "LACPDUs resumed": its outage lies between 2.912 and 3.12 s against a 3 s limit, and at 100 ms resolution the evidence cannot decide.
That ERROR is a correct result, but under the rule above it kept the whole release unpublished, and the same test was ERROR on the 7.26beta7 campaign too, so release runs would rarely publish.

The publish job now publishes every finished test with its verdict, PASS, FAIL or ERROR.
The issue lists every ERROR as not verified with its reason, stays open while any ERROR remains and is closed only when every test is PASS or FAIL.
It still publishes nothing, and says why in the issue, when the run is broken: a lab job failed before producing results, a `result.json` is missing or a switch log was lost (not saved although its log window started).
The calibration gate in `lab-run.yml` still fails a lab job on ERROR, because calibration proves the runner.

## Update: the campaign version is 7.26rc4, 26 December 2026

`tests/shared/chr-image` moves from 7.26beta7 to 7.26rc4, `sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`.
On 26 December 2026 the operator ruled that every lab run uses the latest RouterOS release, 7.26rc4 or newer, but a run started without an image still tested 7.26beta7.
The main results table keeps its 7.26beta7 results of 28 November 2026 and names that build in its caption, so the pin no longer says which build the table ran on.
A person still changes the pin. The daily release watch compares it with the newest release of the testing channel and shows a warning in its workflow run when they differ.

## Update: a replay that disagrees with its run blocks publishing, 29 December 2026

Every lab job replays each run and saves both exit codes, but nothing compared them: the publish job read only `result.json` and would have published a PASS that its own replay did not confirm.
An ERROR run hid such a difference completely, because `nw test replay` exits 2 both for a confirmed ERROR and for a result it does not reproduce.
No published release is known to be affected.

The lab job now records a replay that reports an error as not reproduced.
A run whose two exit codes differ, or whose exit codes are missing, is broken: the release publishes nothing, and the issue names the test with both exit codes or says that none were saved.
The lab job itself also fails when the two exit codes differ, in calibration and in release runs.
