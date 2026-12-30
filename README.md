# MikroTik MLAG test suite

This suite measures how long traffic stops when a switch or link fails in a MikroTik MLAG pair. With multi-chassis link aggregation (MLAG), a server or switch connects to two MikroTik switches over one bonded link and stays connected when one of them fails. The suite builds virtual MLAG networks and breaks them in one way at a time. A test reboots a switch, cuts its power, takes a cable down or delays or drops traffic on a cable. Packet captures then show how long traffic stopped. The main finding on RouterOS 7.26beta7 is that [an MLAG bond whose bond member has no LACP partner keeps forwarding](docs/findings/mlag-bond-without-lacp-partner-keeps-forwarding.md): frames loop back to their sender, and traffic between two MLAG pairs stops while one MLAG primary reboots. On 7.25.3 and 7.26rc4, [one MAC on two MLAG bonds starts a storm of sync frames on the peer link](docs/findings/one-mac-on-two-mlag-bonds.md). About 1 s of it started a storm in 7 of 9 runs on 7.25.3 and in 1 of 3 on 7.26rc4, and it could still run more than two minutes later. All measured RouterOS behaviour is in the [findings](docs/findings/README.md).

The labs run RouterOS itself. MikroTik publishes the Cloud Hosted Router (CHR) as an official container image, [`mikrotik/chr`](https://hub.docker.com/r/mikrotik/chr) on Docker Hub, for amd64 and arm64. Each container runs the full CHR in a QEMU virtual machine, so the tests exercise RouterOS's own bridge, LACP and MLAG code. Switch-chip offload on CRS hardware is not covered. Local MLAG labs default to the [campaign image](tests/shared/chr-image). [GitHub lab calibration](docs/tests/README.md#lab-calibration) uses the current RouterOS testing build. Each release run records its own image.

[Containerlab](https://containerlab.dev) runs that image with its [`mikrotik_chr` kind](https://containerlab.dev/manual/kinds/mikrotik_chr/). Each lab is one folder under [`tests/`](docs/tests/README.md) with a Containerlab topology, one RouterOS startup config and one YAML file per test. [Networka](https://narrowin.github.io/networka/) runs the tests with `nw test run`. It sends numbered pings every 100 ms between the test hosts and compares each outage with the limit in the test file.

The old `mlag-lab` suite was removed. Its code, and how `results/` was produced, are in git history at commit [`95c7482`](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/95c7482).

[Run a lab](#quick-start), [see the results](#results) or read the [documentation](docs/README.md).

## What the tests check

- **Outage:** the outage of every stream stays within the limit in the test file. [How an outage is measured](docs/adr/0009-outage-is-measured-from-numbered-pings-every-100-ms-captured-at-both-ends.md)
- **Traffic on bond members** — Most tests check which cables carry the named pings before a fault. The layer 3+4 hash lab also places TCP and UDP streams on both cables of each host. [Which bond members carry traffic, and the exceptions](tests/releases/7.26rc4-rerun-20261226/README.md#which-bond-members-carry-traffic)
- **MLAG sync frames** — Each peer link allows up to 300 frames in any second in the two labs with a shared MAC and up to 300 in any 10 seconds elsewhere. [How the tests detect a storm](docs/findings/one-mac-on-two-mlag-bonds.md#how-the-tests-find-it)

## Results

<!-- results:start -->
![Worst outage per lab and spanning tree configuration, against its limit](docs/diagrams/results-worst-outage.svg)

Spanning tree off means `protocol-mode=none`. Root placement columns use RSTP unless the row says MSTP. Pair A is the RSTP root in the two-pair lab. Rows without a date use the 28 November 2026 RouterOS 7.26beta7 campaign with Networka 0.5.2+chr.5. Small and Small strict show round 1 of five. The dated rows link to their RouterOS version and test scope, one ping every 100&nbsp;ms per stream.

| Lab | Topology | Spanning tree off | MLAG pair root | Access switch root | Worst outage, Spanning tree off | Worst outage, MLAG pair root | Worst outage, Access switch root |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [Small](tests/small/README.md) | One MLAG pair | ![PASS](docs/diagrams/result-pass.svg "PASS") 3&nbsp;of&nbsp;4, 1&nbsp;error | ![PASS](docs/diagrams/result-pass.svg "PASS") [3&nbsp;of&nbsp;4, 1&nbsp;error](tests/small-rstp/README.md) | not run | 2.29–2.51&nbsp;s of&nbsp;4&nbsp;s, Cable host1 to switch2 back, host1&nbsp;→&nbsp;host2 | 2.29–2.50&nbsp;s of&nbsp;4&nbsp;s, Cable host1 to switch2 back, host1&nbsp;→&nbsp;host2 | — |
| [Small strict](tests/small-strict/README.md) | One MLAG pair + `lacp-strict` | ![PASS](docs/diagrams/result-pass.svg "PASS") 3&nbsp;of&nbsp;4, 1&nbsp;error | not run | not run | 0.93–1.14&nbsp;s of&nbsp;4&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host3 | — | — |
| [Small with MAC-move host](tests/small-mac-move/README.md) | One MLAG pair + MAC-move host | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 9&nbsp;of&nbsp;11, 1&nbsp;error | not run | not run | 2.92–3.13&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 | — | — |
| [Medium](tests/medium/README.md) | One MLAG pair + access switch | ![PASS](docs/diagrams/result-pass.svg "PASS") 5&nbsp;of&nbsp;5 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") [2&nbsp;of&nbsp;5](tests/medium-rstp/README.md) | ERROR [0&nbsp;of&nbsp;5, 5&nbsp;errors](tests/medium-rstp-access-root/README.md) | 2.71–2.92&nbsp;s of&nbsp;5&nbsp;s, Reboot switch2, host1&nbsp;→&nbsp;host2 | 34.53–34.74&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 | — |
| [Two-pair](tests/two-pair/README.md) | Two MLAG pairs | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") [3&nbsp;of&nbsp;6](tests/two-pair-rstp/README.md) | not run | 16.59–16.80&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-b1, host1&nbsp;→&nbsp;host2 | 22.84–23.04&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-b1, host1&nbsp;→&nbsp;host2 | — |
| [Two-pair strict](tests/two-pair-strict/README.md) | Two MLAG pairs + `lacp-strict` | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | not run | not run | 19.15–19.36&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host1&nbsp;→&nbsp;host2 | — | — |
| [Large](tests/large/README.md) | Two sites, four MLAG pairs | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | not run | not run | 19.68–19.89&nbsp;s of&nbsp;5&nbsp;s, Reboot dc2-core1, dc2-traffic&nbsp;→&nbsp;dc1-traffic | — | — |
| [Small bonded peer link (6 Dec)](tests/small-bonded-peer-link/README.md) | One MLAG pair, two peer link members, 7.26beta7 | ![PASS](docs/diagrams/result-pass.svg "PASS") 1&nbsp;of&nbsp;1 | not run | not run | 2.85–3.07&nbsp;s of&nbsp;5&nbsp;s, Reboot the primary with one peer bond member down, host1&nbsp;→&nbsp;host2 | — | — |
| [Small bonded peer link, production (9 Dec)](tests/small-bonded-peer-link-production/README.md) | Peer bond `lacp-rate=30secs lacp-strict=no min-links=0`, 7.26rc1 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;2 | not run | not run | 75.86–81.17&nbsp;s of&nbsp;4&nbsp;s, ether6 loses every frame, 0 to 10 s, mac-move-host&nbsp;→&nbsp;host1 | — | — |
| [Two-pair strict, min-links=0 (6 Dec)](tests/two-pair-strict/min-links-comparison.md) | Two MLAG pairs, `lacp-strict=yes min-links=0`, 7.26beta7 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") [0&nbsp;of&nbsp;8](tests/two-pair-strict/power-loss-rstp-comparison.md#power-loss-with-spanning-tree-off) | ![FAIL](docs/diagrams/result-fail.svg "FAIL") [0&nbsp;of&nbsp;9](tests/two-pair-strict/power-loss-rstp-comparison.md#reboot-with-rstp) | not run | 19.14–19.35&nbsp;s of&nbsp;5&nbsp;s, switch-b1 power restored, host2&nbsp;→&nbsp;host1 | 24.21–24.41&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host1&nbsp;→&nbsp;host2 | — |
| [Two-pair strict, min-links=1 (6 Dec)](tests/two-pair-strict/min-links-comparison.md) | Two MLAG pairs, `lacp-strict=yes min-links=1`, 7.26beta7 | ![PASS](docs/diagrams/result-pass.svg "PASS") [8&nbsp;of&nbsp;8](tests/two-pair-strict/power-loss-rstp-comparison.md#power-loss-with-spanning-tree-off) | ![FAIL](docs/diagrams/result-fail.svg "FAIL") [6&nbsp;of&nbsp;9](tests/two-pair-strict/power-loss-rstp-comparison.md#reboot-with-rstp) | not run | 3.02–3.23&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-b2, host2&nbsp;→&nbsp;host1 | 21.04–21.24&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host2&nbsp;→&nbsp;host1 | — |
| [Medium RSTP reboot (6 Dec)](tests/medium/runs/live-20261206-rstp-root-placement/README.md) | One MLAG pair + access switch, 7.26beta7 | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | ERROR 0&nbsp;of&nbsp;1, 1&nbsp;error | — | 18.65–18.86&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 | — |
| [Medium RSTP reboot, timer control (6 Dec)](tests/medium/runs/live-20261206-rstp-root-placement/README.md) | Medium with `point-to-point=no` on the access uplink, 7.26beta7 | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | — | 14.51–14.72&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 | 8.98–9.19&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 |
| [Two-pair LTS, min-links=0 (6 Dec)](tests/two-pair/runs/live-20261206-lts/README.md) | Two MLAG pairs, `min-links=0`, 7.24.7 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;8, 4&nbsp;errors | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;8, 4&nbsp;errors | not run | 28.11–28.32&nbsp;s of&nbsp;5&nbsp;s, switch-b2 power restored, host1&nbsp;→&nbsp;host2 | 30.03–30.24&nbsp;s of&nbsp;5&nbsp;s, switch-b2 power restored, host1&nbsp;→&nbsp;host2 | — |
| [Two-pair LTS, min-links=1 (6 Dec)](tests/two-pair/runs/live-20261206-lts/README.md) | Two MLAG pairs, `min-links=1`, 7.24.7 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;8, 4&nbsp;errors | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;8, 4&nbsp;errors | not run | 29.11–29.31&nbsp;s of&nbsp;5&nbsp;s, switch-b2 power restored, host2&nbsp;→&nbsp;host1 | 29.23–29.44&nbsp;s of&nbsp;5&nbsp;s, switch-a2 power restored, host2&nbsp;→&nbsp;host1 | — |
| [Two-pair 7.25.2, min-links=0 (6 Dec)](tests/two-pair/runs/live-20261206-7252/README.md) | Two MLAG pairs, primary reboot and power loss, 7.25.2 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;4 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;4 | not run | 22.49–22.70&nbsp;s of&nbsp;5&nbsp;s, switch-a1 power restored, host1&nbsp;→&nbsp;host2 | 25.63–25.83&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host2&nbsp;→&nbsp;host1 | — |
| [Two-pair 7.25.2, min-links=1 (6 Dec)](tests/two-pair/runs/live-20261206-7252/README.md) | Two MLAG pairs, primary reboot and power loss, 7.25.2 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;4 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;4 | not run | 21.97–22.18&nbsp;s of&nbsp;5&nbsp;s, switch-a1 power restored, host2&nbsp;→&nbsp;host1 | 26.92–27.13&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host2&nbsp;→&nbsp;host1 | — |
| [Medium RSTP reboot (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#root-placement) | Default rapid negotiation, 7.26beta8 | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | ERROR 0&nbsp;of&nbsp;1, 1&nbsp;error | — | 21.60–21.81&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 | — |
| [Medium RSTP timer control (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#root-placement) | Access uplink `point-to-point=no`, 7.26beta8 | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | ![PASS](docs/diagrams/result-pass.svg "PASS") 1&nbsp;of&nbsp;1 | — | 19.67–19.87&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | 2.92–3.12&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 |
| [Medium MSTP reboot (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#root-placement) | Default rapid negotiation, 7.26beta8 | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | ERROR 0&nbsp;of&nbsp;1, 1&nbsp;error | — | 12.91–13.11&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | — |
| [Medium MSTP timer control (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#root-placement) | Access uplink `point-to-point=no`, 7.26beta8 | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | — | 15.00–15.20&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 | 21.52–21.73&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 |
| [Medium RSTP fallback yes (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#access-root-faults) | Access root, `mlag-lacp-fallback=yes`, 7.26beta8 | not run | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 1&nbsp;of&nbsp;3 | — | — | 21.68–21.88&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 |
| [Medium RSTP power and member tests (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#access-root-faults) | Access root, `mlag-lacp-fallback=no`, 7.26beta8 | not run | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 1&nbsp;of&nbsp;2 | — | — | 17.63–17.83&nbsp;s of&nbsp;4&nbsp;s, Primary access uplink member back, host1&nbsp;→&nbsp;host2 |
| [Medium RSTP reboot, fallback no (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#access-root-faults) | Access root, `mlag-lacp-fallback=no`, 7.26beta8 | not run | not run | ![PASS](docs/diagrams/result-pass.svg "PASS") 1&nbsp;of&nbsp;1 | — | — | 2.60–2.81&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host2&nbsp;→&nbsp;host1 |
| [Medium RSTP reboot repeat, fallback no (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#access-root-faults) | Access root, `mlag-lacp-fallback=no`, 7.26beta8 | not run | not run | ![PASS](docs/diagrams/result-pass.svg "PASS") 1&nbsp;of&nbsp;1 | — | — | 2.19–2.40&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 |
| [Medium RSTP edge yes (6 Dec)](tests/medium/runs/live-20261206-726beta8/README.md#forced-edge-on-the-access-uplink) | Access uplink `edge=yes`, 7.26beta8 | not run | not run | ERROR 0&nbsp;of&nbsp;2, 2&nbsp;errors | — | — | — |
| [Medium RSTP cable reconnect (7 Dec)](tests/medium/runs/live-20261207-7252-uplink-reconnect/README.md) | Access root, `mlag-lacp-fallback=no`, 7.25.2 | not run | not run | ![FAIL](docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | — | — | 17.91–18.12&nbsp;s of&nbsp;4&nbsp;s, Primary access uplink cable reconnected, host1&nbsp;→&nbsp;host2 |

The values are generated with `nw test summary tests/results.yaml` from the runs that [tests/results.yaml](tests/results.yaml) lists. Outages exceeding their limits are highlighted first; among those, the longest upper bound is shown. With no limit breach, the longest valid outage is shown. Intentional host interruptions within their combined limits are shown separately in each run report and excluded from this comparison; breaches remain eligible and are labelled.
<!-- results:end -->

The table counts every verdict. The worst-outage columns and chart use measured bounds that Networka could judge. The linked reports include diagnostic ranges and recovery deadlines.

A release run runs every MLAG lab that the release supports once on a new RouterOS release from the stable, long-term or testing channel and publishes its results apart from this table, whose undated rows are still the 7.26beta7 campaign of 28 November 2026. The campaign version that a run without a named image uses is RouterOS 7.26rc4 since 26 December 2026. [Release runs](tests/releases/README.md) lists every tested release with its counts; the newest is <!-- newest-release:start -->[RouterOS 7.26rc4](tests/releases/7.26rc4/README.md)<!-- newest-release:end -->.

[results/](results/README.md) is the frozen result of the old `mlag-lab` suite and is not regenerated.

## Quick start

Start with the [Small lab](tests/small/README.md): two CHRs as the MLAG pair, joined by the peer link, and three Linux hosts bonded to both with LACP.

### What you need

- A Linux host with Docker, sudo, tcpdump, tshark 4.4 or newer, ping, nsenter and `tc` from iproute2. `nw test run` and `nw test replay` stop at once with an older tshark. On a Mac with Apple Silicon, use a Linux VM such as one in [OrbStack](https://orbstack.dev/download).
- [uv](https://docs.astral.sh/uv/) and [Git](https://git-scm.com/install/).
- [Containerlab 0.84.0](#containerlab-version).

### Run a test

Clone the repository, then start the lab from its root. Run every later command from there too.

```sh
git clone https://github.com/narrowin/mikrotik-mlag-testsuite.git
cd mikrotik-mlag-testsuite
sudo tests/shared/start.sh tests/small
```

`start.sh` returns when containerlab has deployed the lab, while bonds and MLAG may still be forming. `nw test run` then retries the lab's state checks for up to the lab file's `start_deadline_s`, 120 s, before it starts the test.

Then run the cable test and replay it. `nw test run` runs as root because it captures packets in the lab containers. `lab_nw` passes your `PATH` to sudo so that root finds uv and `tc`. It drops `SSH_AUTH_SOCK`, so the switches see the lab password and not every key of a forwarded SSH agent, which RouterOS rejects with too many authentication failures. It keeps the Python environment outside the checkout, so root does not own a `.venv` in it. It sets `CHR_VERSION`, the RouterOS version of the campaign image, which the lab files that check the version read.

```sh
lab_nw() {
  sudo env -u SSH_AUTH_SOCK "PATH=/usr/sbin:/sbin:$PATH" "UV_PROJECT_ENVIRONMENT=/var/tmp/mlag-lab-venvs$PWD" \
    "CHR_VERSION=$(tests/shared/chr-version)" uv run --locked nw "$@"
}
mkdir -p test-results
RUN=$(mktemp -d test-results/run.XXXXXX)
lab_nw test run tests/small/tests/bond-member-loss.yaml --lab tests/small/lab/clab-small-mlag \
  --config tests/small/lab/devices.yml --save "$RUN"
lab_nw test replay "$RUN/bond-member-loss"
```

`nw test run` exits 0 on pass, 1 on fail and 2 when the result is not verified. `nw test replay` judges the saved evidence again with the same exit codes, and exits 2 when it does not reproduce the saved `result.json` and `report.md`. This test passed in all five [28 November 2026 rounds](tests/small/README.md#live-runs). Each test writes `report.md`, `result.json`, the captures and the switch log `syslog.log` into a folder named after the test inside `$RUN`. The other Small tests are listed in the [Small lab README](tests/small/README.md#commands).

Remove the lab when you are done.

```sh
sudo containerlab destroy -t tests/small/lab/topology.clab.yml --cleanup
```

### Containerlab version

Install [containerlab 0.84.0](https://github.com/srl-labs/containerlab/releases/tag/v0.84.0) for Linux. On Debian or Ubuntu with the GitHub CLI, run the following commands in an empty directory.

```sh
package="containerlab_0.84.0_linux_$(dpkg --print-architecture).deb"
gh release download v0.84.0 --repo srl-labs/containerlab --pattern "$package" --pattern checksums.txt
sha256sum --check --ignore-missing checksums.txt && sudo apt-get install "./$package"
containerlab version
```

Check that `containerlab version` reports 0.84.0. If it still shows the previous build, run `type -a containerlab` and check whether the binary you installed in `/usr/local/bin` takes precedence over the package.

Recreate labs deployed with the earlier build. Containerlab 0.84.0 names the RouterOS management VRF `clab-mgmt` and leaves existing nodes on `mgmt`. The MLAG startup configs use `clab-mgmt` to send switch logs to the collector on first boot and after a reboot.

The MLAG topologies take the official [`mikrotik/chr`](https://hub.docker.com/r/mikrotik/chr) image as `${CHR_IMAGE}`; `tests/shared/start.sh` exports it from [`tests/shared/chr-image`](tests/shared/chr-image), which holds the tag and digest of the campaign version ([ADR 0020](docs/adr/0020-labs-run-on-upstream-containerlab-and-the-official-chr-image.md), [ADR 0021](docs/adr/0021-the-labs-run-one-campaign-build-and-every-tracked-release-gets-its-own-run.md)). A version change edits only that line; the lab files that check the version read it from `CHR_VERSION`. The standalone VRRP lab keeps its own pin.

Run `uv sync --locked` to install the [Networka revision](pyproject.toml) used by the suite. With containerlab 0.84.0, the native CHR launcher handles carrier changes during cable tests. Networka checks traffic at each selected cable end and measures outages after the last reboot cable returns. Use the original Networka revision to replay older evidence.

The live runs of 28 November 2026 used Networka 0.5.2+chr.5, a source archive of Networka commit `8b504ba`, which is on `main`. The kind joins each data port to its QEMU tap through a bridge with MAC learning off that forwards LACP and LLDP, and it provisions the management address. The labs need no QEMU wrapper, bridge-learning step or custom CHR mounts. Historical results retain the image and client used for those runs; they are not reclassified as results of this stack.

### GitHub Codespaces and the dev container

The [dev container](.devcontainer/devcontainer.json) has uv, tshark and containerlab 0.84.0. A GitHub Codespace uses the same container. Docker privileged-container support is required. You need a GitHub account and available Codespaces usage.

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/narrowin/mikrotik-mlag-testsuite?quickstart=1)

If you use Codespaces, choose **Stop codespace** when you are done to stop compute usage. [Your Codespaces](https://github.com/codespaces)

## Labs

Every MLAG lab runs with spanning tree off unless its row says RSTP.

| Lab | What it is |
| --- | --- |
| [Small](tests/small/README.md) | One MLAG pair and three Linux hosts bonded to both peers. |
| [Small with a MAC-move host](tests/small-mac-move/README.md) | The Small pair with a MAC-move host on an active-backup bond. |
| [Small with a bonded peer link](tests/small-bonded-peer-link/README.md) | The Small lab with a MAC-move host and two LACP members on the peer link. |
| [Small with a bonded peer link, production settings](tests/small-bonded-peer-link-production/README.md) | The bonded peer link lab with the peer bond of a production CRS326 pair: `lacp-rate=30secs lacp-strict=no min-links=0`. |
| [Small strict](tests/small-strict/README.md) | The Small lab with `lacp-strict=yes min-links=1` on the host bonds and coupled LACP control off on the hosts. |
| [Small with one MAC on two MLAG bonds](tests/small-shared-mac/README.md) | Host2 uses host1's MAC continuously or for about 1 s or 14 s. The burst tests vary which peer receives each sender's traffic. |
| [Small with two independent hosts](tests/small-shared-mac-bystanders/README.md) | Check both cables between host4 and host5 while two other hosts send from one MAC. |
| [Small with the layer 3+4 hash](tests/small-l34/README.md) | The Small lab with bonds that hash on addresses and ports, and pings, UDP and TCP on every host cable. |
| [Small RSTP](tests/small-rstp/README.md) | The Small lab with RSTP and the MLAG pair as root. |
| [Small RSTP with VRRP](tests/small-rstp-vrrp/README.md) | Two dual-connected VRRP routers, a host using the virtual address and two independent hosts on a separate VLAN. |
| [Medium](tests/medium/README.md) | One MLAG pair, an access switch with one LACP bond to both peers, and two hosts. |
| [Medium with a MAC-move host](tests/medium-mac-move/README.md) | One host moves between two access switches, each with its own MLAG bond to the same pair. |
| [Medium RSTP](tests/medium-rstp/README.md) | The Medium lab with RSTP and the MLAG pair as root. |
| [Medium RSTP with the access switch as root](tests/medium-rstp-access-root/README.md) | The Medium lab with RSTP and a switch outside the pair as root. |
| [Two-pair](tests/two-pair/README.md) | Two MLAG pairs joined by one LACP bond. |
| [Two-pair strict](tests/two-pair-strict/README.md) | The two-pair lab with `lacp-strict=yes` on the bond between the pairs. |
| [Two-pair with min-links=1](tests/two-pair-min-links-1/README.md) | Change the inter-pair minimum while keeping strict LACP off during a secondary reboot. |
| [Two-pair strict, min-links=1](tests/two-pair-strict-min-links-1/README.md) | The two-pair strict lab with a minimum of one active local inter-pair bond member. |
| [Two-pair with strict LACP on all MLAG bonds](tests/two-pair-all-strict-min-links-1/README.md) | Compare a secondary reboot with the same settings on the inter-pair and host bonds. |
| [Two-pair with strict LACP on host-facing MLAG bonds](tests/two-pair-host-strict-min-links-1/README.md) | Change only the switch bonds facing the hosts to `lacp-strict=yes min-links=1`. |
| [Two-pair with host2 accepting frames on inactive members](tests/two-pair-host-rx-all/README.md) | Check whether Linux discards requests that reach host2 during a secondary reboot. |
| [Two-pair RSTP](tests/two-pair-rstp/README.md) | The two-pair lab with RSTP and pair A as root. |
| [Two-pair RSTP strict](tests/two-pair-rstp-strict/README.md) | The two-pair RSTP lab with `lacp-strict=yes min-links=0` on the bond between the pairs. |
| [Two-pair RSTP strict, min-links=1](tests/two-pair-rstp-strict-min-links-1/README.md) | The two-pair RSTP lab with `lacp-strict=yes min-links=1` on the bond between the pairs. |
| [Large](tests/large/README.md) | Two sites, each with a core and a distribution MLAG pair, and a VRRP firewall at each site. |
| [VRRP on a plain bridge](tests/vrrp-plain/README.md) | Two VRRP routers on individual Ethernet cables. Interrupt reception at the backup while the primary keeps forwarding. |
| [VRRP on router bridges](tests/vrrp-bridge/README.md) | Repeat the same interruption with VRRP on a one-port bridge on each router. |
| [VRRP with local LACP](tests/vrrp-lacp/README.md) | Repeat the backup reboot and cable return on one RSTP switch with two-member LACP bonds. |
| [VRRP](tests/vrrp/README.md) | Two standalone VRRP routers, a LAN client and a WAN host on RouterOS 7.24.7 CHR. |

## Documentation and help

- Run a lab, add a test or add a lab. [Labs and tests under tests/](docs/tests/README.md)
- Look up every lab and test field. [Networka lab test guide](https://narrowin.github.io/networka/lab-tests/)
- File a bug report with MikroTik. The [RouterOS 7.26beta7 findings report](docs/findings/mlag-bond-without-lacp-partner-keeps-forwarding.md) has the evidence and reproduction steps for two MLAG findings. Our earlier reports to MikroTik had limited success, so we do not plan to file these ourselves. Anyone who wants to may use it.
- Report a setup issue or unexpected result. Include the command you ran and the error or verdict. [GitHub issues](https://github.com/narrowin/mikrotik-mlag-testsuite/issues)

[Documentation index](docs/README.md)

## Contributing

Results from other RouterOS versions and real hardware, new tests and fixes are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for how to share a result or open a pull request, and [SECURITY.md](SECURITY.md) to report a security problem privately.

## License

[Apache License 2.0](LICENSE). Copyright 2026 narrowin.
