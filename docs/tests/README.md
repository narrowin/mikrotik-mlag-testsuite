# Labs and tests under tests/

Each lab is one folder under `tests/`: [Small](../../tests/small/README.md), [Small with a MAC-move host](../../tests/small-mac-move/README.md), [Medium](../../tests/medium/README.md), [Two-pair](../../tests/two-pair/README.md), [Two-pair strict](../../tests/two-pair-strict/README.md), [Small strict](../../tests/small-strict/README.md), [Small with the layer 3+4 hash](../../tests/small-l34/README.md), [Small with a bonded peer link](../../tests/small-bonded-peer-link/README.md), [Small with a bonded peer link, production settings](../../tests/small-bonded-peer-link-production/README.md) and [Large](../../tests/large/README.md), each with spanning tree off. Three labs repeat a base lab with RSTP and the MLAG pair as root: [Small RSTP](../../tests/small-rstp/README.md), [Medium RSTP](../../tests/medium-rstp/README.md) and [Two-pair RSTP](../../tests/two-pair-rstp/README.md). [Medium RSTP with the access switch as root](../../tests/medium-rstp-access-root/README.md) repeats Medium with a switch outside the pair as root.
Networka runs the tests. This repository holds only the labs, the test files and their limits.

The standalone [VRRP lab](../../tests/vrrp/README.md) uses RouterOS 7.24.7, separate startup configs for its two routers and packet and state checks without a syslog collector.

Numerical limits are local acceptance criteria with their reason beside them; a protocol detection interval is not automatically an end-to-end outage maximum. See [the limit rationale](../adr/0003-a-test-is-a-yaml-file-and-every-limit-carries-its-reason-next-to-it.md). MAC ageing and whole-site power loss deliberately interrupt hosts. The pinned Networka revision shows their combined interruption allowances separately from MAC relearning and power recovery, retaining every numerical limit and verdict check. Passing intentional interruptions do not compete with failover outages in the results summary; confirmed breaches remain visible.

## Layout

| File | Job |
| --- | --- |
| `README.md` | Topology, tests, limits with their source, and live verdicts. |
| `lab/topology.clab.yml` | Containerlab topology. It sets the lab name, its own management subnet, the CHR image, the Linux hosts and the `syslog` collector node. |
| `lab/switch.rsc` or `lab/routeros.rsc` | RouterOS startup config for every CHR, with per-node branches on `.ShortName`. It brings the lab into the state the tests need, including the spanning tree mode and remote logging to the collector. |
| `lab/devices.yml` | Networka inventory: device types and the lab logins. Containerlab supplies the addresses. |
| `lab/host-setup.sh` | Bonds, addresses and fixed neighbours of the Linux hosts. Containerlab runs it once per host at deploy. The lab file's bond checks show whether it worked. |
| `lab/lab.yaml` | Streams, state checks run before and after every test, and the collector file `syslog/switches.log`. The MAC-move lab has two lab files, `direct-lab.yaml` and `link-lab.yaml`. |
| `tests/*.yaml` | One test each. The `lab` field names the lab file relative to the test file, for example `../lab/lab.yaml`. |

Containerlab writes the running lab to `lab/clab-<name>/`, which the root `.gitignore` ignores.
Two-pair strict, Small strict, Small with the layer 3+4 hash and the MAC-move lab use some files of another lab, as their READMEs say.

The labs share the [host Dockerfile](../../tests/shared/host.Dockerfile) and [start.sh](../../tests/shared/start.sh). The MLAG labs also use the [collector config](../../tests/shared/rsyslog.conf).
`tests/shared/start.sh <lab-folder> [age]` builds the host image `mlag-host:local`, exports `CHR_IMAGE`, creates the collector folder and deploys the lab. When a switch's startup config fails to import, for example on a RouterOS release that lacks a setting, it stops the deploy and exits 1 with the switch's error line, because that switch never becomes healthy. It returns when containerlab has deployed the lab, while bonds and MLAG may still be forming. `nw test run` retries the lab's state checks for up to the lab file's `start_deadline_s`, and gives `error` if they do not pass. The deadline is 120 s: Networka reads the CHRs in parallel and answers the RouterOS licence question of a first login as soon as it is asked. Only the MAC-move lab takes the `age` profile.

## Run a lab

Live tests run in the OrbStack VM `mlag-external` (`orb -m mlag-external`), where the repository has the same path.
The host needs Docker, sudo, tcpdump, tshark, ping, nsenter and `tc` from iproute2.
The installed `containerlab` must be built from upstream `main` at commit `b58232c09` or later, as the [root README](../../README.md#containerlab-version) describes. The MLAG topologies take the official `mikrotik/chr` image as `${CHR_IMAGE}` from [tests/shared/chr-image](../../tests/shared/chr-image), the one pin of the campaign version; the VRRP topology pins its own image by digest.
Lab files that check the RouterOS version expect `${CHR_VERSION}`, which [tests/shared/chr-version](../../tests/shared/chr-version) prints from the tag of that pin. `lab_nw` below passes it to `nw test run`, and `nw test check` needs it too: `CHR_VERSION=$(tests/shared/chr-version) uv run --locked nw test check ...`.
`uv.lock` pins a commit from Networka `main`. Networka uses `containerlab stop` and `containerlab start` for power loss. Replay historical runs with the Networka revision that recorded them if their evidence format differs. [Networka lab tests](https://narrowin.github.io/networka/lab-tests/).

Check first what is running and deployed, and touch no lab you did not start.

```sh
pgrep -af "nw test"
sudo containerlab inspect --all
```

Run from the repository root. Each lab README gives `LAB`, `NAME` and `CONFIG`, and the start profile if the lab has one.
The lab inventories explicitly disable strict SSH host-key checking for disposable lab nodes, whose keys change when the lab is redeployed.

```sh
export PATH=/var/tmp/pt1-tools:$PATH  # uv 0.13.10
lab_nw() {
  sudo env -u SSH_AUTH_SOCK "PATH=/usr/sbin:/sbin:$PATH" "UV_PROJECT_ENVIRONMENT=/var/tmp/mlag-lab-venvs$PWD" \
    "CHR_VERSION=$(tests/shared/chr-version)" "MLAG_LACP_FALLBACK=${MLAG_LACP_FALLBACK:-yes}" uv run --locked nw "$@"
}
LAB=tests/small NAME=small-mlag CONFIG=tests/small/lab/devices.yml TEST=bond-member-loss
sudo tests/shared/start.sh "$LAB"
mkdir -p test-results
RUN=$(mktemp -d test-results/run.XXXXXX)
lab_nw test run "$LAB/tests/$TEST.yaml" --lab "$LAB/lab/clab-$NAME" --config "$CONFIG" --save "$RUN"
lab_nw test replay "$RUN/$TEST"
sudo containerlab destroy -t "$LAB/lab/topology.clab.yml" --cleanup
```

`nw test run` exits 0 on pass, 1 on fail and 2 when the result is not verified. `nw test replay` judges the saved evidence again and exits 2 when the result differs from the saved `result.json`.

## Update the README results

Archive the generated `report.md` and `result.json` with the saved `lab.yaml` and `test.yaml` in the lab's `runs/` folder. Keep packet captures and raw device replies in `test-results/`.
List the archived runs in [tests/results.yaml](../../tests/results.yaml) and name the campaign version, Networka revision and test scope in the linked report or lab README.
Generate the README table and its SVG together from the repository root.

```sh
uv run --locked nw test summary tests/results.yaml
```

## Lab calibration

[lab-calibration.yml](../../.github/workflows/lab-calibration.yml) runs and replays every test of one lab on a GitHub-hosted runner through [lab-run.yml](../../.github/workflows/lab-run.yml), the same lab job as release runs. It is started by hand with the lab folder and these optional inputs:

- `image` and `version` run another CHR image than the campaign version, as in a release run; empty `version` takes it from the image tag.
- `mlag-lacp-fallback` sets the bridge `mlag-lacp-fallback` of the MLAG switches to `yes`, the RouterOS default before 7.26rc4, or `no`. Only the Small, Medium and Two-pair labs, the labs that share their startup configs and Small with the layer 3+4 hash read it; another lab stops with `no`.
- `tests` names the tests to run, separated by spaces and without `.yaml`; empty runs every test.

The job summary names the image and the `mlag-lacp-fallback` value. Release runs keep the default `yes`.

```sh
gh workflow run lab-calibration.yml -f lab=small -f mlag-lacp-fallback=no -f tests=switch-reboot \
  -f image="mikrotik/chr:<version>@sha256:<digest>"
```

A local deploy takes the same value from the environment: `sudo env MLAG_LACP_FALLBACK=no tests/shared/start.sh "$LAB"`.

## Release runs

A release run runs every MLAG lab on one new RouterOS release from the stable, long-term or testing channel, one lab per GitHub-hosted runner ([ADR 0021](../adr/0021-the-labs-run-one-campaign-build-and-every-tracked-release-gets-its-own-run.md)).
[release-watch.yml](../../.github/workflows/release-watch.yml) checks the channels daily and starts [release-run.yml](../../.github/workflows/release-run.yml) for every version missing from [tests/releases.yaml](../../tests/releases.yaml). It can also be started by hand with the version, the image as `mikrotik/chr:<version>@sha256:<digest>` and the channel.
A version already in `tests/releases.yaml` runs again only when started with `rerun`; its published results and its entry are then replaced, for example after a test fix.
Each lab job runs [lab-run.yml](../../.github/workflows/lab-run.yml), the same steps as [lab calibration](../../.github/workflows/lab-calibration.yml), with `CHR_IMAGE` and `CHR_VERSION` set to the release instead of the campaign version. The MAC-move lab runs `mac-age-relearn` last, on a second deploy with the `age` profile.
The VRRP lab keeps its own pin and is not part of release runs.
A lab whose switch config or lab checks use a setting that older releases lack names its oldest release, as major.minor, in [tests/releases/needs.yaml](../../tests/releases/needs.yaml): `lacp-strict` needs 7.26 and `mlag-lacp-fallback` 7.25. A release run skips such a lab on an older release; the issue lists it as skipped with the release it needs, and its row or cell leaves the results table.

When every test finished with a verdict, PASS, FAIL or ERROR, the publish job pushes the results to `main`:

- `tests/releases/<version>/<lab>/<test>/` holds the `report.md`, `result.json`, `lab.yaml`, `test.yaml` and switch log `syslog.log` of each test; packet captures never leave the runner.
- `tests/releases/<version>/results.yaml` comes from [tests/releases/results.template.yaml](../../tests/releases/results.template.yaml), and `nw test summary` writes the table into `tests/releases/<version>/README.md` and the chart beside it.
- `tests/releases.yaml` gets the version with `status: tested`.
- [release-index.py](../../.github/scripts/release-index.py) then writes [tests/releases/README.md](../../tests/releases/README.md), the index of every tested release in `tests/releases.yaml`, newest first, with the labs passed fully and the tests passed, failed and not verified from each `result.json`. It also points the link to the newest release in the root README, between the `newest-release` markers, at this version.

A test with verdict ERROR is published as it is: its table cell counts it as an error, and the issue lists it as not verified with its reason.
The run is broken, and publishes nothing, when a lab job failed before it produced results, a test has no `result.json` or a switch log was lost (not saved although its log window started). The issue then says why.
The next daily watch starts an unpublished release again only while it is still the current version of its channel; an unpublished release that a newer one replaced keeps its open issue and needs a manual start of release-run.yml.
Either way the issue `RouterOS <version> release run` gets the result per lab and a link to the workflow run, whose artifacts hold the reports. The issue is closed when the results are published and every test is PASS or FAIL; it stays open while any test is ERROR.
The calibration gate in lab-run.yml still fails a lab job on ERROR, because calibration proves the runner; the publish job runs after it all the same.
The template is the one list of labs that a release run runs. To add a lab, name its folder as a run in a row of the template, and in `needs.yaml` when it uses a setting older releases lack; a new MLAG lab missing there stops the release run before it deploys anything. The index counts every lab that the run published, so it needs no change.
To add another report to release runs, write it into `tests/releases/<version>/` in the step that writes the release results, and add a column to release-index.py if the index should show it.

The publish job pushes as the GitHub App `narrowin-release-runs`, because the `main` ruleset lets no one push directly and `GITHUB_TOKEN` cannot be a ruleset bypass actor. The app is the ruleset's only bot bypass actor.

- The app has the repository permissions Contents read and write, Issues read and write, and Metadata read, and is installed on this repository only.
- The repository variable `RELEASE_APP_ID` holds the app ID and the repository secret `RELEASE_APP_PRIVATE_KEY` holds its private key.
- The job takes a token for this repository with contents and issues write, and commits as the app's bot user `narrowin-release-runs[bot]`.
- Its push starts only the markdownlint check; release-run.yml starts only by hand or from the watch, so a published run cannot start another.
- With `RELEASE_APP_ID` empty, the job still writes the issue, publishes nothing and fails with an error that names the missing variable and secret.

## Add a test

A test is a list of steps. This step from [tests/medium/tests/primary-reboot.yaml](../../tests/medium/tests/primary-reboot.yaml) reboots switch1, waits up to 60 s for the lab state checks to pass again, keeps measuring for 16 s and allows each host stream to stop for at most 5 s.

```yaml
  - name: Reboot switch1
    action:
      reboot: switch1
    # Allow boot and LACP recovery, plus the CHR SSH cooldown if it refuses an early login.
    recovery_deadline_s: 60
    # Continue through the post-boot observation, beyond five fast LACP timeouts.
    hold_s: 16
    max_outage_s:
      host1-to-host2: &reboot-limit 5  # Three fast LACP intervals plus two for forwarding.
      host2-to-host1: *reboot-limit
```

1. Copy the nearest test in the lab's `tests/` folder and change the steps.
2. Write the reason for each limit and hold next to the number in the test file.
3. Run the test live and replay it. The replay must give byte-identical `result.json` and `report.md`.
4. Add the test with its limits to the lab README, and record the verdict from the generated `report.md` with the date, RouterOS and Networka versions and the number of runs.
5. Commit the files by path with a body that says why, what changed, how it was verified and what is not covered. Push to `main` only what has run live.

## Add a lab

1. Choose a new lab name and an unused management subnet `172.30.x.0/24`, with the collector at `.10`. The labs in use take 100 to 103 and 110 to 123.
2. Create the folder `tests/<lab>/` with the subfolders `lab/` and `tests/`.
3. Write the startup config in `lab/` with `protocol-mode=none` on every bridge. Copy the remote logging and the `refresh-collector` scheduler from [tests/small/lab/switch.rsc](../../tests/small/lab/switch.rsc) and set the collector address.
4. Write the topology, `devices.yml`, `host-setup.sh` and `lab.yaml` in `lab/`. The topology binds the collector config as `../../shared/rsyslog.conf`. In `lab.yaml`, check `stp_mode: none` on every bridge and MLAG connected on every peer. Check every host bond member, and set `start_deadline_s: 120` so a test waits for a freshly deployed lab.
5. Start the lab with `tests/shared/start.sh tests/<lab>`. The script reads the lab name from the topology.
6. Add a README in the shape of the other labs.

## Reference

The [Networka lab test guide](https://narrowin.github.io/networka/lab-tests/) describes every lab and test field, every action, the evidence and the replay. State checks use the [Networka intent check format](https://narrowin.github.io/networka/intent/).
