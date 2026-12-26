# RouterOS 7.26rc4, full rerun of 26 December 2026

RouterOS 7.26rc4 behaves the same as on 25 December: it is the same image, so every difference below comes from a changed test or from variation between runs.
Besides [Small with one MAC on two MLAG bonds](../../small-shared-mac/README.md), one other lab shows a sync storm: [Large](../../large/README.md), in 1 of 10 fresh deployments.

This page compares the rerun with the [release run of 25 December](../7.26rc4/README.md), which stays unchanged, and with the calibration runs of the same day.
Each test name links to the report of its first run on 26 December.

## Counts

| | Tests | PASS | FAIL | ERROR (not verified) |
| --- | --- | --- | --- | --- |
| 25 December, release run, one run per test | 114 | 79 | 35 | 0 |
| 26 December, same 114 tests, first run | 114 | 68 | 44 | 2 |
| 26 December, same 114 tests, most frequent verdict | 114 | 74 | 40 | 0 |
| 26 December, all tests, first run | 118 | 71 | 45 | 2 |
| 26 December, all tests, most frequent verdict | 118 | 77 | 41 | 0 |

By most frequent verdict, 7 tests went from PASS to FAIL and 2 from FAIL to PASS.
Of all 118 tests, 99 gave the verdict of the release run in every run, 15 gave another verdict at least once, and 4 are new.

| Test | 25 → 26 December | Reason |
| --- | --- | --- |
| `reboot-a-secondary` in Two-pair, Two-pair strict and Two-pair strict `min-links=1` | PASS → FAIL | The test changed after the release run: it now also fails on frames looped to their sender. No ping is lost, as before. |
| `reboot-a-primary` and `reboot-b-primary` in Two-pair strict `min-links=1` | PASS → FAIL | Unknown. 4.78 s on 25 December, up to 6.24 s now, limit 5 s. 7.26rc1 and 7.26rc2 failed too, so the two passes look like the exception. |
| `primary-reboot` in Medium RSTP with the access switch as root | PASS → FAIL | RouterOS varies: 2 of 4 runs failed on 25 December, 5 of 5 now. |
| `switch-reboot` in Small | PASS → FAIL | The MLAG role of switch1 is left to chance, see [finding 3](#3-the-mlag-role-decides-the-small-reboot-tests). |
| `primary-power-loss` in Small layer 3+4 | FAIL → PASS | RouterOS varies: 2 of 3 runs pass, limit 0 s. |
| `lacp-timeout` in Small with MAC-move host | FAIL → PASS | RouterOS varies: 6.45 s once on 25 December, at most 3.43 s now. |

## Setup

- **Image:** `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`, the newest version of the testing and development channels on 26 December.
- **Tests:** branch `peer-link-supervision` with Networka 0.10.0 (commit `f8b90985dd00`). The release run used Networka 0.9.0 (commit `c2827e26aa0c`).
- **Runs:** 125 [lab calibration](../../../docs/tests/README.md#lab-calibration) runs on GitHub-hosted runners gave 776 results. Each replay gave the exit code of its run. Every test ran at least 3 times at the setting of the release run, and 5 or 10 times when its verdict or outage needed it.
- **`mlag-lacp-fallback`:** the release run and the main columns here use the lab's default. The opposite setting is in its own column. Large does not read the setting.

## Findings

### 1. The Large lab shows a sync storm without a shared host MAC

In 1 of 10 fresh deployments both core pairs flooded their peer links in `baseline`: 6,626 sync frames in 10 s on dc1-core and 5,606 on dc2-core ([report](large/baseline/report.md), [run 51941255375](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941255375)).
The storm lasted into [core-reboot](large/core-reboot/report.md) and stopped on each pair when its MLAG primary rebooted.
The other 9 deployments stayed at 94 or fewer.

It looks like the loop over the VRRP MAC that the lab showed on [7.26beta7 and 7.26beta8](../../large/README.md#site-power-loss-is-unreliable-6-december-2026), reported to MikroTik as SUP-229730.
The MAC in the looping frames was not read, because captures stay on the runner.
On 25 December `baseline` passed, but no check counted sync frames then.

### 2. Traffic can stay cut after the MLAG secondary returns with RSTP

In the Medium labs with RSTP, traffic between host1 and host2 sometimes stays cut from the return of switch2 to the end of the test, 25 s or more.
switch1 receives the frames for host1's MAC and does not forward them to the access switch, while the other streams continue.

- With the access switch as root, `secondary-reboot` showed it on both days.
- `secondary-power-loss` in the same lab now shows it in 3 of 10 deployments, against 0 of 7 on 25 December.
- With the MLAG pair as root, `secondary-reboot` shows it in 1 of 5 runs at the default setting.
- The cut lasts into the next test, which then ends as ERROR because it cannot start.

Runs: [51941268858](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941268858), [51945499024](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945499024), [51941338339](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941338339), [51941264789](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941264789).

### 3. The MLAG role decides the Small reboot tests

Small, Small RSTP and Small strict set no `mlag-priority`, so each deployment gives switch1 its MLAG role by chance.
Over both days and both settings, `switch-reboot` passed in 12 of 12 runs with switch1 as MLAG secondary and failed in 13 of 14 with switch1 as MLAG primary.
One verdict of this test therefore says nothing about a release until the lab fixes the role.

### 4. One Medium RSTP deployment never became ready

With `mlag-lacp-fallback=yes`, 1 of 5 deployments of Medium RSTP failed all 8 tests at the 120 s start deadline ([run 51943163443](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943163443)).
The port `access-switch` on switch2 never forwarded, and the log has `peer failed to sync fdb: 02:00:00:21:01:01 vid: 0`.

## New checks

- **Sync frames on the peer link, at most 300 in any 10 s.** Failed in Small with one MAC on two MLAG bonds (784, 5,076 and 10,111 in three runs) and in the one Large deployment above, nowhere else. The highest healthy count is 94 with spanning tree off and 127 with RSTP, so 300 separates both groups. Keep it.
- **No `heartbeat timeout` in the switch log.** Every reboot and power loss test of an MLAG lab has the rule, 92 of the 118 tests in all, counted per lab. They come from 37 test files, because the variant labs link to the files of their base lab; this branch added the rule to 28 of them. It failed only in the two tests of [Small bonded peer link, production settings](../../small-bonded-peer-link-production/README.md) that drop frames on one peer link member, in every run, as before.

## VRRP lab

The [VRRP lab](../../vrrp/README.md#routeros-726rc4) is not part of release runs and keeps its own pin.
A copy of it on 7.26rc4 passed all 4 tests.

## Not verified

- Switch hardware. All results are from CHR.
- Which MAC loops in the Large storm, and how often the storm came on 25 December.
- Why the two reboots of an MLAG primary in Two-pair strict `min-links=1` take longer than on 25 December.
- The new results template and the new warning of the daily release watch. Neither has run on GitHub yet.
- A sync storm spread over both members of a bonded peer link. The check counts each member on its own, so each could stay under 300.

## Every test

- **25 Dec, release run** and **25 Dec, calibration** use the same setting as **26 Dec**.
- **Longest outage** gives the lowest and the highest run. It is the upper bound of the longest outage in a run, on streams with a limit under 100 s. `≥` means that the outage lasted to the end of the measurement. Streams that ended as ERROR are left out.
- **Most sync frames in 10 s** is the highest count at any peer link in all runs of 26 December.

### large

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. The lab does not take the opposite setting.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](large/baseline/report.md) | 1 PASS | — | 9 PASS, 1 FAIL | 0.00 s → 0.00 s | — | 6,626 | Changed. New check: the frame-rate check failed on 1 of 10 deployments, see [finding 1](#1-the-large-lab-shows-a-sync-storm-without-a-shared-host-mac). |
| [core-reboot](large/core-reboot/report.md) | 1 FAIL | — | 5 FAIL | 6.76 s → 8.11 to 17.47 s | — | 5,610 | Same: the outage limit fails in every run. In the storm deployment the new frame-rate check fails too. |
| [dci-member-loss](large/dci-member-loss/report.md) | 1 PASS | — | 5 PASS | 0.42 s → 0.32 to 0.52 s | — | 52 | Same |
| [distribution-reboot](large/distribution-reboot/report.md) | 1 FAIL | — | 5 FAIL | 15.08 s → 13.83 to 20.07 s | — | 94 | Same |
| [firewall-loss](large/firewall-loss/report.md) | 1 PASS | — | 5 PASS | 3.22 s → 2.70 to 3.64 s | — | 66 | Same |
| [site-power-loss](large/site-power-loss/report.md) | 1 PASS | — | 5 PASS | 3.22 s → 2.74 to 3.43 s | — | 88 | Same |

### medium

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [access-switch-reboot](medium/access-switch-reboot/report.md) | — | 2 PASS, 2 FAIL | 4 PASS, 1 ERROR | 13.31 to 15.91 s → 14.98 to 16.64 s | 2 PASS, 2 FAIL → 3 PASS | 56 | New test since the release run. Its limit was 13 s in the first calibration runs and is 20 s now, so the FAILs of 25 December do not compare. The ERROR is one stream at 19.66 to 25.02 s, which straddles the limit. |
| [access-uplink-member-loss](medium/access-uplink-member-loss/report.md) | 1 PASS | 1 PASS | 3 PASS | 2.70 to 2.81 s → 2.50 to 2.71 s | 1 PASS → 3 PASS | 56 | Same |
| [baseline](medium/baseline/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 50 | Same |
| [primary-power-loss](medium/primary-power-loss/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.00 to 0.21 s → 0.21 s | 1 FAIL → 1 PASS, 2 FAIL | 79 | Same |
| [primary-reboot](medium/primary-reboot/report.md) | 1 FAIL | 1 FAIL | 3 FAIL | 5.41 to 6.24 s → 5.93 to 6.14 s | 1 FAIL → 3 FAIL | 77 | Same |
| [primary-reboot-cables-down](medium/primary-reboot-cables-down/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.31 to 1.14 s → 0.31 to 0.32 s | 1 FAIL → 3 FAIL | 70 | Same |
| [secondary-power-loss](medium/secondary-power-loss/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.21 s → 0.21 to 0.31 s | 1 PASS → 3 PASS | 77 | Same |
| [secondary-reboot](medium/secondary-reboot/report.md) | 1 FAIL | 1 FAIL | 3 FAIL | 2.60 to 2.91 s → 2.71 to 3.33 s | 1 FAIL → 3 FAIL | 72 | Same |

### medium-rstp

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [access-switch-reboot](medium-rstp/access-switch-reboot/report.md) | — | 1 PASS, 6 FAIL | 5 PASS | 14.71 to 25.38 s → 14.25 to 16.43 s | 2 PASS, 5 FAIL → 3 PASS, 2 FAIL | 76 | New test since the release run. Its limit was 13 s in the first calibration runs and is 20 s now, so the FAILs of 25 December do not compare. |
| [access-uplink-member-loss](medium-rstp/access-uplink-member-loss/report.md) | 1 PASS | 3 PASS | 4 PASS, 1 FAIL | 3.22 to 3.95 s → 3.22 to 3.95 s | 3 PASS → 3 PASS, 2 FAIL | 62 | Changed. RouterOS varies: 1 ping lost on a stream with a 0 s limit in 1 of 5 runs. |
| [baseline](medium-rstp/baseline/report.md) | 1 PASS | 3 PASS | 5 PASS | 0.00 s → 0.00 s | 3 PASS → 4 PASS, 1 FAIL | 51 | Same |
| [primary-power-loss](medium-rstp/primary-power-loss/report.md) | 1 PASS | 3 PASS | 5 PASS | 1.56 s → 1.46 to 1.56 s | 3 FAIL → 5 FAIL | 94 | Same |
| [primary-reboot](medium-rstp/primary-reboot/report.md) | 1 FAIL | 1 PASS, 2 FAIL | 1 PASS, 4 FAIL | 4.99 to 7.38 s → 4.47 to 7.80 s | 3 FAIL → 5 FAIL | 88 | Changed. RouterOS varies around the 5 s limit, as in the calibration runs of 25 December. |
| [primary-reboot-cables-down](medium-rstp/primary-reboot-cables-down/report.md) | 1 PASS | 3 PASS | 5 PASS | 0.94 to 1.56 s → 0.94 to 1.67 s | 3 FAIL → 5 FAIL | 96 | Same |
| [secondary-power-loss](medium-rstp/secondary-power-loss/report.md) | 1 PASS | 3 PASS | 5 PASS | 0.21 s → 0.21 s | 3 PASS → 4 PASS, 1 FAIL | 93 | Same |
| [secondary-reboot](medium-rstp/secondary-reboot/report.md) | 1 PASS | 3 PASS | 4 PASS, 1 FAIL | 2.60 to 3.33 s → 2.29 to ≥ 26.83 s | 3 PASS → 4 PASS, 1 FAIL | 86 | Changed. RouterOS varies: after switch2 returns, traffic to host1 sometimes stays cut until the end of the test, see [finding 2](#2-traffic-can-stay-cut-after-the-mlag-secondary-returns-with-rstp). |

### medium-rstp-access-root

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [access-switch-reboot](medium-rstp-access-root/access-switch-reboot/report.md) | — | 2 PASS, 5 FAIL | 3 PASS, 2 FAIL | 15.29 to 24.95 s → 15.29 to 25.58 s | 2 PASS, 5 FAIL → 4 PASS, 1 FAIL | 76 | New test since the release run. Its limit was 13 s in the first calibration runs and is 20 s now, so the FAILs of 25 December do not compare. RouterOS varies: about 15 s or about 25 s, on both days. |
| [access-uplink-member-loss](medium-rstp-access-root/access-uplink-member-loss/report.md) | 1 PASS | 3 PASS | 5 PASS | 2.60 to 2.81 s → 2.60 to 2.91 s | 3 PASS → 5 PASS | 86 | Same |
| [baseline](medium-rstp-access-root/baseline/report.md) | 1 PASS | 3 PASS | 5 PASS | 0.00 s → 0.00 s | 3 PASS → 5 PASS | 56 | Same |
| [primary-power-loss](medium-rstp-access-root/primary-power-loss/report.md) | 1 PASS | 3 PASS | 5 PASS | 0.21 to 0.31 s → 0.00 to 0.21 s | 2 PASS, 1 FAIL → 4 PASS, 1 FAIL | 107 | Same |
| [primary-reboot](medium-rstp-access-root/primary-reboot/report.md) | 1 PASS | 1 PASS, 2 FAIL | 5 FAIL | 2.29 to 7.70 s → 6.55 to 7.28 s | 3 FAIL → 5 FAIL | 103 | Changed. RouterOS varies: 2 of 4 runs with this setting failed on 25 December too. |
| [secondary-power-loss](medium-rstp-access-root/secondary-power-loss/report.md) | 1 PASS | 3 PASS | 3 PASS, 2 FAIL | 0.00 to 0.31 s → 0.21 to ≥ 27.66 s | 3 PASS → 4 PASS, 1 FAIL | 107 | Changed. RouterOS varies: after switch2 returns, traffic to host1 sometimes stays cut until the end of the test, see [finding 2](#2-traffic-can-stay-cut-after-the-mlag-secondary-returns-with-rstp). |
| [secondary-reboot](medium-rstp-access-root/secondary-reboot/report.md) | 1 FAIL | 3 FAIL | 3 FAIL, 2 ERROR | ≥ 25.59 to ≥ 27.77 s → ≥ 25.79 to ≥ 27.56 s | 1 PASS, 2 FAIL → 1 PASS, 3 FAIL, 1 ERROR | 90 | Same fault. The 2 ERRORs are its effect: the test before it left traffic cut, so the run could not start. |

### small

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [bond-member-loss](small/bond-member-loss/report.md) | 1 PASS | — | 3 PASS | 2.81 s → 2.60 to 2.70 s | 1 PASS → 3 PASS | 56 | Same |
| [cable-delay](small/cable-delay/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 56 | Same |
| [cable-packet-loss](small/cable-packet-loss/report.md) | 1 FAIL | — | 3 FAIL | 39.65 s → ≥ 15.18 to 40.03 s | 1 FAIL → 3 FAIL | 52 | Same |
| [switch-reboot](small/switch-reboot/report.md) | 1 PASS | — | 2 PASS, 3 FAIL | 2.71 s → 2.18 to 6.14 s | 1 FAIL → 2 PASS, 1 FAIL | 79 | Changed. The lab varies: switch1 gets its MLAG role by chance, see [finding 3](#3-the-mlag-role-decides-the-small-reboot-tests). |
| [switch-reboot-cables-down](small/switch-reboot-cables-down/report.md) | 1 PASS | — | 3 PASS | 0.31 s → 0.31 s | 1 FAIL → 2 PASS, 1 FAIL | 71 | Same |

### small-bonded-peer-link

Setting compared: `mlag-lacp-fallback=yes`, written by the lab. Opposite setting: `no`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [peer-bond-member-loss-and-primary-reboot](small-bonded-peer-link/peer-bond-member-loss-and-primary-reboot/report.md) | 1 FAIL | — | 3 FAIL | 15.28 s → 5.60 to 5.70 s | 1 FAIL → 3 FAIL | 72 | Same |

### small-bonded-peer-link-production

Setting compared: `mlag-lacp-fallback=yes`, written by the lab. Opposite setting: `no`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [peer-member-one-way-loss](small-bonded-peer-link-production/peer-member-one-way-loss/report.md) | 1 FAIL | — | 3 FAIL | 82.51 s → 83.19 to 84.11 s | 1 FAIL → 3 FAIL | 67 | Same |
| [peer-member-two-way-loss](small-bonded-peer-link-production/peer-member-two-way-loss/report.md) | 1 FAIL | — | 3 FAIL | 82.69 s → 80.63 to 83.19 s | 1 FAIL → 3 FAIL | 70 | Same |

### small-l34

Setting compared: `mlag-lacp-fallback=yes`, written by the lab. Opposite setting: `no`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](small-l34/baseline/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 50 | Same |
| [bond-member-loss](small-l34/bond-member-loss/report.md) | 1 PASS | — | 3 PASS | 2.70 s → 2.70 to 2.81 s | 1 PASS → 3 PASS | 58 | Same |
| [cable-packet-loss](small-l34/cable-packet-loss/report.md) | 1 FAIL | — | 3 FAIL | 39.62 s → 39.21 to 39.94 s | 1 FAIL → 3 FAIL | 52 | Same |
| [primary-power-loss](small-l34/primary-power-loss/report.md) | 1 FAIL | — | 2 PASS, 1 FAIL | 0.52 s → 0.00 to 0.42 s | 1 PASS → 3 PASS | 72 | Changed. RouterOS varies: 0.42 to 0.52 s when it fails, on streams with a 0 s limit. |
| [primary-reboot](small-l34/primary-reboot/report.md) | 1 FAIL | — | 3 FAIL | 6.54 s → 6.23 to 6.43 s | 1 PASS → 1 PASS, 2 FAIL | 76 | Same |
| [primary-reboot-cables-down](small-l34/primary-reboot-cables-down/report.md) | 1 FAIL | — | 3 FAIL | 0.73 s → 0.62 to 0.73 s | 1 PASS → 3 PASS | 72 | Same |
| [secondary-reboot](small-l34/secondary-reboot/report.md) | 1 PASS | — | 3 PASS | 0.31 s → 0.31 to 3.02 s | 1 PASS → 3 PASS | 79 | Same |

### small-mac-move

Setting compared: `mlag-lacp-fallback=yes`, written by the lab. Opposite setting: `no`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](small-mac-move/baseline/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 46 | Same |
| [bond-member-loss](small-mac-move/bond-member-loss/report.md) | 1 PASS | — | 3 PASS | 2.70 s → 2.60 to 2.70 s | 1 PASS → 3 PASS | 56 | Same |
| [lacp-timeout](small-mac-move/lacp-timeout/report.md) | 1 FAIL | — | 4 PASS, 1 ERROR | 6.45 s → 3.33 to 3.43 s | 1 ERROR → 3 PASS | 56 | Changed. RouterOS varies. The ERROR is an outage of 2.81 to 3.02 s, which straddles the 3 s limit. |
| [mac-age-relearn](small-mac-move/mac-age-relearn/report.md) | 1 PASS | — | 3 PASS | 25.06 s → 25.17 s | 1 PASS → 3 PASS | 62 | Same |
| [mac-move](small-mac-move/mac-move/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 62 | Same |
| [member-flap-repeat](small-mac-move/member-flap-repeat/report.md) | 1 PASS | — | 3 PASS | 2.81 s → 2.81 s | 1 PASS → 3 PASS | 58 | Same |
| [peer-link-loss](small-mac-move/peer-link-loss/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 68 | Same |
| [primary-power-loss](small-mac-move/primary-power-loss/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 80 | Same |
| [primary-reboot](small-mac-move/primary-reboot/report.md) | 1 FAIL | — | 3 FAIL, 2 ERROR | 5.50 s → 0.00 to 6.54 s | 1 PASS → 1 PASS, 2 FAIL | 76 | Same fault: no run passes. The 2 ERRORs are outages that straddle the 5 s limit. |
| [secondary-power-loss](small-mac-move/secondary-power-loss/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 75 | Same |
| [secondary-reboot](small-mac-move/secondary-reboot/report.md) | 1 FAIL | — | 3 FAIL | 0.00 s → 0.00 s | 1 FAIL → 3 FAIL | 77 | Same |

### small-rstp

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [bond-member-loss](small-rstp/bond-member-loss/report.md) | 1 PASS | — | 3 PASS | 2.81 s → 2.70 to 2.81 s | 1 PASS → 3 PASS | 58 | Same |
| [cable-delay](small-rstp/cable-delay/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 56 | Same |
| [cable-packet-loss](small-rstp/cable-packet-loss/report.md) | 1 FAIL | — | 3 FAIL | ≥ 22.98 s → ≥ 4.37 to 39.87 s | 1 FAIL → 3 FAIL | 56 | Same |
| [switch-reboot](small-rstp/switch-reboot/report.md) | 1 FAIL | — | 3 FAIL | 6.14 s → 5.62 to 5.93 s | 1 PASS → 1 PASS, 2 FAIL | 72 | Same |

### small-shared-mac

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. It was not run with the opposite setting.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [shared-mac](small-shared-mac/shared-mac/report.md) | — | — | 3 FAIL | — → 0.00 to 0.21 s | — | 10,111 | New test. FAIL is its correct verdict: the storm is there in every run. |

### small-strict

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [bond-member-loss](small-strict/bond-member-loss/report.md) | 1 PASS | — | 3 PASS | 0.31 s → 0.42 s | 1 PASS → 3 PASS | 58 | Same |
| [cable-delay](small-strict/cable-delay/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 52 | Same |
| [cable-packet-loss](small-strict/cable-packet-loss/report.md) | 1 PASS | — | 3 PASS | 2.60 s → 2.39 to 3.43 s | 1 PASS → 3 PASS | 56 | Same |
| [switch-reboot](small-strict/switch-reboot/report.md) | 1 PASS | — | 3 PASS | 3.12 s → 2.18 to 2.50 s | 1 PASS → 1 PASS, 2 FAIL | 75 | Same |

### two-pair

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](two-pair/baseline/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 48 | Same |
| [inter-pair-member-flap](two-pair/inter-pair-member-flap/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.42 s → 0.31 to 0.42 s | 1 PASS → 3 PASS | 56 | Same |
| [power-loss-a-primary](two-pair/power-loss-a-primary/report.md) | 1 FAIL | 1 FAIL | 3 FAIL | 10.09 to 17.37 s → 8.94 to 9.77 s | 1 FAIL → 3 FAIL | 77 | Same |
| [power-loss-a-secondary](two-pair/power-loss-a-secondary/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 79 | Same |
| [power-loss-b-primary](two-pair/power-loss-b-primary/report.md) | 1 FAIL | 1 FAIL | 3 FAIL | 10.40 to 10.81 s → 8.84 to 9.98 s | 1 FAIL → 3 FAIL | 77 | Same |
| [power-loss-b-secondary](two-pair/power-loss-b-secondary/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 75 | Same |
| [reboot-a-primary](two-pair/reboot-a-primary/report.md) | 1 FAIL | 1 FAIL | 3 FAIL | 7.49 to 7.70 s → 14.25 to 17.78 s | 1 FAIL → 3 FAIL | 72 | Same |
| [reboot-a-secondary](two-pair/reboot-a-secondary/report.md) | 1 PASS | 1 FAIL | 3 FAIL | 0.00 s → 0.00 s | 1 FAIL → 3 FAIL | 73 | Changed. Test changed: pull request 11 added a check for frames looped to their sender, after the release run. RouterOS loops them in every run; the outage is 0 s as before. |
| [reboot-b-primary](two-pair/reboot-b-primary/report.md) | 1 FAIL | 1 FAIL | 3 FAIL | 7.28 to 7.90 s → 14.25 to 14.35 s | 1 FAIL → 3 FAIL | 74 | Same |
| [reboot-b-secondary](two-pair/reboot-b-secondary/report.md) | 1 PASS | 1 PASS | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 74 | Same |

### two-pair-rstp

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](two-pair-rstp/baseline/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 54 | Same |
| [inter-pair-member-flap](two-pair-rstp/inter-pair-member-flap/report.md) | 1 PASS | — | 3 PASS | 1.98 s → 0.31 to 1.76 s | 1 PASS → 3 PASS | 94 | Same |
| [reboot-a-primary](two-pair-rstp/reboot-a-primary/report.md) | 1 FAIL | — | 3 FAIL | 14.98 s → 14.04 to 14.98 s | 1 FAIL → 3 FAIL | 90 | Same |
| [reboot-a-secondary](two-pair-rstp/reboot-a-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 to 0.21 s | 1 FAIL → 3 PASS | 93 | Same |
| [reboot-b-primary](two-pair-rstp/reboot-b-primary/report.md) | 1 FAIL | — | 3 FAIL | 15.50 s → 14.04 to 15.91 s | 1 FAIL → 3 FAIL | 97 | Same |
| [reboot-b-secondary](two-pair-rstp/reboot-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.21 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 93 | Same |

### two-pair-rstp-strict

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](two-pair-rstp-strict/baseline/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 54 | Same |
| [inter-pair-member-flap](two-pair-rstp-strict/inter-pair-member-flap/report.md) | 1 PASS | — | 3 PASS | 2.08 s → 1.77 to 1.98 s | 1 PASS → 2 PASS, 1 FAIL | 92 | Same |
| [power-loss-a-primary](two-pair-rstp-strict/power-loss-a-primary/report.md) | 1 FAIL | — | 3 FAIL | 11.13 s → 8.74 to 10.19 s | 1 FAIL → 3 FAIL | 88 | Same |
| [power-loss-a-secondary](two-pair-rstp-strict/power-loss-a-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 88 | Same |
| [power-loss-b-primary](two-pair-rstp-strict/power-loss-b-primary/report.md) | 1 FAIL | — | 3 FAIL | 20.17 s → 9.26 to 10.71 s | 1 FAIL → 3 FAIL | 97 | Same |
| [power-loss-b-secondary](two-pair-rstp-strict/power-loss-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.21 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 93 | Same |
| [reboot-a-primary](two-pair-rstp-strict/reboot-a-primary/report.md) | 1 FAIL | — | 3 FAIL | 14.98 s → 13.94 to 14.98 s | 1 FAIL → 3 FAIL | 96 | Same |
| [reboot-a-secondary](two-pair-rstp-strict/reboot-a-secondary/report.md) | 1 PASS | — | 3 PASS | 0.21 s → 0.00 to 0.21 s | 1 PASS → 2 PASS, 1 FAIL | 95 | Same |
| [reboot-b-primary](two-pair-rstp-strict/reboot-b-primary/report.md) | 1 FAIL | — | 3 FAIL | 15.81 s → 14.25 to 15.29 s | 1 FAIL → 3 FAIL | 93 | Same |
| [reboot-b-secondary](two-pair-rstp-strict/reboot-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.21 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 92 | Same |

### two-pair-rstp-strict-min-links-1

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](two-pair-rstp-strict-min-links-1/baseline/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 56 | Same |
| [inter-pair-member-flap](two-pair-rstp-strict-min-links-1/inter-pair-member-flap/report.md) | 1 PASS | — | 3 PASS | 1.46 s → 0.31 to 1.87 s | 1 PASS → 3 PASS | 98 | Same |
| [power-loss-a-primary](two-pair-rstp-strict-min-links-1/power-loss-a-primary/report.md) | 1 PASS | — | 3 PASS | 1.46 s → 1.46 to 1.56 s | 1 PASS → 1 PASS, 2 FAIL | 99 | Same |
| [power-loss-a-secondary](two-pair-rstp-strict-min-links-1/power-loss-a-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 110 | Same |
| [power-loss-b-primary](two-pair-rstp-strict-min-links-1/power-loss-b-primary/report.md) | 1 PASS | — | 2 PASS, 1 FAIL | 4.47 s → 0.21 to 5.51 s | 1 FAIL → 2 PASS, 1 FAIL | 127 | Changed. RouterOS varies around the 5 s limit. |
| [power-loss-b-secondary](two-pair-rstp-strict-min-links-1/power-loss-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 113 | Same |
| [reboot-a-primary](two-pair-rstp-strict-min-links-1/reboot-a-primary/report.md) | 1 FAIL | — | 3 FAIL | 6.24 s → 5.30 to 6.24 s | 1 FAIL → 3 FAIL | 86 | Same |
| [reboot-a-secondary](two-pair-rstp-strict-min-links-1/reboot-a-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 111 | Same |
| [reboot-b-primary](two-pair-rstp-strict-min-links-1/reboot-b-primary/report.md) | 1 FAIL | — | 3 FAIL | 8.11 s → 5.72 to 8.11 s | 1 FAIL → 3 FAIL | 109 | Same |
| [reboot-b-secondary](two-pair-rstp-strict-min-links-1/reboot-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.21 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 97 | Same |

### two-pair-strict

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](two-pair-strict/baseline/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 50 | Same |
| [inter-pair-member-flap](two-pair-strict/inter-pair-member-flap/report.md) | 1 PASS | — | 3 PASS | 0.52 s → 0.21 to 0.42 s | 1 PASS → 3 PASS | 56 | Same |
| [power-loss-a-primary](two-pair-strict/power-loss-a-primary/report.md) | 1 FAIL | — | 3 FAIL | 10.30 s → 9.46 to 10.30 s | 1 FAIL → 3 FAIL | 73 | Same |
| [power-loss-a-secondary](two-pair-strict/power-loss-a-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 79 | Same |
| [power-loss-b-primary](two-pair-strict/power-loss-b-primary/report.md) | 1 FAIL | — | 3 FAIL | 10.30 s → 9.47 to 11.24 s | 1 FAIL → 3 FAIL | 75 | Same |
| [power-loss-b-secondary](two-pair-strict/power-loss-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 79 | Same |
| [reboot-a-primary](two-pair-strict/reboot-a-primary/report.md) | 1 FAIL | — | 3 FAIL | 7.80 s → 6.66 to 7.80 s | 1 FAIL → 3 FAIL | 74 | Same |
| [reboot-a-secondary](two-pair-strict/reboot-a-secondary/report.md) | 1 PASS | — | 3 FAIL | 0.00 s → 0.00 s | 1 FAIL → 3 FAIL | 74 | Changed. Test changed: pull request 11 added a check for frames looped to their sender, after the release run. RouterOS loops them in every run; the outage is 0 s as before. |
| [reboot-b-primary](two-pair-strict/reboot-b-primary/report.md) | 1 FAIL | — | 3 FAIL | 7.70 s → 6.97 to 7.70 s | 1 FAIL → 3 FAIL | 71 | Same |
| [reboot-b-secondary](two-pair-strict/reboot-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 77 | Same |

### two-pair-strict-min-links-1

Setting compared: `mlag-lacp-fallback=no`, the default of 7.26rc4. Opposite setting: `yes`.

| Test | 25 Dec, release run | 25 Dec, calibration | 26 Dec | Longest outage, 25 → 26 Dec | Opposite setting, 25 → 26 Dec | Most sync frames in 10 s | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [power-loss-a-primary](two-pair-strict-min-links-1/power-loss-a-primary/report.md) | 1 PASS | — | 3 PASS | 0.21 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 85 | Same |
| [power-loss-a-secondary](two-pair-strict-min-links-1/power-loss-a-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 77 | Same |
| [power-loss-b-primary](two-pair-strict-min-links-1/power-loss-b-primary/report.md) | 1 PASS | — | 3 PASS | 0.21 s → 0.00 to 0.21 s | 1 PASS → 3 PASS | 81 | Same |
| [power-loss-b-secondary](two-pair-strict-min-links-1/power-loss-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 72 | Same |
| [reboot-a-primary](two-pair-strict-min-links-1/reboot-a-primary/report.md) | 1 PASS | — | 5 FAIL | 4.78 s → 4.37 to 6.24 s | 1 FAIL → 3 FAIL | 74 | Changed. Unknown. The two passes of 25 December were 4.78 s against the 5 s limit; 7.26rc1 and 7.26rc2 failed at 6.03 to 6.45 s, so the passes look like the exception. The added loop check fails as well. |
| [reboot-a-secondary](two-pair-strict-min-links-1/reboot-a-secondary/report.md) | 1 PASS | — | 3 FAIL | 0.00 s → 0.00 s | 1 FAIL → 3 FAIL | 83 | Changed. Test changed: pull request 11 added a check for frames looped to their sender, after the release run. RouterOS loops them in every run; the outage is 0 s as before. |
| [reboot-b-primary](two-pair-strict-min-links-1/reboot-b-primary/report.md) | 1 PASS | — | 5 FAIL | 4.78 s → 5.51 to 6.24 s | 1 FAIL → 3 FAIL | 77 | Changed. Unknown. The two passes of 25 December were 4.78 s against the 5 s limit; 7.26rc1 and 7.26rc2 failed at 6.03 to 6.45 s, so the passes look like the exception. |
| [reboot-b-secondary](two-pair-strict-min-links-1/reboot-b-secondary/report.md) | 1 PASS | — | 3 PASS | 0.00 s → 0.00 s | 1 PASS → 3 PASS | 79 | Same |

## Workflow runs

The runs of 26 December. The release run of 25 December is [51724457023](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51724457023).

| Lab | Lab default | Opposite setting |
| --- | --- | --- |
| large | [51941255375](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941255375), [51942916195](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942916195), [51943078758](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943078758), [51943230018](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943230018), [51943232765](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943232765), [51945527880](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945527880) (baseline only), [51945530437](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945530437) (baseline only), [51945533203](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945533203) (baseline only), [51945536091](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945536091) (baseline only), [51945538971](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945538971) (baseline only) | — |
| medium | [51941260111](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941260111), [51942920646](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942920646), [51943083433](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943083433), [51945490904](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945490904) (access-switch-reboot only), [51945512766](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945512766) (access-switch-reboot only) | [51941330519](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941330519), [51943000305](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943000305), [51943159268](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943159268) |
| medium-rstp | [51941264789](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941264789), [51942925331](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942925331), [51943088009](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943088009), [51945496259](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945496259), [51945517592](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945517592) | [51941334440](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941334440), [51943005693](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943005693), [51943163443](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943163443), [51945493548](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945493548), [51945515127](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945515127) |
| medium-rstp-access-root | [51941268858](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941268858), [51942929779](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942929779), [51943092647](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943092647), [51945499024](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945499024), [51945520260](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945520260) | [51941338339](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941338339), [51943010826](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943010826), [51943167607](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943167607), [51945501601](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945501601), [51945522940](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945522940) |
| small | [51941273037](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941273037), [51942934430](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942934430), [51943097493](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943097493), [51945504777](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945504777) (switch-reboot only), [51945525421](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945525421) (switch-reboot only) | [51941342550](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941342550), [51943016076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943016076), [51943171670](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943171670) |
| small-bonded-peer-link | [51941297458](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941297458), [51942961062](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942961062), [51943125498](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943125498) | [51941403852](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941403852), [51943069755](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943069755), [51943221008](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943221008) |
| small-bonded-peer-link-production | [51941301701](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941301701), [51942965373](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942965373), [51943129607](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943129607) | [51941409147](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941409147), [51943074276](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943074276), [51943225593](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943225593) |
| small-l34 | [51941289048](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941289048), [51942951602](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942951602), [51943116521](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943116521) | [51941393012](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941393012), [51943060610](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943060610), [51943212026](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943212026) |
| small-mac-move | [51941293256](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941293256), [51942956177](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942956177), [51943120849](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943120849), [51945488032](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945488032) (lacp-timeout and primary-reboot only), [51945510034](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945510034) (lacp-timeout and primary-reboot only) | [51941398426](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941398426), [51943064663](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943064663), [51943216576](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943216576) |
| small-rstp | [51941276979](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941276979), [51942938699](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942938699), [51943102378](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943102378) | [51941347905](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941347905), [51943021548](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943021548), [51943175789](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943175789) |
| small-shared-mac | [51941284908](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941284908), [51942947363](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942947363), [51943111904](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943111904) | — |
| small-strict | [51941280979](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941280979), [51942943254](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942943254), [51943106998](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943106998) | [51941353874](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941353874), [51943026633](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943026633), [51943180057](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943180057) |
| two-pair | [51941305898](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941305898), [51942969658](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942969658), [51943133950](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943133950) | [51941359516](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941359516), [51943031559](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943031559), [51943184254](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943184254) |
| two-pair-rstp | [51941310041](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941310041), [51942973929](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942973929), [51943138539](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943138539) | [51941364935](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941364935), [51943036454](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943036454), [51943188712](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943188712) |
| two-pair-rstp-strict | [51941318212](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941318212), [51942983577](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942983577), [51943147110](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943147110) | [51941377368](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941377368), [51943046096](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943046096), [51943197555](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943197555) |
| two-pair-rstp-strict-min-links-1 | [51941326625](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941326625), [51942994938](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942994938), [51943155238](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943155238) | [51941388063](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941388063), [51943055822](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943055822), [51943207356](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943207356) |
| two-pair-strict | [51941313959](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941313959), [51942977973](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942977973), [51943142914](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943142914) | [51941371594](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941371594), [51943041434](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943041434), [51943192911](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943192911) |
| two-pair-strict-min-links-1 | [51941322599](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941322599), [51942989187](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51942989187), [51943151102](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943151102), [51945484996](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945484996) (reboot-a-primary and reboot-b-primary only), [51945507423](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945507423) (reboot-a-primary and reboot-b-primary only) | [51941382882](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941382882), [51943051017](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943051017), [51943202635](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943202635) |

The 50 calibration runs of 25 December that the tables use:

| Lab | `mlag-lacp-fallback=no` | `mlag-lacp-fallback=yes` |
| --- | --- | --- |
| medium | [51765773962](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765773962), [51765907754](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765907754), [51768700337](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51768700337), [51771803940](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771803940) | [51765766776](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765766776), [51765904307](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765904307), [51768696978](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51768696978), [51771801102](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771801102) |
| medium-rstp | [51764339071](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51764339071), [51764352620](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51764352620), [51765759920](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765759920), [51765880456](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765880456), [51765893770](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765893770), [51771791804](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771791804), [51771810169](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771810169) | [51764332746](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51764332746), [51764345443](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51764345443), [51765753961](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765753961), [51765877380](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765877380), [51765890415](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765890415), [51768703525](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51768703525), [51771807128](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771807128) |
| medium-rstp-access-root | [51764342413](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51764342413), [51765750800](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765750800), [51765762907](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765762907), [51765887189](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765887189), [51765900916](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765900916), [51771798113](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771798113), [51771816037](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771816037) | [51764335921](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51764335921), [51764348282](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51764348282), [51765756937](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765756937), [51765883949](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765883949), [51765897482](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765897482), [51771794846](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771794846), [51771813165](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51771813165) |
| small | — | [51765800659](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765800659) |
| small-bonded-peer-link | [51765820229](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765820229) | — |
| small-bonded-peer-link-production | [51765823372](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765823372) | — |
| small-l34 | [51765812837](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765812837) | — |
| small-mac-move | [51765816550](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765816550) | — |
| small-rstp | — | [51765805129](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765805129) |
| small-strict | — | [51765809318](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765809318) |
| two-pair | [51765777700](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765777700) | [51765770312](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765770312) |
| two-pair-rstp | — | [51765781309](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765781309) |
| two-pair-rstp-strict | — | [51765785000](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765785000) |
| two-pair-rstp-strict-min-links-1 | — | [51765788630](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765788630) |
| two-pair-strict | — | [51765792108](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765792108) |
| two-pair-strict-min-links-1 | — | [51765796553](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51765796553) |
