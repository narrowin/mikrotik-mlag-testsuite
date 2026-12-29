# RouterOS 7.26rc4, full rerun of 26 December 2026

RouterOS 7.26rc4 behaves the same as on 25 December: it is the same image, so every difference between the two days comes from a changed test or from variation between runs.
Against 7.25.3 it is mixed: it reboots an MLAG primary with a longer outage when spanning tree is off, and with the setting `mlag-lacp-fallback=no` it handles RSTP better.
Besides [Small with one MAC on two MLAG bonds](../../small-shared-mac/README.md), one other lab shows a sync storm: [Large](../../large/README.md), in 4 of 20 fresh deployments on 7.26rc4 and in 1 of 28 on 7.25.3.
Traffic on the bond members that no stream used before shows new outages in the Two-pair labs.

The rerun has three parts:

- **First pass:** every test on 7.26rc4 with the streams of the [release run of 25 December](../7.26rc4/README.md), which stays unchanged, and the new checks.
- **Second pass:** every test again, with added streams so that [every bond member carries traffic](#which-bond-members-carry-traffic) in both directions.
- **7.25.3:** every test of the labs that run on it, with the test files of the first pass. Eighteen further deployments of Large ran `baseline` alone, with the streams of the second pass, to count the storm of finding 1.

## Counts

| | Tests | PASS | FAIL | ERROR (not verified) |
| --- | --- | --- | --- | --- |
| 25 December, release run, one run per test | 114 | 79 | 35 | 0 |
| 26 December, same 114 tests, first run | 114 | 68 | 44 | 2 |
| 26 December, same 114 tests, most frequent verdict | 114 | 74 | 40 | 0 |
| 26 December, all tests, first run | 118 | 71 | 45 | 2 |
| 26 December, all tests, most frequent verdict | 118 | 77 | 41 | 0 |

The second pass has added streams, so its counts do not compare one to one with the rows above:

| | Tests | PASS | FAIL | ERROR (not verified) |
| --- | --- | --- | --- | --- |
| Second pass, all tests, first run | 118 | 60 | 56 | 2 |
| Second pass, all tests, most frequent verdict | 118 | 62 | 56 | 0 |

These two rows leave out runs that could not start because the test before them left a stream cut.
Each such test ran again in 3 fresh deployments, and those runs count instead.

First pass against 25 December: by most frequent verdict, 7 tests went from PASS to FAIL and 2 from FAIL to PASS.
Of all 118 tests, 97 gave the verdict of the release run in every run, 17 gave another verdict at least once, and 4 are new.

| Test | 25 → 26 December | Reason |
| --- | --- | --- |
| `reboot-a-secondary` in Two-pair, Two-pair strict and Two-pair strict `min-links=1` | PASS → FAIL | The test changed after the release run: it now also fails on frames looped to their sender. No ping is lost, as before. |
| `reboot-a-primary` in Two-pair strict `min-links=1` | PASS → FAIL | The test changed after the release run: its check for looped frames fails in every run. The outage is over 5 s in some runs too. |
| `reboot-b-primary` in Two-pair strict `min-links=1` | PASS → FAIL | Unknown. 4.78 s on 25 December, up to 6.24 s now, limit 5 s. 7.26rc1 and 7.26rc2 failed too, so the pass looks like the exception. |
| `primary-reboot` in Medium RSTP with the access switch as root | PASS → FAIL | RouterOS varies: 2 of 4 runs failed on 25 December, 5 of 5 now. |
| `switch-reboot` in Small | PASS → FAIL | The MLAG role of switch1 is left to chance, see [finding 3](#3-the-mlag-role-decides-the-small-reboot-tests). |
| `primary-power-loss` in Small layer 3+4 | FAIL → PASS | RouterOS varies: 2 of 3 runs pass, limit 0 s. |
| `lacp-timeout` in Small with MAC-move host | FAIL → PASS | RouterOS varies: 6.45 s once on 25 December, at most 3.43 s now. |

## Setup

- **Image:** `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`, the newest version of the testing and development channels on 26 December.
- **7.25.3:** `mikrotik/chr:7.25.3`, the stable release that 7.26rc4 is compared with.
- **Tests:** branch `peer-link-supervision` with Networka 0.10.0 (commit `f8b90985dd00`). The release run used Networka 0.9.0 (commit `c2827e26aa0c`).
- **Runs:** the first pass has 125 [lab calibration](../../../docs/tests/README.md#lab-calibration) runs on GitHub-hosted runners gave 776 results. Each replay gave the exit code of its run. Every test ran at least 3 times at the setting of the release run, and 5 or 10 times when its verdict or outage needed it. The second pass has 159 runs with 806 results, 7.25.3 has 69 runs with 406 results, and there too each replay gave the exit code of its run. The 18 further Large runs on 7.25.3 gave 18 results, each replay again with the exit code of its run.
- **`mlag-lacp-fallback`:** the release run and the main columns here use the lab's default. The opposite setting is in its own column. Large does not read the setting. The default is `yes` on 7.25.3 and `no` on 7.26rc4, so 7.25.3 ran with both settings written into the switch config and each setting is compared with the same setting. Only Large compares different settings.

## Findings

### 1. The Large lab shows a sync storm without a shared host MAC

In 1 of 10 fresh deployments of the first pass and 3 of 10 of the second, one or both core pairs flooded their peer links in `baseline`, with 2,937 to 7,691 sync frames in 10 s.
On 7.25.3 the same happened in 1 of 28 fresh deployments: in none of the 10 with the streams of the first pass, and in 1 of 18 further ones with the streams of the second pass, with 3,397 sync frames in 10 s on the dc1 core peer link ([51982481105](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982481105)). The other 27 held at most 58 in `baseline`.
Both releases storm. With so few deployments, the counts do not show that one release or the added streams make the storm more or less likely.

The storm is one MAC that the two peers of a core pair keep moving between two of their MLAG bonds.
The job logs of the second pass and of the 7.25.3 storm name it, from the sync frames and from the bridge host tables of both peers:

| Run | RouterOS | Core pair | MAC in the storm | Moves between |
| --- | --- | --- | --- | --- |
| [51950026622](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950026622) | 7.26rc4 | dc1 | `00:00:5e:00:01:27`, the VRRP MAC of VLAN 390 | firewall bond and DCI bond |
| [51950040342](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950040342) | 7.26rc4 | dc1 | `00:00:5e:00:01:27`, the VRRP MAC of VLAN 390 | firewall bond and DCI bond |
| [51950058244](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950058244) | 7.26rc4 | dc2 | `00:00:5e:00:01:27`, and four switch MACs on VLAN 1, most often `52:54:00:d3:b9:01` | distribution bond and DCI bond |
| [51982481105](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982481105) | 7.25.3 | dc1 | `00:00:5e:00:01:27`, the VRRP MAC of VLAN 390 | firewall bond and DCI bond |

So no two hosts have to share a MAC. A switch's own MAC is enough: in one more storm, in a local lab on the same image, the sync frames named only the bridge MAC of dc1-dist1. What starts the storm is not known.
Pings are lost while it lasts, so most tests stop before their fault.
In the first pass the storm lasted into [core-reboot](large/core-reboot/report.md) and stopped on each pair when its MLAG primary rebooted ([51941255375](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941255375)); its MAC was not read.
The VRRP case looks like the loop that the lab showed on [7.26beta7 and 7.26beta8](../../large/README.md#site-power-loss-is-unreliable-6-december-2026), reported to MikroTik as SUP-229730.

### 2. Traffic can stay cut after the MLAG secondary returns with RSTP

In the Medium labs with RSTP, traffic between host1 and host2 sometimes stays cut from the return of switch2 to the end of the test, 21 s or more.
switch1 receives the frames for host1's MAC and does not forward them to the access switch, while the other streams continue. In run [51941264789](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941264789) the missing frames leave switch1 over the peer link and end at switch2.

- With the access switch as root, `secondary-reboot` showed it on both days.
- `secondary-power-loss` in the same lab shows it in 3 of 10 deployments of the first pass and 1 of 10 of the second, against 0 of 7 on 25 December.
- With the MLAG pair as root, `secondary-reboot` shows it in 1 of 5 runs at the default setting in the first pass, and in 1 of 5 with `yes` in the second.
- The cut lasts into the next test, which then ends as ERROR because it cannot start.

Runs: [51941268858](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941268858), [51945499024](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51945499024), [51941338339](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941338339), [51941264789](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51941264789).

### 3. The MLAG role decides the Small reboot tests

In these runs Small, Small RSTP and Small strict set no `mlag-priority`, so each deployment gave switch1 its MLAG role by chance.
On 25 December and in the first pass, over both settings, `switch-reboot` passed in 12 of 12 runs with switch1 as MLAG secondary and failed in 13 of 14 with switch1 as MLAG primary.
One verdict of this test in these runs therefore says nothing about a release. Since lab commit `5cf5db61` switch1 is the MLAG primary in every deployment of the three labs.

### 4. One Medium RSTP deployment never became ready

With `mlag-lacp-fallback=yes`, 1 of 5 deployments of Medium RSTP failed all 8 tests at the 120 s start deadline ([run 51943163443](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51943163443)).
The port `access-switch` on switch2 never forwarded. The cause is not known.

### 5. Rebooting an MLAG primary interrupts traffic longer than on 7.25.3

With spanning tree off, `primary-reboot` passed in every run on 7.25.3 and fails in most runs of the first pass on 7.26rc4, at the same `mlag-lacp-fallback` setting and with the same test files.

| Lab | Setting | 7.25.3 | 7.26rc4, first pass |
| --- | --- | --- | --- |
| Medium | `no` | 3 PASS, 2.71 to 3.32 s | 3 FAIL, 5.93 to 6.14 s |
| Medium | `yes` | 3 PASS, 2.18 to 2.60 s | 3 FAIL, 5.91 to 6.86 s |
| Small layer 3+4 | `no` | 3 PASS, 2.18 to 3.12 s | 1 PASS, 2 FAIL, 3.54 to 6.24 s |
| Small layer 3+4 | `yes` | 3 PASS, 2.71 to 3.02 s | 3 FAIL, 6.23 to 6.43 s |
| Small with MAC-move host | `no` | 3 PASS, 2.39 to 3.12 s | 1 PASS, 2 FAIL, 2.39 to 6.24 s |
| Small with MAC-move host | `yes` | 5 PASS, 2.39 to 2.91 s | 3 FAIL, 2 ERROR, up to 6.54 s |

The logs differ too: on 7.26rc4 the surviving switch logs `peer rebooted` as the reboot begins, on 7.25.3 it logs `peer disconnected` 6 s later or more.
The second pass agrees, except that Medium with `no` gave 2 PASS and 1 FAIL, 4.47 to 6.03 s, still longer than on 7.25.3.

### 6. With spanning tree off, rebooting an MLAG secondary loops frames, unlike on 7.25.3

`secondary-reboot` in Medium and in Small with MAC-move host fails its check for frames looped back to their sender in 12 of 12 runs on 7.26rc4, and in 0 of 12 on 7.25.3.
The outage stays under its limit on both. With RSTP, 7.25.3 looped a frame too, in 1 run of Medium RSTP ([51947508893](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947508893)).
[An MLAG bond without an LACP partner keeps forwarding](../../../docs/findings/mlag-bond-without-lacp-partner-keeps-forwarding.md) describes the loop.

### 7. Without `min-links=1`, the return of an MLAG secondary cuts Two-pair traffic too

The old streams of the Two-pair labs never crossed the cables of the MLAG secondaries, so their reboot and power loss tests lost next to no pings.
The added stream `host1-via-secondaries-to-host2` does cross them. Every reboot and power loss of an MLAG secondary cuts it in Two-pair, Two-pair strict, Two-pair RSTP and Two-pair RSTP strict, for 6.87 to 18.82 s at the release setting `no` and at least 6.45 s with `yes`, limit 5 s.
It mirrors the known cut at an MLAG primary, and the [comparison of 6 December](../../two-pair-strict/min-links-comparison.md) had shown it on 7.26beta7 by hand. The tests now cover it in every run.
With `min-links=1`, spanning tree off and `no`, a power loss of an MLAG secondary costs at most 0.21 s, and a reboot 2.91 to 6.24 s.

### 8. With RSTP and strict LACP, Two-pair traffic can stay cut

In the two Two-pair RSTP strict labs the added stream can stay cut until the end of the test, 21 to 32 s or more, while every state check passes.
It is most frequent with `min-links=1`, where it also cut the stream in 10 of 36 fresh deployments that ran a single test.
The requests enter switch-b2 and do not leave on a cable between the pairs. The cause is not known.
Two fresh deployments with `min-links=1` and `mlag-lacp-fallback=yes` had no reply on this stream before any fault ([51951588718](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951588718), [51951593845](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951593845)).

### 9. With the fallback off, a cut peer link can silence a host with an active-backup bond

In Small with MAC-move host and `mlag-lacp-fallback=no`, `peer-link-loss` stops traffic between host1 and the MAC-move host for 7.38 to 12.48 s in 3 of 3 runs of the second pass, limit 5 s. In the first pass it was 0 to 1.16 s.
The added stream is not the reason: a local lab failed with the old streams in 2 of 2 runs, and with the new ones in 1 of 2.

This comes from the setting and the hosts and is not a proven RouterOS fault.
The MAC-move host has an active-backup bond and uses its cable to switch1. With the fallback off, both switches keep their host bonds in use without the peer link.
In the captures of the local failures host1 sends its ARP replies on its cable to switch2, and switch2 delivers them on the backup cable of the MAC-move host. That host keeps asking, probably because its bond drops unicast frames on the backup cable, and stops sending.
Why some runs escape the cut is not proven. With `yes`, all 6 runs passed.

## New checks

- **Sync frames on the peer link, at most 300 in any 10 s.** Failed in Small with one MAC on two MLAG bonds (784, 5,076 and 10,111 in three runs) and in the one Large deployment above, nowhere else in the first pass. In the second pass it failed in the same lab and in the three Large deployments of finding 1, and on 7.25.3 in the same lab and in the one Large deployment of finding 1. The highest healthy count over both passes is 206, in a Large `core-reboot`, and the lowest storm in a lab without a shared MAC is 2,937, so 300 separates both groups. Keep it there. The runs with 784 in Small with one MAC on two MLAG bonds are not counted as storms since 29 December 2026: the saved one never held more than 84 in a second. That lab now allows [300 in any second](../../small-shared-mac/README.md#the-limits).
- **No `heartbeat timeout` in the switch log.** Every reboot and power loss test of an MLAG lab has the rule, 92 of the 118 tests in all, counted per lab. They come from 37 test files, because the variant labs link to the files of their base lab; this branch added the rule to 28 of them. It failed only in the two tests of [Small bonded peer link, production settings](../../small-bonded-peer-link-production/README.md) that drop frames on one peer link member, in every run, as before. Two single runs failed it as well: `site-power-loss` in a Large storm deployment ([51950026622](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950026622)), and `switch-reboot` in Small on 7.25.3 with `yes` ([51947556279](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947556279)).

## VRRP lab

The [VRRP lab](../../vrrp/README.md#routeros-726rc4) is not part of release runs and keeps its own pin.
A copy of it on 7.26rc4 passed all 4 tests.

## Not verified

- Switch hardware. All results are from CHR.
- What starts the Large storm.
- Which MAC looped in the Large storm of the first pass, and how often the storm came on 25 December.
- Whether the added streams make the Large storm more likely.
- Why `primary-reboot` in Small with MAC-move host took 14.16 and 14.97 s in 2 of 3 runs of the second pass. Ten local runs, five with the old and five with the new streams, took 6.2 to 6.6 s. The verdict is FAIL either way.
- Why the added stream stays cut in the Two-pair RSTP strict labs, finding 8.
- The bond members named as exceptions [below](#which-bond-members-carry-traffic).
- Why the reboots of an MLAG primary in Two-pair strict `min-links=1` take longer than on 25 December.
- The new results template and the new warning of the daily release watch. Neither has run on GitHub yet.
- A sync storm spread over both members of a bonded peer link. The check counts each member on its own, so each could stay under 300.

## Which bond members carry traffic

In the second pass every bond member carries stream traffic in both directions in these labs, apart from the exceptions. The path check of the tests proves it in the undisturbed step, and no path check failed.

| Labs | Before | Now |
| --- | --- | --- |
| Medium, Medium RSTP, Medium RSTP with the access switch as root, Small layer 3+4 | All loaded | Unchanged |
| Small, Small RSTP, Small strict | host2's cable to switch1 idle | All loaded |
| Two-pair, all six labs | 3 of 6 data cables idle | All loaded |
| Small with MAC-move host, both bonded peer link labs | The cables of host1 and host2 to switch2 idle, and one member of the bonded peer link | All loaded |
| Large | 5 of 18 data cables idle | All loaded |

Exceptions:

- **Peer links** carry no forced traffic; the frame-rate check watches them. The bonded peer links carry a stream on both members, from switch1 to switch2 only.
- **Small with one MAC on two MLAG bonds** keeps its cables to switch2 idle. The test counts the storm of one shared MAC, and a further stream would add a second sender.
- **The MAC-move host** has an active-backup bond, which uses one cable at a time.
- **Tests without a path check:** most start with their fault and have no undisturbed step to check, and `baseline` in the Medium labs has none either. Their load is inferred from the same streams in the other tests of the lab: `bond-member-loss`, `cable-delay` and `cable-packet-loss` in the Small labs, `access-uplink-member-loss` in the Medium labs, `inter-pair-member-flap` in Two-pair, `dci-member-loss` in Large, and `bond-member-loss`, `lacp-timeout`, `member-flap-repeat`, `mac-move` and `peer-link-loss` with the MAC-move host.
- **`site-power-loss` in Large** cannot prove the dc1 cables from the cores to the distribution pair and the firewall.

## 7.25.3 against 7.26rc4

Labs that need 7.26 cannot be compared: Small strict, both bonded peer link labs and all six Two-pair labs, as listed in [needs.yaml](../needs.yaml).

- **Worse on 7.26rc4:** `primary-reboot` and `secondary-reboot` with spanning tree off, findings 5 and 6. `switch-reboot` in Small and Small RSTP follows: with switch1 as MLAG primary it passed in 5 of 6 runs on 7.25.3 and failed in 9 of 9 on 7.26rc4. `primary-reboot-cables-down` in Medium with `yes` lost no ping on a stream with a 0 s limit and now loses 0.52 to 0.73 s.
- **Better on 7.26rc4, with the setting `no`:** Medium RSTP. A power loss of the MLAG primary costs 1.46 to 1.56 s instead of 9.15 to 11.02 s, and a reboot with its cables down 0.94 to 1.67 s instead of 9.26 to 13.89 s. In 3 of the 5 power loss runs on 7.25.3 a sender paused; the other 2 took 9.15 and 10.82 s. With `yes` there is no clear gain.
- **Runs only on 7.26rc4:** Medium RSTP with the access switch as root. On 7.25.3 the port `uplink` of the access switch never forwarded, so all 70 results there are FAIL at the start deadline.
- **The same:** the storm of one MAC on two MLAG bonds, with 9,513 and 13,377 sync frames in 10 s in two of three runs on 7.25.3, and the Large storm without a shared host MAC, in 1 of 28 fresh deployments on 7.25.3 and 4 of 20 on 7.26rc4 (finding 1).
- **Large** fails the same two tests on both. `core-reboot` took 6.45 to 8.84 s on 7.25.3 and 8.11 to 17.47 s on 7.26rc4, `distribution-reboot` 8.11 to 11.44 s and 13.83 to 20.07 s, but the setting of `mlag-lacp-fallback` differs.

The 10 ERRORs on 7.25.3 are explained: 5 are outages that straddle their limit, and 5 are runs that a stream cut by the test before disturbed or stopped.

## ERRORs of the second pass

The second pass has 54 ERRORs in its 806 results.

- 46 runs did not start because the test before them in the same deployment left a stream cut: 45 in the two Two-pair RSTP strict labs, 1 in Medium RSTP with the access switch as root.
- 2 fresh deployments of Two-pair RSTP strict `min-links=1` had no reply before any fault. Unexplained, see finding 8.
- 6 are outages that straddle their limit, for example 4.89 to 5.10 s against 5 s.

## Every test, first pass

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
| [shared-mac](small-shared-mac/shared-mac/report.md) | — | — | 3 FAIL | — → 0.00 to 0.21 s | — | 10,111 | New test. Two of the three runs hold a storm. The third, with 784, failed the limit of 300 in any 10 s, which this lab no longer uses. |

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

## Every test, second pass and 7.25.3

- **First pass** and **All members loaded** use the setting of the release run, 7.25.3 the same setting.
- The test name links to its first run of the second pass that started, for Two-pair RSTP strict `min-links=1` often a fresh deployment, and the 7.25.3 cell to the first run there.
- **Longest outage** is read as in the tables above, over all streams. The second pass has more streams. A lowest value of 0.00 s can come from a run whose streams could not be measured: in Small layer 3+4 `primary-reboot` and `cable-packet-loss`, second pass, and in Small with MAC-move host `primary-reboot`, first pass.
- **Not started** counts runs that a cut from the test before kept from starting.

### large, all members loaded

Setting compared: `mlag-lacp-fallback=no`; 7.25.3 ran with its own default `yes`, because the lab does not take the setting.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/large/baseline/report.md) | 9 PASS, 1 FAIL | 7 PASS, 3 FAIL | 0.00 s → 0.00 s | — | 7,691 | [10 PASS](7.25.3/large/baseline/report.md), 0.00 s | — |
| [core-reboot](all-members-loaded/large/core-reboot/report.md) | 5 FAIL | 5 FAIL | 8.11 to 17.47 s → 8.11 to 20.07 s | — | 3,705 | [5 FAIL](7.25.3/large/core-reboot/report.md), 6.45 to 8.84 s | — |
| [dci-member-loss](all-members-loaded/large/dci-member-loss/report.md) | 5 PASS | 4 PASS, 1 FAIL | 0.32 to 0.52 s → 0.31 to 0.42 s | — | 3,453 | [5 PASS](7.25.3/large/dci-member-loss/report.md), 0.31 to 0.52 s | — |
| [distribution-reboot](all-members-loaded/large/distribution-reboot/report.md) | 5 FAIL | 5 FAIL | 13.83 to 20.07 s → 8.84 to 30.16 s | — | 3,477 | [5 FAIL](7.25.3/large/distribution-reboot/report.md), 8.11 to 11.44 s | — |
| [firewall-loss](all-members-loaded/large/firewall-loss/report.md) | 5 PASS | 4 PASS, 1 FAIL | 2.70 to 3.64 s → 2.70 to 3.01 s | — | 3,358 | [5 PASS](7.25.3/large/firewall-loss/report.md), 2.70 to 3.64 s | — |
| [site-power-loss](all-members-loaded/large/site-power-loss/report.md) | 5 PASS | 4 PASS, 1 FAIL | 2.74 to 3.43 s → 2.80 to 3.11 s | — | 90 | [5 PASS](7.25.3/large/site-power-loss/report.md), 2.80 to 3.74 s | — |

The 7.25.3 column holds the 10 deployments with the test files of the first pass. Of the 18 further deployments on 7.25.3, with the streams of the second pass, `baseline` passed in 17 and failed in 1 on the frame-rate check (finding 1).

### medium, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [access-switch-reboot](all-members-loaded/medium/access-switch-reboot/report.md) | 4 PASS, 1 ERROR | 3 PASS | 14.98 to 16.64 s → 15.18 to 16.54 s | 3 PASS → 3 PASS | 56 | [4 PASS, 1 FAIL](7.25.3/medium/access-switch-reboot/report.md), 13.73 to 25.17 s | 3 PASS, 14.04 to 15.18 s |
| [access-uplink-member-loss](all-members-loaded/medium/access-uplink-member-loss/report.md) | 3 PASS | 3 PASS | 2.50 to 2.71 s → 2.60 to 2.81 s | 3 PASS → 3 PASS | 54 | [3 PASS](7.25.3/medium/access-uplink-member-loss/report.md), 2.60 to 2.81 s | 3 PASS, 2.60 s |
| [baseline](all-members-loaded/medium/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 50 | [3 PASS](7.25.3/medium/baseline/report.md), 0.00 s | 3 PASS, 0.00 s |
| [primary-power-loss](all-members-loaded/medium/primary-power-loss/report.md) | 3 PASS | 3 PASS | 0.21 s → 0.21 s | 1 PASS, 2 FAIL → 1 PASS, 2 FAIL | 75 | [3 PASS](7.25.3/medium/primary-power-loss/report.md), 0.00 to 0.21 s | 2 PASS, 1 FAIL, 0.21 to 0.42 s |
| [primary-reboot](all-members-loaded/medium/primary-reboot/report.md) | 3 FAIL | 2 PASS, 1 FAIL | 5.93 to 6.14 s → 4.47 to 6.03 s | 3 FAIL → 3 FAIL | 79 | [3 PASS](7.25.3/medium/primary-reboot/report.md), 2.71 to 3.32 s | 3 PASS, 2.18 to 2.60 s |
| [primary-reboot-cables-down](all-members-loaded/medium/primary-reboot-cables-down/report.md) | 3 PASS | 3 PASS | 0.31 to 0.32 s → 0.31 to 0.42 s | 3 FAIL → 3 FAIL | 69 | [3 PASS](7.25.3/medium/primary-reboot-cables-down/report.md), 0.21 to 0.42 s | 3 PASS, 0.31 s |
| [secondary-power-loss](all-members-loaded/medium/secondary-power-loss/report.md) | 3 PASS | 3 PASS | 0.21 to 0.31 s → 0.00 to 0.21 s | 3 PASS → 3 PASS | 77 | [3 PASS](7.25.3/medium/secondary-power-loss/report.md), 0.21 s | 3 PASS, 0.00 to 0.21 s |
| [secondary-reboot](all-members-loaded/medium/secondary-reboot/report.md) | 3 FAIL | 3 FAIL | 2.71 to 3.33 s → 2.71 to 3.02 s | 3 FAIL → 3 FAIL | 79 | [3 PASS](7.25.3/medium/secondary-reboot/report.md), 3.22 to 3.33 s | 3 PASS, 2.70 to 3.23 s |

### medium-rstp, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [access-switch-reboot](all-members-loaded/medium-rstp/access-switch-reboot/report.md) | 5 PASS | 3 PASS, 2 FAIL | 14.25 to 16.43 s → 13.63 to 25.17 s | 3 PASS, 2 FAIL → 4 PASS, 1 FAIL | 78 | [5 PASS](7.25.3/medium-rstp/access-switch-reboot/report.md), 15.08 to 16.85 s | 3 PASS, 2 FAIL, 15.70 to 25.17 s |
| [access-uplink-member-loss](all-members-loaded/medium-rstp/access-uplink-member-loss/report.md) | 4 PASS, 1 FAIL | 5 PASS | 3.22 to 3.95 s → 3.12 to 3.74 s | 3 PASS, 2 FAIL → 4 PASS, 1 ERROR | 62 | [4 PASS, 1 ERROR](7.25.3/medium-rstp/access-uplink-member-loss/report.md), 0.00 to 3.74 s | 3 PASS, 2 ERROR, 0.21 to 3.54 s |
| [baseline](all-members-loaded/medium-rstp/baseline/report.md) | 5 PASS | 5 PASS | 0.00 s → 0.00 s | 4 PASS, 1 FAIL → 5 PASS | 50 | [5 PASS](7.25.3/medium-rstp/baseline/report.md), 0.00 s | 5 PASS, 0.00 s |
| [primary-power-loss](all-members-loaded/medium-rstp/primary-power-loss/report.md) | 5 PASS | 5 PASS | 1.46 to 1.56 s → 0.73 to 1.66 s | 5 FAIL → 5 FAIL | 97 | [5 FAIL](7.25.3/medium-rstp/primary-power-loss/report.md), 9.15 to 11.02 s | 5 FAIL, 9.88 to 11.02 s |
| [primary-reboot](all-members-loaded/medium-rstp/primary-reboot/report.md) | 1 PASS, 4 FAIL | 2 PASS, 3 FAIL | 4.47 to 7.80 s → 3.12 to 7.70 s | 5 FAIL → 5 FAIL | 94 | [5 FAIL](7.25.3/medium-rstp/primary-reboot/report.md), 8.32 to 17.68 s | 4 FAIL, 1 ERROR, 7.18 to 11.41 s |
| [primary-reboot-cables-down](all-members-loaded/medium-rstp/primary-reboot-cables-down/report.md) | 5 PASS | 5 PASS | 0.94 to 1.67 s → 0.63 to 1.56 s | 5 FAIL → 5 FAIL | 93 | [5 FAIL](7.25.3/medium-rstp/primary-reboot-cables-down/report.md), 9.26 to 13.89 s | 5 FAIL, 10.92 to 27.16 s |
| [secondary-power-loss](all-members-loaded/medium-rstp/secondary-power-loss/report.md) | 5 PASS | 5 PASS | 0.21 s → 0.00 to 0.21 s | 4 PASS, 1 FAIL → 5 PASS | 93 | [4 PASS, 1 ERROR](7.25.3/medium-rstp/secondary-power-loss/report.md), 0.21 s | 4 PASS, 1 ERROR, 0.00 to 0.21 s |
| [secondary-reboot](all-members-loaded/medium-rstp/secondary-reboot/report.md) | 4 PASS, 1 FAIL | 5 PASS | 2.29 to ≥ 26.83 s → 2.39 to 2.81 s | 4 PASS, 1 FAIL → 4 PASS, 1 FAIL | 89 | [3 PASS, 1 FAIL, 1 ERROR](7.25.3/medium-rstp/secondary-reboot/report.md), 2.60 to 3.12 s | 4 PASS, 1 ERROR, 2.50 to 3.23 s |

### medium-rstp-access-root, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [access-switch-reboot](all-members-loaded/medium-rstp-access-root/access-switch-reboot/report.md) | 3 PASS, 2 FAIL | 5 PASS | 15.29 to 25.58 s → 14.66 to 17.47 s | 4 PASS, 1 FAIL → 5 PASS | 74 | [5 FAIL](7.25.3/medium-rstp-access-root/access-switch-reboot/report.md), — | 5 FAIL, — |
| [access-uplink-member-loss](all-members-loaded/medium-rstp-access-root/access-uplink-member-loss/report.md) | 5 PASS | 5 PASS | 2.60 to 2.91 s → 2.50 to 2.71 s | 5 PASS → 5 PASS | 84 | [5 FAIL](7.25.3/medium-rstp-access-root/access-uplink-member-loss/report.md), — | 5 FAIL, — |
| [baseline](all-members-loaded/medium-rstp-access-root/baseline/report.md) | 5 PASS | 5 PASS | 0.00 s → 0.00 s | 5 PASS → 5 PASS | 58 | [5 FAIL](7.25.3/medium-rstp-access-root/baseline/report.md), — | 5 FAIL, — |
| [primary-power-loss](all-members-loaded/medium-rstp-access-root/primary-power-loss/report.md) | 5 PASS | 5 PASS | 0.00 to 0.21 s → 0.00 to 0.31 s | 4 PASS, 1 FAIL → 4 PASS, 1 FAIL | 109 | [5 FAIL](7.25.3/medium-rstp-access-root/primary-power-loss/report.md), — | 5 FAIL, — |
| [primary-reboot](all-members-loaded/medium-rstp-access-root/primary-reboot/report.md) | 5 FAIL | 4 FAIL, 1 ERROR | 6.55 to 7.28 s → 2.91 to 9.57 s | 5 FAIL → 5 FAIL | 103 | [5 FAIL](7.25.3/medium-rstp-access-root/primary-reboot/report.md), — | 5 FAIL, — |
| [secondary-power-loss](all-members-loaded/medium-rstp-access-root/secondary-power-loss/report.md) | 3 PASS, 2 FAIL | 5 PASS | 0.21 to ≥ 27.66 s → 0.21 s | 4 PASS, 1 FAIL → 4 PASS, 1 FAIL | 99 | [5 FAIL](7.25.3/medium-rstp-access-root/secondary-power-loss/report.md), — | 5 FAIL, — |
| [secondary-reboot](all-members-loaded/medium-rstp-access-root/secondary-reboot/report.md) | 3 FAIL, 2 ERROR | 5 FAIL | ≥ 25.79 to ≥ 27.56 s → ≥ 21.53 to ≥ 27.77 s | 1 PASS, 3 FAIL, 1 ERROR → 1 PASS, 3 FAIL, 1 not started | 93 | [5 FAIL](7.25.3/medium-rstp-access-root/secondary-reboot/report.md), — | 5 FAIL, — |

### small, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [bond-member-loss](all-members-loaded/small/bond-member-loss/report.md) | 3 PASS | 3 PASS | 2.60 to 2.70 s → 2.60 to 2.91 s | 3 PASS → 3 PASS | 60 | [3 PASS](7.25.3/small/bond-member-loss/report.md), 2.60 to 2.70 s | 3 PASS, 2.81 s |
| [cable-delay](all-members-loaded/small/cable-delay/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 54 | [3 PASS](7.25.3/small/cable-delay/report.md), 0.00 s | 3 PASS, 0.00 s |
| [cable-packet-loss](all-members-loaded/small/cable-packet-loss/report.md) | 3 FAIL | 3 FAIL | ≥ 15.18 to 40.03 s → ≥ 5.51 to 40.18 s | 3 FAIL → 3 FAIL | 52 | [3 FAIL](7.25.3/small/cable-packet-loss/report.md), ≥ 4.06 to 40.54 s | 3 FAIL, ≥ 15.39 to 39.73 s |
| [switch-reboot](all-members-loaded/small/switch-reboot/report.md) | 2 PASS, 3 FAIL | 3 FAIL | 2.18 to 6.14 s → 4.78 to 6.83 s | 2 PASS, 1 FAIL → 2 PASS, 1 FAIL | 79 | [5 PASS](7.25.3/small/switch-reboot/report.md), 2.19 to 3.12 s | 2 PASS, 1 FAIL, 2.39 to 2.60 s |
| [switch-reboot-cables-down](all-members-loaded/small/switch-reboot-cables-down/report.md) | 3 PASS | 3 PASS | 0.31 s → 0.31 to 0.42 s | 2 PASS, 1 FAIL → 2 PASS, 1 FAIL | 73 | [3 PASS](7.25.3/small/switch-reboot-cables-down/report.md), 0.31 to 0.42 s | 3 PASS, 0.31 s |

### small-bonded-peer-link, all members loaded

Setting compared: `mlag-lacp-fallback=yes`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [peer-bond-member-loss-and-primary-reboot](all-members-loaded/small-bonded-peer-link/peer-bond-member-loss-and-primary-reboot/report.md) | 3 FAIL | 3 FAIL | 5.60 to 5.70 s → 5.70 to 6.24 s | 3 FAIL → 3 FAIL | 74 | needs 7.26 | — |

### small-bonded-peer-link-production, all members loaded

Setting compared: `mlag-lacp-fallback=yes`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [peer-member-one-way-loss](all-members-loaded/small-bonded-peer-link-production/peer-member-one-way-loss/report.md) | 3 FAIL | 3 FAIL | 83.19 to 84.11 s → 82.81 to 83.40 s | 3 FAIL → 3 FAIL | 67 | needs 7.26 | — |
| [peer-member-two-way-loss](all-members-loaded/small-bonded-peer-link-production/peer-member-two-way-loss/report.md) | 3 FAIL | 3 FAIL | 80.63 to 83.19 s → 76.93 to 78.78 s | 3 FAIL → 3 FAIL | 67 | needs 7.26 | — |

### small-l34, all members loaded

Setting compared: `mlag-lacp-fallback=yes`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/small-l34/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 50 | [3 PASS](7.25.3/small-l34/baseline/report.md), 0.00 s | 3 PASS, 0.00 s |
| [bond-member-loss](all-members-loaded/small-l34/bond-member-loss/report.md) | 3 PASS | 3 PASS | 2.70 to 2.81 s → 2.70 to 2.81 s | 3 PASS → 3 PASS | 60 | [3 PASS](7.25.3/small-l34/bond-member-loss/report.md), 2.60 to 2.70 s | 3 PASS, 2.60 to 2.81 s |
| [cable-packet-loss](all-members-loaded/small-l34/cable-packet-loss/report.md) | 3 FAIL | 3 FAIL | 39.21 to 39.94 s → 0.00 to 39.73 s | 3 FAIL → 3 FAIL | 54 | [3 FAIL](7.25.3/small-l34/cable-packet-loss/report.md), 39.10 to 39.62 s | 3 FAIL, 39.21 to 39.94 s |
| [primary-power-loss](all-members-loaded/small-l34/primary-power-loss/report.md) | 2 PASS, 1 FAIL | 1 PASS, 2 FAIL | 0.00 to 0.42 s → 0.21 to 0.52 s | 3 PASS → 3 PASS | 73 | [2 PASS, 1 FAIL](7.25.3/small-l34/primary-power-loss/report.md), 0.00 to 0.31 s | 2 PASS, 1 FAIL, 0.00 to 0.73 s |
| [primary-reboot](all-members-loaded/small-l34/primary-reboot/report.md) | 3 FAIL | 3 FAIL | 6.23 to 6.43 s → 0.00 to 6.33 s | 1 PASS, 2 FAIL → 3 FAIL | 76 | [3 PASS](7.25.3/small-l34/primary-reboot/report.md), 2.71 to 3.02 s | 3 PASS, 2.18 to 3.12 s |
| [primary-reboot-cables-down](all-members-loaded/small-l34/primary-reboot-cables-down/report.md) | 3 FAIL | 3 FAIL | 0.62 to 0.73 s → 0.62 to 0.83 s | 3 PASS → 3 PASS | 72 | [1 PASS, 2 FAIL](7.25.3/small-l34/primary-reboot-cables-down/report.md), 0.31 to 0.52 s | 3 PASS, 0.31 to 0.42 s |
| [secondary-reboot](all-members-loaded/small-l34/secondary-reboot/report.md) | 3 PASS | 3 PASS | 0.31 to 3.02 s → 2.50 to 3.02 s | 3 PASS → 3 PASS | 79 | [3 PASS](7.25.3/small-l34/secondary-reboot/report.md), 2.50 to 2.70 s | 3 PASS, 2.71 to 3.02 s |

### small-mac-move, all members loaded

Setting compared: `mlag-lacp-fallback=yes`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/small-mac-move/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 46 | [3 PASS](7.25.3/small-mac-move/baseline/report.md), 0.00 s | 3 PASS, 0.00 s |
| [bond-member-loss](all-members-loaded/small-mac-move/bond-member-loss/report.md) | 3 PASS | 3 PASS | 2.60 to 2.70 s → 2.60 to 2.70 s | 3 PASS → 3 PASS | 52 | [3 PASS](7.25.3/small-mac-move/bond-member-loss/report.md), 2.60 to 2.70 s | 3 PASS, 2.70 to 2.81 s |
| [lacp-timeout](all-members-loaded/small-mac-move/lacp-timeout/report.md) | 4 PASS, 1 ERROR | 2 PASS, 1 ERROR | 3.33 to 3.43 s → 3.43 s | 3 PASS → 1 PASS, 1 FAIL, 1 ERROR | 52 | [2 PASS, 2 FAIL, 1 ERROR](7.25.3/small-mac-move/lacp-timeout/report.md), 3.33 to 6.45 s | 2 PASS, 1 ERROR, 3.43 to 3.85 s |
| [mac-age-relearn](all-members-loaded/small-mac-move/mac-age-relearn/report.md) | 3 PASS | 3 PASS | 25.17 s → 25.17 to 25.22 s | 3 PASS → 3 PASS | 62 | [3 PASS](7.25.3/small-mac-move/mac-age-relearn/report.md), 25.11 to 25.17 s | 3 PASS, 25.17 s |
| [mac-move](all-members-loaded/small-mac-move/mac-move/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 2 PASS, 1 FAIL | 62 | [3 PASS](7.25.3/small-mac-move/mac-move/report.md), 0.00 s | 3 PASS, 0.00 s |
| [member-flap-repeat](all-members-loaded/small-mac-move/member-flap-repeat/report.md) | 3 PASS | 2 PASS, 1 FAIL | 2.81 s → 2.81 to 3.22 s | 3 PASS → 3 PASS | 60 | [3 PASS](7.25.3/small-mac-move/member-flap-repeat/report.md), 2.81 to 2.91 s | 3 PASS, 2.70 s |
| [peer-link-loss](all-members-loaded/small-mac-move/peer-link-loss/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.21 to 0.31 s | 3 PASS → 3 FAIL | 69 | [3 PASS](7.25.3/small-mac-move/peer-link-loss/report.md), 0.00 s | 3 PASS, 0.00 s |
| [primary-power-loss](all-members-loaded/small-mac-move/primary-power-loss/report.md) | 3 PASS | 3 PASS | 0.00 to 0.21 s → 0.00 s | 3 PASS → 3 PASS | 72 | [3 PASS](7.25.3/small-mac-move/primary-power-loss/report.md), 0.00 to 0.42 s | 3 PASS, 0.00 to 0.21 s |
| [primary-reboot](all-members-loaded/small-mac-move/primary-reboot/report.md) | 3 FAIL, 2 ERROR | 3 FAIL | 0.00 to 6.54 s → 6.22 to 14.97 s | 1 PASS, 2 FAIL → 3 FAIL | 73 | [5 PASS](7.25.3/small-mac-move/primary-reboot/report.md), 2.39 to 2.91 s | 3 PASS, 2.39 to 3.12 s |
| [secondary-power-loss](all-members-loaded/small-mac-move/secondary-power-loss/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 to 0.21 s | 3 PASS → 3 PASS | 79 | [3 PASS](7.25.3/small-mac-move/secondary-power-loss/report.md), 0.00 s | 3 PASS, 0.00 s |
| [secondary-reboot](all-members-loaded/small-mac-move/secondary-reboot/report.md) | 3 FAIL | 3 FAIL | 0.00 s → 2.50 to 2.71 s | 3 FAIL → 3 FAIL | 75 | [3 PASS](7.25.3/small-mac-move/secondary-reboot/report.md), 0.00 s | 3 PASS, 0.00 s |

### small-rstp, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [bond-member-loss](all-members-loaded/small-rstp/bond-member-loss/report.md) | 3 PASS | 3 PASS | 2.70 to 2.81 s → 2.70 s | 3 PASS → 3 PASS | 58 | [3 PASS](7.25.3/small-rstp/bond-member-loss/report.md), 2.60 to 2.81 s | 3 PASS, 2.70 to 2.81 s |
| [cable-delay](all-members-loaded/small-rstp/cable-delay/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 54 | [3 PASS](7.25.3/small-rstp/cable-delay/report.md), 0.00 s | 3 PASS, 0.00 s |
| [cable-packet-loss](all-members-loaded/small-rstp/cable-packet-loss/report.md) | 3 FAIL | 3 FAIL | ≥ 4.37 to 39.87 s → 39.94 to 40.66 s | 3 FAIL → 3 FAIL | 56 | [3 FAIL](7.25.3/small-rstp/cable-packet-loss/report.md), ≥ 4.16 to 38.90 s | 3 FAIL, 39.70 to 39.91 s |
| [switch-reboot](all-members-loaded/small-rstp/switch-reboot/report.md) | 3 FAIL | 2 PASS, 1 FAIL | 5.62 to 5.93 s → 3.02 to 6.14 s | 1 PASS, 2 FAIL → 2 PASS, 1 FAIL | 72 | [2 PASS, 1 FAIL](7.25.3/small-rstp/switch-reboot/report.md), 2.18 to 3.12 s | 3 PASS, 2.60 to 3.12 s |

### small-shared-mac, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [shared-mac](all-members-loaded/small-shared-mac/shared-mac/report.md) | 3 FAIL | 3 FAIL | 0.00 to 0.21 s → 0.00 s | — | 7,999 | [3 FAIL](7.25.3/small-shared-mac/shared-mac/report.md), 0.00 s | — |

### small-strict, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [bond-member-loss](all-members-loaded/small-strict/bond-member-loss/report.md) | 3 PASS | 3 PASS | 0.42 s → 0.31 to 0.42 s | 3 PASS → 3 PASS | 58 | needs 7.26 | — |
| [cable-delay](all-members-loaded/small-strict/cable-delay/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 50 | needs 7.26 | — |
| [cable-packet-loss](all-members-loaded/small-strict/cable-packet-loss/report.md) | 3 PASS | 3 PASS | 2.39 to 3.43 s → 3.33 to 3.43 s | 3 PASS → 3 PASS | 52 | needs 7.26 | — |
| [switch-reboot](all-members-loaded/small-strict/switch-reboot/report.md) | 3 PASS | 2 PASS, 1 FAIL | 2.18 to 2.50 s → 2.81 to 2.91 s | 1 PASS, 2 FAIL → 3 PASS | 68 | needs 7.26 | — |

### two-pair, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/two-pair/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 48 | needs 7.26 | — |
| [inter-pair-member-flap](all-members-loaded/two-pair/inter-pair-member-flap/report.md) | 3 PASS | 3 PASS | 0.31 to 0.42 s → 0.31 to 0.52 s | 3 PASS → 3 PASS | 56 | needs 7.26 | — |
| [power-loss-a-primary](all-members-loaded/two-pair/power-loss-a-primary/report.md) | 3 FAIL | 3 FAIL | 8.94 to 9.77 s → 6.86 to 11.02 s | 3 FAIL → 3 FAIL | 74 | needs 7.26 | — |
| [power-loss-a-secondary](all-members-loaded/two-pair/power-loss-a-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → 8.63 to 11.96 s | 3 PASS → 3 FAIL | 74 | needs 7.26 | — |
| [power-loss-b-primary](all-members-loaded/two-pair/power-loss-b-primary/report.md) | 3 FAIL | 3 FAIL | 8.84 to 9.98 s → 8.53 to 12.17 s | 3 FAIL → 3 FAIL | 77 | needs 7.26 | — |
| [power-loss-b-secondary](all-members-loaded/two-pair/power-loss-b-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → 8.64 to 10.71 s | 3 PASS → 3 FAIL | 77 | needs 7.26 | — |
| [reboot-a-primary](all-members-loaded/two-pair/reboot-a-primary/report.md) | 3 FAIL | 3 FAIL | 14.25 to 17.78 s → 8.53 to 13.94 s | 3 FAIL → 3 FAIL | 74 | needs 7.26 | — |
| [reboot-a-secondary](all-members-loaded/two-pair/reboot-a-secondary/report.md) | 3 FAIL | 3 FAIL | 0.00 s → 8.32 to 14.04 s | 3 FAIL → 3 FAIL | 74 | needs 7.26 | — |
| [reboot-b-primary](all-members-loaded/two-pair/reboot-b-primary/report.md) | 3 FAIL | 3 FAIL | 14.25 to 14.35 s → 8.74 to 14.04 s | 3 FAIL → 3 FAIL | 76 | needs 7.26 | — |
| [reboot-b-secondary](all-members-loaded/two-pair/reboot-b-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → 8.53 to 14.14 s | 3 PASS → 3 FAIL | 74 | needs 7.26 | — |

### two-pair-rstp, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/two-pair-rstp/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 54 | needs 7.26 | — |
| [inter-pair-member-flap](all-members-loaded/two-pair-rstp/inter-pair-member-flap/report.md) | 3 PASS | 3 PASS | 0.31 to 1.76 s → 0.42 to 1.87 s | 3 PASS → 2 PASS, 1 FAIL | 92 | needs 7.26 | — |
| [reboot-a-primary](all-members-loaded/two-pair-rstp/reboot-a-primary/report.md) | 3 FAIL | 3 FAIL | 14.04 to 14.98 s → 14.46 to 14.98 s | 3 FAIL → 3 FAIL | 94 | needs 7.26 | — |
| [reboot-a-secondary](all-members-loaded/two-pair-rstp/reboot-a-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 to 0.21 s → 15.08 to 15.50 s | 3 PASS → 3 FAIL | 91 | needs 7.26 | — |
| [reboot-b-primary](all-members-loaded/two-pair-rstp/reboot-b-primary/report.md) | 3 FAIL | 3 FAIL | 14.04 to 15.91 s → 15.29 to 16.54 s | 3 FAIL → 3 FAIL | 93 | needs 7.26 | — |
| [reboot-b-secondary](all-members-loaded/two-pair-rstp/reboot-b-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 to 0.21 s → 15.08 to 16.43 s | 3 PASS → 3 FAIL | 88 | needs 7.26 | — |

### two-pair-rstp-strict, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/two-pair-rstp-strict/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 56 | needs 7.26 | — |
| [inter-pair-member-flap](all-members-loaded/two-pair-rstp-strict/inter-pair-member-flap/report.md) | 3 PASS | 3 PASS | 1.77 to 1.98 s → 1.97 to 1.98 s | 2 PASS, 1 FAIL → 3 PASS | 90 | needs 7.26 | — |
| [power-loss-a-primary](all-members-loaded/two-pair-rstp-strict/power-loss-a-primary/report.md) | 3 FAIL | 3 FAIL | 8.74 to 10.19 s → 9.36 to 10.40 s | 3 FAIL → 3 FAIL | 86 | needs 7.26 | — |
| [power-loss-a-secondary](all-members-loaded/two-pair-rstp-strict/power-loss-a-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → 10.09 to 11.02 s | 3 PASS → 3 FAIL | 86 | needs 7.26 | — |
| [power-loss-b-primary](all-members-loaded/two-pair-rstp-strict/power-loss-b-primary/report.md) | 3 FAIL | 3 FAIL | 9.26 to 10.71 s → 9.26 to 10.19 s | 3 FAIL → 2 FAIL, 1 not started | 96 | needs 7.26 | — |
| [power-loss-b-secondary](all-members-loaded/two-pair-rstp-strict/power-loss-b-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 to 0.21 s → 9.99 to 10.40 s | 3 PASS → 2 FAIL, 1 not started | 91 | needs 7.26 | — |
| [reboot-a-primary](all-members-loaded/two-pair-rstp-strict/reboot-a-primary/report.md) | 3 FAIL | 3 FAIL | 13.94 to 14.98 s → 14.67 to 15.08 s | 3 FAIL → 2 FAIL, 1 not started | 88 | needs 7.26 | — |
| [reboot-a-secondary](all-members-loaded/two-pair-rstp-strict/reboot-a-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 to 0.21 s → 15.08 to 15.29 s | 2 PASS, 1 FAIL → 2 FAIL, 1 not started | 94 | needs 7.26 | — |
| [reboot-b-primary](all-members-loaded/two-pair-rstp-strict/reboot-b-primary/report.md) | 3 FAIL | 3 FAIL | 14.25 to 15.29 s → 16.33 to ≥ 27.46 s | 3 FAIL → 2 FAIL, 1 not started | 93 | needs 7.26 | — |
| [reboot-b-secondary](all-members-loaded/two-pair-rstp-strict/reboot-b-secondary/report.md) | 3 PASS | 5 FAIL, 1 not started | 0.00 to 0.21 s → 15.18 to 18.82 s | 3 PASS → 3 FAIL, 3 not started | 105 | needs 7.26 | — |

### two-pair-rstp-strict-min-links-1, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/two-pair-rstp-strict-min-links-1/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 56 | needs 7.26 | — |
| [inter-pair-member-flap](all-members-loaded/two-pair-rstp-strict-min-links-1/inter-pair-member-flap/report.md) | 3 PASS | 2 PASS, 1 FAIL | 0.31 to 1.87 s → 0.21 to 0.31 s | 3 PASS → 3 PASS | 88 | needs 7.26 | — |
| [power-loss-a-primary](all-members-loaded/two-pair-rstp-strict-min-links-1/power-loss-a-primary/report.md) | 3 PASS | 3 PASS | 1.46 to 1.56 s → 1.46 to 1.56 s | 1 PASS, 2 FAIL → 3 FAIL | 101 | needs 7.26 | — |
| [power-loss-a-secondary](all-members-loaded/two-pair-rstp-strict-min-links-1/power-loss-a-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → ≥ 22.67 to ≥ 26.62 s | 3 PASS → 3 FAIL | 143 | needs 7.26 | — |
| [power-loss-b-primary](all-members-loaded/two-pair-rstp-strict-min-links-1/power-loss-b-primary/report.md) | 2 PASS, 1 FAIL | 2 PASS, 1 FAIL, 3 not started | 0.21 to 5.51 s → 4.58 to 5.51 s | 2 PASS, 1 FAIL → 1 PASS, 2 FAIL, 3 not started | 113 | needs 7.26 | — |
| [power-loss-b-secondary](all-members-loaded/two-pair-rstp-strict-min-links-1/power-loss-b-secondary/report.md) | 3 PASS | 1 PASS, 2 FAIL, 3 not started | 0.00 s → 1.66 to ≥ 26.63 s | 3 PASS → 1 PASS, 1 FAIL, 4 not started | 105 | needs 7.26 | — |
| [reboot-a-primary](all-members-loaded/two-pair-rstp-strict-min-links-1/reboot-a-primary/report.md) | 3 FAIL | 1 PASS, 2 FAIL, 3 not started | 5.30 to 6.24 s → 4.89 to ≥ 28.50 s | 3 FAIL → 2 FAIL, 4 not started | 87 | needs 7.26 | — |
| [reboot-a-secondary](all-members-loaded/two-pair-rstp-strict-min-links-1/reboot-a-secondary/report.md) | 3 PASS | 2 FAIL, 1 ERROR, 3 not started | 0.00 to 0.21 s → 0.21 to ≥ 28.70 s | 3 PASS → 1 PASS, 2 FAIL, 3 not started | 108 | needs 7.26 | — |
| [reboot-b-primary](all-members-loaded/two-pair-rstp-strict-min-links-1/reboot-b-primary/report.md) | 3 FAIL | 3 FAIL, 3 not started | 5.72 to 8.11 s → 5.93 to ≥ 31.51 s | 3 FAIL → 3 FAIL, 3 not started | 99 | needs 7.26 | — |
| [reboot-b-secondary](all-members-loaded/two-pair-rstp-strict-min-links-1/reboot-b-secondary/report.md) | 3 PASS | 2 FAIL, 1 ERROR, 3 not started | 0.00 to 0.21 s → 0.21 to ≥ 23.82 s | 3 PASS → 3 FAIL, 3 not started | 100 | needs 7.26 | — |

### two-pair-strict, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [baseline](all-members-loaded/two-pair-strict/baseline/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.00 s | 3 PASS → 3 PASS | 48 | needs 7.26 | — |
| [inter-pair-member-flap](all-members-loaded/two-pair-strict/inter-pair-member-flap/report.md) | 3 PASS | 3 PASS | 0.21 to 0.42 s → 0.31 to 0.42 s | 3 PASS → 3 PASS | 56 | needs 7.26 | — |
| [power-loss-a-primary](all-members-loaded/two-pair-strict/power-loss-a-primary/report.md) | 3 FAIL | 3 FAIL | 9.46 to 10.30 s → 8.84 to 11.34 s | 3 FAIL → 3 FAIL | 76 | needs 7.26 | — |
| [power-loss-a-secondary](all-members-loaded/two-pair-strict/power-loss-a-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → 6.87 to 12.06 s | 3 PASS → 3 FAIL | 73 | needs 7.26 | — |
| [power-loss-b-primary](all-members-loaded/two-pair-strict/power-loss-b-primary/report.md) | 3 FAIL | 3 FAIL | 9.47 to 11.24 s → 8.74 to 19.97 s | 3 FAIL → 3 FAIL | 72 | needs 7.26 | — |
| [power-loss-b-secondary](all-members-loaded/two-pair-strict/power-loss-b-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → 8.84 to 18.72 s | 3 PASS → 3 FAIL | 77 | needs 7.26 | — |
| [reboot-a-primary](all-members-loaded/two-pair-strict/reboot-a-primary/report.md) | 3 FAIL | 3 FAIL | 6.66 to 7.80 s → 6.55 to 8.74 s | 3 FAIL → 3 FAIL | 74 | needs 7.26 | — |
| [reboot-a-secondary](all-members-loaded/two-pair-strict/reboot-a-secondary/report.md) | 3 FAIL | 3 FAIL | 0.00 s → 7.80 to 14.25 s | 3 FAIL → 3 FAIL | 74 | needs 7.26 | — |
| [reboot-b-primary](all-members-loaded/two-pair-strict/reboot-b-primary/report.md) | 3 FAIL | 3 FAIL | 6.97 to 7.70 s → 6.45 to 8.53 s | 3 FAIL → 3 FAIL | 70 | needs 7.26 | — |
| [reboot-b-secondary](all-members-loaded/two-pair-strict/reboot-b-secondary/report.md) | 3 PASS | 3 FAIL | 0.00 s → 7.70 to 14.25 s | 3 PASS → 3 FAIL | 74 | needs 7.26 | — |

### two-pair-strict-min-links-1, all members loaded

Setting compared: `mlag-lacp-fallback=no`.

| Test | First pass | All members loaded | Longest outage, first pass → loaded | Opposite setting, first pass → loaded | Most sync frames in 10 s | 7.25.3 | 7.25.3, opposite setting |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [power-loss-a-primary](all-members-loaded/two-pair-strict-min-links-1/power-loss-a-primary/report.md) | 3 PASS | 3 PASS | 0.00 to 0.21 s → 0.00 to 0.21 s | 3 PASS → 3 PASS | 74 | needs 7.26 | — |
| [power-loss-a-secondary](all-members-loaded/two-pair-strict-min-links-1/power-loss-a-secondary/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.21 s | 3 PASS → 3 PASS | 77 | needs 7.26 | — |
| [power-loss-b-primary](all-members-loaded/two-pair-strict-min-links-1/power-loss-b-primary/report.md) | 3 PASS | 3 PASS | 0.00 to 0.21 s → 0.21 s | 3 PASS → 1 PASS, 2 FAIL | 84 | needs 7.26 | — |
| [power-loss-b-secondary](all-members-loaded/two-pair-strict-min-links-1/power-loss-b-secondary/report.md) | 3 PASS | 3 PASS | 0.00 s → 0.21 s | 3 PASS → 3 PASS | 77 | needs 7.26 | — |
| [reboot-a-primary](all-members-loaded/two-pair-strict-min-links-1/reboot-a-primary/report.md) | 5 FAIL | 3 FAIL | 4.37 to 6.24 s → 4.68 to 6.24 s | 3 FAIL → 3 FAIL | 74 | needs 7.26 | — |
| [reboot-a-secondary](all-members-loaded/two-pair-strict-min-links-1/reboot-a-secondary/report.md) | 3 FAIL | 3 FAIL | 0.00 s → 4.78 to 6.14 s | 3 FAIL → 3 FAIL | 73 | needs 7.26 | — |
| [reboot-b-primary](all-members-loaded/two-pair-strict-min-links-1/reboot-b-primary/report.md) | 5 FAIL | 1 PASS, 2 FAIL | 5.51 to 6.24 s → 4.78 to 6.14 s | 3 FAIL → 3 FAIL | 77 | needs 7.26 | — |
| [reboot-b-secondary](all-members-loaded/two-pair-strict-min-links-1/reboot-b-secondary/report.md) | 3 PASS | 2 PASS, 1 FAIL | 0.00 s → 2.91 to 6.24 s | 3 PASS → 2 PASS, 1 FAIL | 76 | needs 7.26 | — |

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

### All members loaded, 7.26rc4

| Lab | Setting of the release run | Opposite setting |
| --- | --- | --- |
| large | [51950017646](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950017646), [51950022141](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950022141), [51950026622](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950026622), [51950030949](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950030949), [51950035559](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950035559), [51950040342](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950040342) (baseline only), [51950044754](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950044754) (baseline only), [51950049479](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950049479) (baseline only), [51950053948](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950053948) (baseline only), [51950058244](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51950058244) (baseline only) | — |
| medium | [51949237278](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949237278), [51949280367](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949280367), [51949320016](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949320016) | [51949260825](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949260825), [51949302608](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949302608), [51949342871](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949342871) |
| medium-rstp | [51949241735](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949241735), [51949284683](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949284683), [51949324507](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949324507), [51949365573](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949365573), [51949384058](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949384058) | [51949265746](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949265746), [51949306810](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949306810), [51949347416](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949347416), [51949360936](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949360936), [51949379501](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949379501) |
| medium-rstp-access-root | [51949246195](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949246195), [51949289234](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949289234), [51949328710](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949328710), [51949370369](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949370369), [51949388633](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949388633) | [51949270644](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949270644), [51949311140](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949311140), [51949351898](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949351898), [51949375147](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949375147), [51949393166](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949393166) |
| small | [51948978915](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51948978915), [51949065245](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949065245), [51949153349](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949153349) | [51949019490](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949019490), [51949110072](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949110072), [51949197126](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949197126) |
| small-bonded-peer-link | [51951312438](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951312438), [51951346152](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951346152), [51951379178](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951379178) | [51951329601](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951329601), [51951362564](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951362564), [51951393362](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951393362) |
| small-bonded-peer-link-production | [51951317961](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951317961), [51951351852](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951351852), [51951383852](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951383852) | [51951335174](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951335174), [51951368046](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951368046), [51951398286](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951398286) |
| small-l34 | [51949255835](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949255835), [51949297856](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949297856), [51949337992](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949337992) | [51949275562](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949275562), [51949315721](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949315721), [51949356544](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949356544) |
| small-mac-move | [51951306612](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951306612), [51951340533](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951340533), [51951373369](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951373369) | [51951323652](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951323652), [51951357394](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951357394), [51951388448](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951388448) |
| small-rstp | [51948983266](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51948983266), [51949070220](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949070220), [51949158471](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949158471) | [51949024097](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949024097), [51949114779](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949114779), [51949201784](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949201784) |
| small-shared-mac | [51949250867](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949250867), [51949293918](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949293918), [51949333418](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949333418) | — |
| small-strict | [51948987830](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51948987830), [51949075808](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949075808), [51949163666](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949163666) | [51949028764](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949028764), [51949119670](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949119670), [51949206198](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949206198) |
| two-pair | [51948992359](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51948992359), [51949080806](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949080806), [51949168516](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949168516) | [51949034079](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949034079), [51949124193](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949124193), [51949210662](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949210662) |
| two-pair-rstp | [51948996763](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51948996763), [51949085684](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949085684), [51949173433](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949173433) | [51949039260](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949039260), [51949128876](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949128876), [51949214862](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949214862) |
| two-pair-rstp-strict | [51949005242](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949005242), [51949095746](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949095746), [51949183195](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949183195), [51951669617](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951669617) (reboot-b-secondary only), [51951674534](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951674534) (reboot-b-secondary only), [51951679426](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951679426) (reboot-b-secondary only) | [51949049586](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949049586), [51949138435](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949138435), [51949224030](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949224030), [51951684287](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951684287) (reboot-b-secondary only), [51951689122](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951689122) (reboot-b-secondary only), [51951693894](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951693894) (reboot-b-secondary only) |
| two-pair-rstp-strict-min-links-1 | [51949014726](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949014726), [51949105630](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949105630), [51949192650](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949192650), [51951494638](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951494638) (power-loss-b-primary only), [51951499430](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951499430) (power-loss-b-secondary only), [51951504371](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951504371) (reboot-a-primary only), [51951509295](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951509295) (reboot-a-secondary only), [51951514036](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951514036) (reboot-b-primary only), [51951518479](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951518479) (reboot-b-secondary only), [51951523421](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951523421) (power-loss-b-primary only), [51951528771](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951528771) (power-loss-b-secondary only), [51951533869](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951533869) (reboot-a-primary only), [51951538658](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951538658) (reboot-a-secondary only), [51951543545](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951543545) (reboot-b-primary only), [51951548266](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951548266) (reboot-b-secondary only), [51951553091](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951553091) (power-loss-b-primary only), [51951557888](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951557888) (power-loss-b-secondary only), [51951563725](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951563725) (reboot-a-primary only), [51951568665](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951568665) (reboot-a-secondary only), [51951573576](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951573576) (reboot-b-primary only), [51951578299](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951578299) (reboot-b-secondary only) | [51949060126](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949060126), [51949148411](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949148411), [51949232876](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949232876), [51951583224](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951583224) (power-loss-b-primary only), [51951588718](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951588718) (power-loss-b-secondary only), [51951593845](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951593845) (reboot-a-primary only), [51951598763](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951598763) (reboot-a-secondary only), [51951603359](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951603359) (reboot-b-primary only), [51951607979](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951607979) (reboot-b-secondary only), [51951612518](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951612518) (power-loss-b-primary only), [51951616864](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951616864) (power-loss-b-secondary only), [51951622300](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951622300) (reboot-a-primary only), [51951627144](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951627144) (reboot-a-secondary only), [51951631810](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951631810) (reboot-b-primary only), [51951636368](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951636368) (reboot-b-secondary only), [51951640920](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951640920) (power-loss-b-primary only), [51951645611](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951645611) (power-loss-b-secondary only), [51951650305](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951650305) (reboot-a-primary only), [51951655133](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951655133) (reboot-a-secondary only), [51951660068](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951660068) (reboot-b-primary only), [51951664689](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51951664689) (reboot-b-secondary only) |
| two-pair-strict | [51949001034](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949001034), [51949090568](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949090568), [51949178481](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949178481) | [51949044283](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949044283), [51949133502](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949133502), [51949219265](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949219265) |
| two-pair-strict-min-links-1 | [51949009971](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949009971), [51949100986](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949100986), [51949187826](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949187826) | [51949054752](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949054752), [51949143456](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949143456), [51949228397](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51949228397) |

### 7.25.3

| Lab | Setting of the release run | Opposite setting |
| --- | --- | --- |
| large | [51947343115](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947343115), [51947423467](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947423467), [51947499126](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947499126), [51947573937](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947573937), [51947578297](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947578297), [51947646742](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947646742) (baseline only), [51947652125](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947652125) (baseline only), [51947656766](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947656766) (baseline only), [51947661340](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947661340) (baseline only), [51947666097](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947666097) (baseline only) | — |
| medium | [51947348066](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947348066), [51947427899](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947427899), [51947503697](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947503697), [51947587398](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947587398) (access-switch-reboot only), [51947619623](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947619623) (access-switch-reboot only) | [51947388873](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947388873), [51947465915](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947465915), [51947541629](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947541629) |
| medium-rstp | [51947352828](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947352828), [51947432245](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947432245), [51947508893](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947508893), [51947596994](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947596994), [51947628868](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947628868) | [51947394059](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947394059), [51947470589](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947470589), [51947546349](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947546349), [51947592341](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947592341), [51947624269](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947624269) |
| medium-rstp-access-root | [51947357109](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947357109), [51947437048](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947437048), [51947513475](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947513475), [51947601602](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947601602), [51947633405](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947633405) | [51947399355](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947399355), [51947475088](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947475088), [51947551197](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947551197), [51947606222](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947606222), [51947637849](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947637849) |
| small | [51947362335](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947362335), [51947442043](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947442043), [51947517839](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947517839), [51947610730](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947610730) (switch-reboot only), [51947642291](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947642291) (switch-reboot only) | [51947404345](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947404345), [51947479858](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947479858), [51947556279](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947556279) |
| small-l34 | [51947378059](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947378059), [51947456393](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947456393), [51947532040](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947532040) | [51947414240](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947414240), [51947489464](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947489464), [51947565351](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947565351) |
| small-mac-move | [51947383368](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947383368), [51947461229](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947461229), [51947536711](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947536711), [51947582795](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947582795) (lacp-timeout and primary-reboot only), [51947615209](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947615209) (lacp-timeout and primary-reboot only) | [51947418896](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947418896), [51947494438](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947494438), [51947569667](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947569667) |
| small-rstp | [51947367681](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947367681), [51947446762](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947446762), [51947522439](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947522439) | [51947409243](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947409243), [51947484342](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947484342), [51947560907](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947560907) |
| small-shared-mac | [51947372676](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947372676), [51947451652](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947451652), [51947527183](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51947527183) | — |

The 18 further deployments of Large on 7.25.3, `baseline` only, on `main` at commit `ed736da2`: [51982470844](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982470844), [51982474553](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982474553), [51982478017](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982478017), [51982481105](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982481105), [51982484037](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982484037), [51982487128](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982487128), [51982490054](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982490054), [51982493076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982493076), [51982496160](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982496160), [51982499107](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982499107), [51982502191](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982502191), [51982505361](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982505361), [51982508391](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982508391), [51982511642](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982511642), [51982515033](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982515033), [51982518080](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982518080), [51986405312](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51986405312), [51986417513](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51986417513).
