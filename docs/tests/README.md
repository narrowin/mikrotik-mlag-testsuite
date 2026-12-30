# Labs and tests under tests/

Each lab is one folder under `tests/`. The [lab list](../../README.md#labs) in the root README says what each one is; most run with spanning tree off, and the RSTP labs repeat a base lab with RSTP.
Networka runs the tests. This repository holds only the labs, the test files and their limits.

The standalone [VRRP lab](../../tests/vrrp/README.md) uses RouterOS 7.24.7, separate startup configs for its two routers and packet and state checks without a syslog collector.

Each numerical limit is a local acceptance criterion with its reason beside it in the test file; a protocol detection interval is not automatically the longest acceptable outage. See [the limit rationale](../adr/0003-a-test-is-a-yaml-file-and-every-limit-carries-its-reason-next-to-it.md).

MAC ageing and whole-site power loss interrupt hosts on purpose. Reports show the combined interruption allowed for them apart from MAC relearning and power recovery, and every limit still counts for the verdict. The results summary leaves out an intentional interruption within its limit and shows one that breaches it.

## Layout

| File | Job |
| --- | --- |
| `README.md` | Topology, tests, limits with their source, and live verdicts. |
| `lab/topology.clab.yml` | Containerlab topology. It sets the lab name, its own management subnet, the CHR image, the Linux hosts and the `syslog` collector node. |
| `lab/switch.rsc` or `lab/routeros.rsc` | RouterOS startup config for every CHR, with per-node branches on `.ShortName`. It brings the lab into the state the tests need, including the spanning tree mode and remote logging to the collector. |
| `lab/devices.yml` | Networka inventory: device types and the lab logins. Containerlab supplies the addresses. |
| `lab/host-setup.sh` | Bonds, addresses and fixed neighbours of the Linux hosts. Containerlab runs it once per host at deploy. The lab file's bond checks show whether it worked. |
| `lab/lab.yaml` | Streams, state checks run before and after every test, the frame-rate check of every peer link, and the collector file `syslog/switches.log`. The MAC-move lab has two lab files, `direct-lab.yaml` and `link-lab.yaml`, and the lab with one MAC on two MLAG bonds has `lab.yaml` and `duplicate-burst-lab.yaml`. |
| `tests/*.yaml` | One test each. The `lab` field names the lab file relative to the test file, for example `../lab/lab.yaml`. |

Containerlab writes the running lab to `lab/clab-<name>/`, which the root `.gitignore` ignores.
The variant labs, such as the RSTP and strict labs, use some files of another lab, as their READMEs say.

The labs share the [host Dockerfile](../../tests/shared/host.Dockerfile) and [start.sh](../../tests/shared/start.sh). The MLAG labs also use the [collector config](../../tests/shared/rsyslog.conf).
`tests/shared/start.sh <lab-folder> [age]` builds the host image `mlag-host:local`, exports `CHR_IMAGE`, creates the collector folder and deploys the lab. When a switch's startup config fails to import, for example on a RouterOS release that lacks a setting, it stops the deploy and exits 1 with the switch's error line, because that switch never becomes healthy. It returns when containerlab has deployed the lab, while bonds and MLAG may still be forming. `nw test run` retries the lab's state checks for up to the lab file's `start_deadline_s`, and gives `error` if they do not pass. The deadline is 120 s: Networka reads the CHRs in parallel and answers the RouterOS licence question of a first login as soon as it is asked. Only the MAC-move lab takes the `age` profile.

## Run a lab

These steps run any lab on a Linux machine. For a first run, the [quick start](../../README.md#quick-start) gives the same steps for the Small lab.
The machine needs Docker, sudo, uv, tcpdump, tshark 4.4 or newer, ping, nsenter and `tc` from iproute2.
The maintainers use the OrbStack VM `mlag-external` (`orb -m mlag-external`), where the repository has the same path. Only there, first run `export PATH=/var/tmp/pt1-tools:$PATH` to use its uv 0.13.10.

The installed `containerlab` must be built from upstream `main` at commit `b58232c09` or later, as the [root README](../../README.md#containerlab-version) describes. The MLAG topologies and the three single-switch VRRP controls take the official `mikrotik/chr` image as `${CHR_IMAGE}` from [tests/shared/chr-image](../../tests/shared/chr-image). The standalone VRRP topology pins its own image by digest.

Lab files that check the RouterOS version expect `${CHR_VERSION}`, which [tests/shared/chr-version](../../tests/shared/chr-version) prints from the tag of that pin. `lab_nw` below passes it to `nw test run`, and `nw test check` needs it too: `CHR_VERSION=$(tests/shared/chr-version) uv run --locked nw test check "$LAB"/tests/*.yaml --config "$CONFIG"`.

Run `uv sync --locked` to install the [Networka revision pinned by this branch](../../uv.lock). Networka uses `containerlab stop` and `containerlab start` for power loss. Replay historical runs with the Networka revision that recorded them if their evidence format differs. [Networka lab tests](https://narrowin.github.io/networka/lab-tests/).

Check first what is running and deployed, and touch no lab you did not start.

```sh
pgrep -af "nw test"
sudo containerlab inspect --all
```

Run from the repository root. Each lab README gives `LAB`, `NAME` and `CONFIG`, and the start profile if the lab has one.
The lab inventories explicitly disable strict SSH host-key checking for disposable lab nodes, whose keys change when the lab is redeployed.

```sh
lab_nw() {
  sudo env -u SSH_AUTH_SOCK "PATH=/usr/sbin:/sbin:$PATH" "UV_PROJECT_ENVIRONMENT=/var/tmp/mlag-lab-venvs$PWD" \
    "CHR_VERSION=$(tests/shared/chr-version)" "MLAG_LACP_FALLBACK=${MLAG_LACP_FALLBACK:-}" uv run --locked nw "$@"
}
LAB=tests/small NAME=small-mlag CONFIG=tests/small/lab/devices.yml TEST=bond-member-loss
sudo tests/shared/start.sh "$LAB"
mkdir -p test-results
RUN=$(mktemp -d test-results/run.XXXXXX)
lab_nw test run "$LAB/tests/$TEST.yaml" --lab "$LAB/lab/clab-$NAME" --config "$CONFIG" --save "$RUN"
lab_nw test replay "$RUN/$TEST"
sudo containerlab destroy -t "$LAB/lab/topology.clab.yml" --cleanup
```

`nw test run` exits 0 on pass, 1 on fail and 2 when the result is not verified. `nw test replay` judges the saved evidence again with the same exit codes, and exits 2 when it does not reproduce the saved `result.json` and `report.md`.

## Update the README results

Archive the generated `report.md` and `result.json` with the saved `lab.yaml` and `test.yaml` in the lab's `runs/` folder. Keep packet captures and raw device replies in `test-results/`.
List the archived runs in [tests/results.yaml](../../tests/results.yaml) and name the campaign version, Networka revision and test scope in the linked report or lab README.
Generate the README table and its SVG together from the repository root.

```sh
uv run --locked nw test summary tests/results.yaml
```

## How to verify link saturation

Check both directions at each bond member before the fault. A bond can report that it collects and distributes while every stream uses the other cable. A successful exchange between the endpoints alone cannot show which member carried it.

- In [Small with the layer 3+4 hash](../../tests/small-l34/README.md#streams), the Linux hosts select different cables using ICMP identifiers and TCP and UDP port pairs. Six ping streams and twelve transport streams cover the three host pairs through each switch. During Baseline, Networka checks the path of every ping stream, UDP datagram and TCP payload in both directions. Open the path results in the report to see which cables carried the traffic.
- In [Two-pair](../../tests/two-pair/tests/reboot-a-secondary-cables-down.yaml), a second source address selects the path through the MLAG secondaries. Requests and replies must appear on the two host cables and the inter-pair cable of each path.
- In [Small with two independent hosts](../../tests/small-shared-mac-bystanders/README.md), host4 and host5 exercise both switches. The senders with a shared MAC deliberately use a selected ingress. Spreading their traffic over both switches would change the experiment.

These are low-rate checks. See [the coverage exceptions](../../tests/releases/7.26rc4-rerun-20261226/README.md#which-bond-members-carry-traffic) before assuming a different lab exercises every cable.

## Lab calibration

The [heartbeat comparison](2026-12-30-mlag-heartbeat.md) measures whether a sync storm continues after peer traffic resumes, with and without an observed MLAG session reset.

The [29 December 2026 calibration](2026-12-29-mlag-calibration.md) compares cable behaviour on reboot, silent bond members and duplicate MAC bursts on RouterOS 7.26rc4.

The [follow-up measurements](2026-12-29-mlag-follow-up.md) compare strict LACP settings and check whether a duplicate MAC burst interrupts traffic between two other hosts.

The [recovery measurements](2026-12-29-mlag-recovery.md) separate carrier return from forwarding, count sync frames after both senders stop, time duplicate delivery during a reboot and verify TCP and UDP paths.

The [VRRP and paused peer measurements](2026-12-29-mlag-vrrp-freeze.md) compare a backup reboot with a cable return and show how strict LACP and the minimum number of active links affect forwarding during two faults with carrier up.

The [VRRP frame captures](2026-12-29-vrrp-delayed-arp.md) identify the gratuitous ARP that moved the virtual MAC after the router returned to the backup role.

The [secondary reboot measurements](2026-12-29-mlag-rejoin.md) separate failover from rejoin and compare strict LACP on each set of switch bonds with a change to Linux receive behavior.

The [VRRP tests without MLAG](2026-12-29-vrrp-without-mlag.md) separate the late ARP from its effect on pings to the virtual address.

[Lab calibration](../../.github/workflows/lab-calibration.yml) resolves the current [RouterOS testing build](https://upgrade.mikrotik.com/routeros/NEWESTa7.testing) and checks that the [CHR testing tag](https://hub.docker.com/v2/repositories/mikrotik/chr/tags/testing) and the version tag have the same digest. The job stops if the two disagree. For a comparison, keep the same build and digest throughout. If testing changes, start a new comparison.

[Lab run](../../.github/workflows/lab-run.yml) starts a fresh lab for each selected test on a GitHub-hosted runner. [The deployment script](../../tests/shared/lab-deployment.sh) selects the wiring and MAC ageing timer, then removes that deployment after the test and replay. Replay checks the same evidence. For an independent measurement, start another calibration.

Choose the lab folder with `lab`. The remaining inputs are optional.

- `image` and `version` stop the run if the current testing image or version differs from the value you supplied.
- `mlag-lacp-fallback` is `default`, `yes` or `no` for the bridge `mlag-lacp-fallback` of the MLAG switches. With `yes` or `no`, the labs write that value. With `default`, the labs on the startup configs of Small, Medium and Two-pair leave the setting out and keep the RouterOS default, which is `yes` before 7.26rc4 and `no` from it on; the MAC-move, bonded peer link and layer 3+4 hash labs write `yes`. The [Small lab with two independent hosts](../../tests/small-shared-mac-bystanders/README.md) writes `no` by default. The Large lab and the VRRP labs without MLAG do not read the input and stop with `yes` or `no`.
- `mlag-heartbeat` selects the [heartbeat experiments](../../tests/small-shared-mac-bystanders/README.md#compare-heartbeat-timeouts) in `small-shared-mac-bystanders` at `1s` or `5s`. Leave it empty for the ordinary tests.
- `tests` names the tests to run, separated by spaces and without `.yaml`. An empty value runs every test in the selected group.
- `diagnose` prints packet-path, firewall, AppArmor and collector facts to the job log.

The job summary names the image and the `mlag-lacp-fallback` input. Release runs use `default`.

```sh
gh workflow run lab-calibration.yml -f lab=small -f mlag-lacp-fallback=no -f tests=switch-reboot
```

A local deploy and `lab_nw` take the same value from the environment. Export it before you start the lab, because the layer 3+4 hash lab checks it during the test too:

```sh
export MLAG_LACP_FALLBACK=no
sudo env MLAG_LACP_FALLBACK="$MLAG_LACP_FALLBACK" tests/shared/start.sh "$LAB"
```

## Release runs

A release run runs every MLAG lab on one new RouterOS release from the stable, long-term or testing channel, one lab per GitHub-hosted runner ([ADR 0021](../adr/0021-the-labs-run-one-campaign-build-and-every-tracked-release-gets-its-own-run.md)).
[release-watch.yml](../../.github/workflows/release-watch.yml) checks the channels daily and starts [release-run.yml](../../.github/workflows/release-run.yml) for every version missing from [tests/releases.yaml](../../tests/releases.yaml). It can also be started by hand with the version, the image as `mikrotik/chr:<version>@sha256:<digest>` and the channel.
A version already in `tests/releases.yaml` runs again only when started with `rerun`; its published results and its entry are then replaced, for example after a test fix.

Each release job uses [the same per-test deployment](../../.github/workflows/lab-run.yml) with the release image. Only `mac-age-relearn` uses the `age` profile. The [duplicate MAC burst tests](../../tests/small-shared-mac/README.md#burst-duration-and-ingress) select the ingress peer separately for each deployment.

The four VRRP labs without an MLAG pair stay outside MLAG release runs. The standalone VRRP lab keeps its own pin. [VRRP on a plain bridge](../../tests/vrrp-plain/README.md), [VRRP on router bridges](../../tests/vrrp-bridge/README.md) and [VRRP with local LACP](../../tests/vrrp-lacp/README.md) use the testing image selected by lab calibration. Leave the MLAG fallback input at `default` for all three controls.

A lab whose switch config or lab checks use a setting that older releases lack names its oldest release, as major.minor, in [tests/releases/needs.yaml](../../tests/releases/needs.yaml): `lacp-strict` needs 7.26 and `mlag-lacp-fallback` 7.25. A release run skips such a lab on an older release; the issue lists it as skipped with the release it needs, and its row or cell leaves the results table.

When every test finished with a verdict, PASS, FAIL or ERROR, the publish job pushes the results to `main`:

- `tests/releases/<version>/<lab>/<test>/` holds the `report.md`, `result.json`, `lab.yaml`, `test.yaml` and switch log `syslog.log` of each test; packet captures never leave the runner.
- `tests/releases/<version>/results.yaml` comes from [tests/releases/results.template.yaml](../../tests/releases/results.template.yaml), and `nw test summary` writes the table into `tests/releases/<version>/README.md` and the chart beside it.
- `tests/releases.yaml` gets the version with `status: tested`.
- [release-index.py](../../.github/scripts/release-index.py) then writes [tests/releases/README.md](../../tests/releases/README.md), the index of every tested release in `tests/releases.yaml`, newest first, with the labs passed fully and the tests passed, failed and not verified from each `result.json`. It also points the link to the newest release in the root README, between the `newest-release` markers, at this version.

A test with verdict ERROR is published as it is: its table cell counts it as an error, and the issue lists it as not verified with its reason.
The run is broken, and publishes nothing, when a lab job failed before it produced results, a test has no `result.json`, a replay disagrees with its run or a switch log was lost (not saved although its log window started). A replay disagrees when its exit code differs from the run's or when it does not reproduce the saved `result.json` and `report.md`, also when both exit 2. The issue then says why.
The next daily watch starts an unpublished release again only while it is still the current version of its channel; an unpublished release that a newer one replaced keeps its open issue and needs a manual start of release-run.yml.
Either way the issue `RouterOS <version> release run` gets the result per lab and a link to the workflow run, whose artifacts hold the reports. The issue is closed when the results are published and every test is PASS or FAIL; it stays open while any test is ERROR.
The calibration gate in lab-run.yml still fails a lab job on ERROR, because calibration proves the runner, and it fails every lab job whose replay disagrees with its run; the publish job runs after it all the same.
The template is the one list of labs that a release run runs. To add a lab, name its folder as a run in a row of the template, and in `needs.yaml` when it uses a setting older releases lack; a new MLAG lab missing there stops the release run before it deploys anything. The index counts every lab that the run published, so it needs no change.
To add another report to release runs, write it into `tests/releases/<version>/` in the step that writes the release results, and add a column to release-index.py if the index should show it.

The publish job pushes as the GitHub App `narrowin-release-runs`, because the `main` ruleset lets no one push directly and `GITHUB_TOKEN` cannot be a ruleset bypass actor. The app is the ruleset's only bot bypass actor.

- The app has the repository permissions Contents read and write, Issues read and write, and Metadata read, and is installed on this repository only.
- The repository variable `RELEASE_APP_ID` holds the app ID and the repository secret `RELEASE_APP_PRIVATE_KEY` holds its private key.
- The job takes a token for this repository with contents and issues write, and commits as the app's bot user `narrowin-release-runs[bot]`.
- Its push starts only the markdownlint check; release-run.yml starts only by hand or from the watch, so a published run cannot start another.
- With `RELEASE_APP_ID` empty, the job still writes the issue, publishes nothing and fails with an error that names the missing variable and secret.

## Add a test

A test is a list of steps. This step from [tests/medium/tests/primary-reboot.yaml](../../tests/medium/tests/primary-reboot.yaml) reboots switch1, waits up to 60 s for the lab state checks to pass again, keeps measuring for 16 s, allows each stream that crosses switch1 an outage of at most 5 s and allows the stream around it none. The excerpt shortens the comments and leaves out the `expected` text.

```yaml
  - name: Reboot switch1
    action:
      reboot: switch1
    # Allow boot and LACP recovery, plus the CHR SSH cooldown if it refuses an early login.
    recovery_deadline_s: 60
    # Continue beyond five fast LACP timeouts.
    hold_s: 16
    max_outage_s:
      host1-to-host2: &reboot-limit 5  # Local availability limit, not a RouterOS maximum.
      host2-to-host1: *reboot-limit
      host1-via-switch1-to-host2: *reboot-limit
      host1-via-switch2-to-host2: 0  # Does not cross the rebooting switch.
```

1. Copy the nearest test in the lab's `tests/` folder and change the steps.
2. Write the reason for each limit and hold next to the number in the test file.
3. Run the test live and replay it. The replay must give byte-identical `result.json` and `report.md`.
4. Add the test with its limits to the lab README, and record the verdict from the generated `report.md` with the date, RouterOS and Networka versions and the number of runs.
5. Commit the files by path with a body that says why, what changed, how it was verified and what is not covered. Open a pull request to `main`, and include only tests that have run live.

## Add a lab

1. Choose a new lab name and an unused management subnet `172.30.x.0/24`, with the collector at `.10`. The labs in use take 100 to 104 and 110 to 123.
2. Create the folder `tests/<lab>/` with the subfolders `lab/` and `tests/`.
3. Write the startup config in `lab/` with `protocol-mode=none` on every bridge. Copy the remote logging and the `refresh-collector` scheduler from [tests/small/lab/switch.rsc](../../tests/small/lab/switch.rsc) and set the collector address.
4. Write the topology, `devices.yml`, `host-setup.sh` and `lab.yaml` in `lab/`. The topology binds the collector config as `../../shared/rsyslog.conf`. In `lab.yaml`, check `stp_mode: none` on every bridge and MLAG connected on every peer. Check every host bond member, and set `start_deadline_s: 120` so a test waits for a freshly deployed lab. Add a `frame_rate` entry for every peer link with the 300-frame limit of the other labs, so that every test fails on an MLAG sync storm ([finding](../findings/one-mac-on-two-mlag-bonds.md)). In a lab whose hosts share a MAC, allow the 300 frames in any second instead of any 10 s ([reason](../../tests/small-shared-mac/README.md#the-limits)).
5. Start the lab with `sudo tests/shared/start.sh tests/<lab>`. The script reads the lab name from the topology.
6. Add a README in the shape of the other labs, and a row in the [lab list](../../README.md#labs).
7. Add the lab to the [release run template](#release-runs).

## Reference

The [Networka lab test guide](https://narrowin.github.io/networka/lab-tests/) describes every lab and test field, every action, the evidence and the replay. State checks use the [Networka intent check format](https://narrowin.github.io/networka/intent/).
