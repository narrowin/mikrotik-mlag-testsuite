# Medium MLAG lab

The lab is one MLAG pair of MikroTik CHR switches, `switch1` and `switch2`, joined by a single-member peer link.
Switch1 is configured as MLAG primary (`mlag-priority=10`) and switch2 as MLAG secondary (`mlag-priority=20`).
`access-switch` is a third CHR with one LACP bond, `uplink`, that has one bond member to each peer.
`host1` has one cable to the access switch. `host2` has an LACP bond with one bond member to each peer.
Every bridge runs with spanning tree off, set in the startup config [switch.rsc](lab/switch.rsc).
A collector node, `syslog`, receives the log of all three switches.

## Live runs

Run on 28 November 2026 with RouterOS 7.26beta7 in our CHR image `ghcr.io/narrowin/vrnetlab_mikrotik_routeros@sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10` and Networka 0.5.2+chr.5. Each listed test ran once. Every replay produced byte-identical `result.json` and `report.md`. The links open the generated reports, and [image-proof.json](runs/live-20261128-image-dbd8a548/image-proof.json) records the image of every node; full evidence stays in `test-results/live-20261128-image-dbd8a548/medium/`.

- [PASS — baseline](runs/live-20261128-image-dbd8a548/baseline/report.md)
- [PASS — primary-power-loss](runs/live-20261128-image-dbd8a548/primary-power-loss/report.md)
- [PASS — primary-reboot](runs/live-20261128-image-dbd8a548/primary-reboot/report.md)
- [PASS — secondary-power-loss](runs/live-20261128-image-dbd8a548/secondary-power-loss/report.md)
- [PASS — secondary-reboot](runs/live-20261128-image-dbd8a548/secondary-reboot/report.md)

secondary-reboot passed. On 27 November 2026 with the official `mikrotik/chr` image and Networka 0.5.2 it failed.

On 7 December 2026, the [access uplink cable test](runs/live-20261207-726beta8-uplink-reconnect/access-uplink-member-loss/report.md) ran on RouterOS 7.26beta8 arm64 CHR, Containerlab `b58232c`, and Networka `25c51c767902`. The access switch was the RSTP root and its uplink used `edge=no point-to-point=no`. Both MLAG peers used `mlag-lacp-fallback=no`. The RouterOS LACP bonds used fast LACP, `lacp-strict=yes`, and `min-links=1`. Disconnect passed at up to 0.21 s. Reconnect reached 17.59 s against the 4 s limit. The final state checks and traffic recovery passed. Captures confirmed both traffic streams used the primary-side member before disconnect and the surviving member before reconnect. Replay reproduced the archived report and result byte for byte.

The [7.25.2 repeat](runs/live-20261207-7252-uplink-reconnect/README.md) reproduced the outage. Disconnect passed at 0.31 s and reconnect reached 18.12 s. The comparison includes LACP and RSTP timings for both releases.

## RouterOS 7.26rc1 reboots with the path check

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48236828838](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48236828838), artifact `lab-medium`, with only the two reboot tests. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `8cf2d8a` and lab commit `b046dd0`. Each test ran once, and each replay gave the run's exit code. The links open the generated reports.

| Test | Verdict | Measured outages from report.md, limit 5 s |
| --- | --- | --- |
| [primary-reboot](runs/gh-48236828838-726rc1-paths/primary-reboot/report.md) | FAIL | Path check pass. On switch1's cables, `via-switch1`: 6.76001 to 6.96901 s, 66 lost. On switch2's cables, `via-switch2`: 6.76002 to 6.97175 s, 66 lost. `eth1` streams: host1 to host2 6.65602 to 6.864 s (65 lost), host2 to host1 6.74501 to 6.95301 s (68 lost). |
| [secondary-reboot](runs/gh-48236828838-726rc1-paths/secondary-reboot/report.md) | FAIL | Path check pass. On switch2's cables, `via-switch2`: 2.809 to 3.01596 s, 30 lost. On switch1's cables, `via-switch1`: no lost ping. `eth1` streams: host1 to host2 2.80703 to 3.01601 s (31 lost), host2 to host1 2.80702 to 3.01601 s (31 lost). All four streams pass their limits; the flood check fails, with 17 of 482 broadcast and 17 of 482 unknown-unicast frames returned to host2. |

The primary reboot stopped the stream around switch1 as long as the stream through it; the secondary reboot did not touch the stream around switch2. This run had the earlier 5 s limit on the stream around the rebooting switch.
The 7.26rc1 [release run](../releases/7.26rc1/medium/) also gave FAIL for both reboot tests, the secondary reboot on the same flood check.

## RouterOS 7.26rc1 primary reboot with the cables down

[primary-reboot-cables-down](tests/primary-reboot-cables-down.yaml) reboots switch1 with its cables down. At the first try without an SSH greeting, right after the reboot command returns (+0.0510803 s in run 48239481512), Networka takes every cable of switch1 down at both ends, while RouterOS is still shutting down. It brings them back when the greeting returns. The cables hold the ports down until then, so a run cannot show when RouterOS would have started them. In run 48239481512 the report has switch1's cables up at 14.586 s, its peer port `ether2` up at 15.129 s, and its MLAG bond member ports `ether3` and `ether4` up at 23.137 s, when switch1 reached mlag-state connected (sample at 23.826 s). The [Networka lab test guide](https://narrowin.github.io/networka/lab-tests/#what-the-run-measures) gives these limits; the test is a reboot with carrier loss at those two moments, not the carrier timing of a switch on hardware. primary-reboot keeps carrier, as a CHR does, and a power loss takes carrier down without a shutdown.

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48239481512](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48239481512), artifact `lab-medium`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `79619cb` and lab commit `56442a8`. The test ran once, and its replay gave the run's exit code.

| Test | Verdict | Measured from report.md, limit 5 s |
| --- | --- | --- |
| [primary-reboot-cables-down](runs/gh-48239481512-726rc1-cables-down/primary-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 was MLAG primary. switch1 stopped answering at +0.0510803 s, and its three cables were down at both ends by +0.0865198 s. It answered again at +6.50506 s, and the cables were up by +6.54027 s. No stream lost a ping in the reboot or the recovery step. Full lab state pass at +23.2061 s against 60 s. |

The first run of the same test, [workflow run 48238640989](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48238640989) with Networka `8697195` and lab commit `8a518e1`, gave ERROR, because that Networka did not save the topology the cable proof of its reboot step needs. Its report measured 2 lost pings, 0 to 0.208994 s, on `via-switch1` in the reboot step and none on the other streams; its run folder was not kept.
With carrier kept, the [primary reboot](#routeros-726rc1-reboots-with-the-path-check) stopped all four streams for about 6.8 s on the same image. None of the six cables-down runs of this test, 48238640989, 48239481512, [48241770267](#routeros-726rc1-reboots-with-0-s-around-the-rebooting-switch), [48244521530](#routeros-726rc1-primary-reboot-with-one-second-greeting-tries), [48247020673 and 48248091076](#routeros-726rc1-primary-reboot-with-overlapping-greeting-connections), came near the 1.6 to 2.2 s through the primary of the ports-down CHR runs in MikroTik forum topic 274744.

## RouterOS 7.26rc1 reboots with 0 s around the rebooting switch

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48241770267](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48241770267), artifact `lab-medium`, with only the three reboot tests. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `79619cb` and lab commit `6fba145`, which gives the via stream around the rebooting switch a 0 s limit. Each test ran once, and each replay gave the run's exit code. The links open the generated reports.

| Test | Verdict | Measured from report.md |
| --- | --- | --- |
| [primary-reboot](runs/gh-48241770267-726rc1-around-zero/primary-reboot/report.md) | FAIL | Path check pass. On switch1's cables, `via-switch1` (limit 5 s): 6.44795 to 6.657 s, 63 lost. On switch2's cables, `via-switch2` (limit 0 s): 6.34499 to 6.55103 s, 62 lost. `eth1` streams (limit 5 s): host1 to host2 6.44703 to 6.65703 s (63 lost), host2 to host1 6.43303 to 6.64005 s (64 lost). Full lab state pass at +20.8897 s against 60 s. |
| [secondary-reboot](runs/gh-48241770267-726rc1-around-zero/secondary-reboot/report.md) | FAIL | Path check pass. On switch2's cables, `via-switch2` (limit 5 s): 2.28802 to 2.49699 s, 24 lost. On switch1's cables, `via-switch1` (limit 0 s): no lost ping. `eth1` streams (limit 5 s): host1 to host2 2.28901 to 2.497 s (24 lost), host2 to host1 2.28901 to 2.49602 s (24 lost). All four streams pass their limits; the flood check fails, with 16 of 469 broadcast and 16 of 469 unknown-unicast frames returned to host2. |
| [primary-reboot-cables-down](runs/gh-48241770267-726rc1-around-zero/primary-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 was MLAG primary. switch1 stopped answering at +0.054457 s, and its three cables were down at both ends by +0.110369 s. It answered again at +16.9652 s, and the cables were up by +17.022 s. `via-switch1` (limit 5 s): 0 to 0.207999 s, 1 lost; no other stream lost a ping, `via-switch2` included. Full lab state pass at +22.575 s against 60 s. |

The primary reboot with carrier kept fails on the stream around switch1, as in run 48236828838. With the cables down, the stream around switch1 kept delivering. The greeting came back at +16.9652 s here and at +6.50506 s in run 48239481512. Networka `79619cb` waited up to 5 s on each greeting try back, so both times fall on the 5.2 s grid of those tries; the [run with one-second tries](#routeros-726rc1-primary-reboot-with-one-second-greeting-tries) also saw a late greeting.

## RouterOS 7.26rc1 primary reboot with one-second greeting tries

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48244521530](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48244521530), artifact `lab-medium`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `fb43864`, which waits up to 1 s on each greeting try back, and lab commit `8b5bfee`. The test ran once, and its replay gave the run's exit code.

| Test | Verdict | Measured from report.md |
| --- | --- | --- |
| [primary-reboot-cables-down](runs/gh-48244521530-726rc1-greeting-tries/primary-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 was MLAG primary. switch1 stopped answering at +0.0423918 s, and its three cables were down at both ends by +0.0889898 s. It answered again at +16.3077 s, and the cables were up by +16.3498 s. `eth1` streams (limit 5 s): host1 to host2 0.104011 to 0.312024 s (2 lost), host2 to host1 0 to 0.208008 s (1 lost). `via-switch1` (limit 5 s): 0 to 0.208005 s, 1 lost. `via-switch2` (limit 0 s): no lost ping. Full lab state pass at +21.9183 s against 60 s. |

The greeting came back about as late as in run 48241770267. In the report the MLAG watch started its first successful read of switch1 at 19.761 s, before the reboot step saw the greeting at 24.477 s, and switch1 was at mlag-state connected in the sample at 25.042 s. The report times only the start of a sample, and the watch waits up to 5 s for the greeting on one connection, so the report does not show whether the watch got its greeting before 24.477 s. The [runs with overlapping greeting connections](#routeros-726rc1-primary-reboot-with-overlapping-greeting-connections) measure the greeting against the connection that got it.

## RouterOS 7.26rc1 primary reboot with overlapping greeting connections

Networka `32d6cb1` and later open a new connection every 0.2 s on the way back, hold each up to 5 s and bring the cables up at the first greeting on any of them. The report gives when the connection that got the greeting was made and when the greeting came; from Networka `2b8fbff` it also gives when that connection was opened. Run 48247020673 used `32d6cb1` and lab commit `6cad572`, run 48248091076 used `2b8fbff` and lab commit `d963678`. Both ran on 9 December 2026 on GitHub-hosted runners, Lab calibration workflow runs [48247020673](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48247020673) and [48248091076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48248091076), artifact `lab-medium`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb` and the default `mlag-lacp-fallback=yes`. The test ran once in each, and each replay gave the run's exit code. switch1 was MLAG primary in both.

| Run | Verdict | Measured from report.md |
| --- | --- | --- |
| [48247020673](runs/gh-48247020673-726rc1-greeting-connections/primary-reboot-cables-down/report.md) | FAIL | Path check pass, 39 of 39 delivered pings at every point. switch1 stopped answering at +0.052821 s, and its three cables were down at both ends by +0.0973166 s. The connection that got the greeting was made at +6.58976 s and got it at +6.59807 s, 0.00830367 s later; the cables were up by +6.65588 s. `eth1` streams (limit 5 s): host1 to host2 0.312025 to 0.520023 s (4 lost), host2 to host1 0.311995 to 0.520023 s (4 lost). `via-switch1` (limit 5 s): 0.312069 to 0.521004 s, 4 lost. `via-switch2` (limit 0 s): 0.312025 to 0.521006 s, 4 lost. Full lab state pass at +23.4036 s against 60 s. |
| [48248091076](runs/gh-48248091076-726rc1-greeting-opened/primary-reboot-cables-down/report.md) | FAIL | Path check pass, 39 of 39 delivered pings at every point. switch1 stopped answering at +0.0539741 s, and its three cables were down at both ends by +0.11322 s. The connection that got the greeting was opened at +3.91895 s, made at +8.04435 s and got it at +8.05486 s, 0.0105142 s after it was made; the cables were up by +8.11397 s. `eth1` streams (limit 5 s): host1 to host2 0.312011 to 0.520015 s (8 lost), host2 to host1 0.312011 to 0.520007 s (7 lost). `via-switch1` (limit 5 s): 0.209025 to 0.416015 s, 6 lost. `via-switch2` (limit 0 s): 0.312008 to 0.520009 s, 7 lost. Full lab state pass at +19.2534 s against 60 s. |

The greeting came 8 and 11 ms after its connection was made, and the cables were up 58 and 59 ms after the first greeting Networka received. In run 48248091076 the connection that got the greeting was made 4.13 s after it was opened; whether switch1 had not yet answered the first SYN or the host delayed it (for example by ARP) was not checked. The management address of a `mikrotik_chr` node is RouterOS's own `ether1` on a bridge in the container, so no process in front of RouterOS made the connection. The runs therefore do not show when RouterOS could first have answered; they also save only the connection that got the greeting.
switch1 logged its MLAG peer port, ether2, `link up` 0.79 s and 0.83 s after the cables came up. The MLAG watch's first successful read of switch1 started 0.025 s after the reboot step saw the greeting in run 48247020673 and 1.552 s before it in run 48248091076; the report times only the start of a sample, so it does not show when the watch got its greeting.
On each report's timeline, run 48247020673 lost pings on all four streams from about 23.50 s, after switch1 logged its bonds to the access switch and host2 up at 23.246 and 23.252 s and before both switches reported MLAG connected at 23.818 and 23.823 s. Run 48248091076 lost pings on all four streams twice. First host1 to host2 from 8.318 s, after `switch1:eth3` was down at both ends at 8.313 s and before `switch1:eth1` and `switch1:eth2` were set down at 8.320 and 8.322 s, and the other three streams from 8.405 to 8.410 s, after all three cables were down. Then all four from about 23.39 to 23.48 s, after switch1 logged the same bonds up at 23.249 and 23.255 s. Both runs fail `via-switch2`, the stream around switch1, against its 0 s limit, where runs 48241770267 and 48244521530 lost no ping on it.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/medium NAME=medium-mlag CONFIG=tests/medium/lab/devices.yml
```

## Streams and state

[lab.yaml](lab/lab.yaml) defines four streams, one ping every 100 ms each: host1 to host2 and host2 to host1 from host1's `eth1`, and host1 to host2 from each of host1's two macvlan interfaces on the same cable, `via-switch1` (MAC `02:00:00:21:00:20`, 10.110.0.20) and `via-switch2` (MAC `02:00:00:21:00:21`, 10.110.0.22), set up by [host-setup.sh](lab/host-setup.sh).
The access switch uplink hashes on both MACs and host2's bond on MACs and addresses, so the `eth1` streams go toward host2 through switch2 and back through switch1, `via-switch1` stays on switch1 both ways and `via-switch2` on switch2.
The reboot and power-loss tests check these paths with a path check in their Baseline step, at host2's bond members and the access switch's uplink ends. A path check proves presence at its points, not absence elsewhere; a via stream seen on one switch's cables at both ends does not cross the other switch, so each of these tests measures one via stream through the faulted switch and one around it. Since 9 December 2026 the stream around the faulted switch has a 0 s limit, as MLAG must keep it delivering.
Before and after every test it checks that switch1 is the connected MLAG primary and switch2 the connected MLAG secondary, that all three bridges run with spanning tree off, that both bond members of the access switch uplink are synchronized, collecting and distributing, and that both bond members of host2 have carrier and are eligible.

## Tests and their limits

The limits, hold times and expectations come from the `medium-stp-off-*` cases of the earlier Medium suite and from the Small tests of the same kind in [Small with a MAC-move host](../small-mac-move/README.md).

| Test | Limits and where they come from |
| --- | --- |
| [Baseline](tests/baseline.yaml) | 4 s with no lost ping on any stream, from `medium-stp-off-baseline`. Each flooded probe from host2 reaches host1 once and never returns to host2, from the same case's single copy of each broadcast. The flood probe is the one of the Small secondary reboot. |
| [Secondary reboot](tests/secondary-reboot.yaml) | A 4 s Baseline with the path check, then reboot switch2. Each stream through switch2 may stop for 5 s, over a 16 s hold and a 3 s recovery, from `medium-stp-off-reboot-secondary`; `via-switch1` may lose no ping. 60 s for the new boot and healthy state, and the flood probe, as in the Small secondary reboot. |
| [Primary reboot](tests/primary-reboot.yaml) | A 4 s Baseline with the path check, then reboot switch1, with the same limits from `medium-stp-off-reboot-primary`; `via-switch2` may lose no ping. 60 s for recovery, as in the Small primary reboot. |
| [Primary reboot with the cables down](tests/primary-reboot-cables-down.yaml) | The primary reboot with every cable of switch1 down from its first missed SSH greeting until the greeting returns, with the same limits and recovery deadline. |
| [Secondary power loss](tests/secondary-power-loss.yaml) | A 4 s Baseline with the path check, then switch2 off for 20 s, then on. Each stream through switch2 may stop for 5 s, with a 16 s hold and a 3 s recovery, from `medium-stp-off-power-loss-secondary`; `via-switch1` may lose no ping. 180 s for the cold boot and healthy state, as in the Small power-loss tests. |
| [Primary power loss](tests/primary-power-loss.yaml) | Switch1 off for 20 s, with the same limits from `medium-stp-off-power-loss-primary`; `via-switch2` may lose no ping. |
| [Access uplink cable loss and return](tests/access-uplink-member-loss.yaml) | Disconnect the cable to switch1 for 8 s, then reconnect it and observe for 50 s. The Small cable-test limits allow each stream that crosses the cable 1 s on disconnect and 4 s on return; `via-switch2`, on the uplink to switch2, may lose no ping. Both RSTP variants run the same test. |

## Comparison with the earlier Medium suite

The old values are quoted from `results/index/streams.tsv` at commit `5929968`, from the `medium-stp-off-*` rows with bridge mode none, and from each run's `result.json` where noted. Both suites send one ping every 100 ms per stream and grade the stream from host1 to host2 (old stream 101) and back (old stream 201). Old runs: `ext-medium-stp-off` runs 01 and 02, `medium-search/stp-off`, `medium-search/stp-off-repeat` and `power-loss/medium-stp-off`. New values are from the reports of the 28 November runs listed above.

| Test | Old verdict and stops | New verdict and stops | Difference and reason |
| --- | --- | --- | --- |
| Baseline | PASS in every listed suite, no loss | PASS, no lost ping, flood probes pass | None. |
| Secondary reboot | PASS. Secondary down, host1 to host2: 2.914058–3.120603, 3.014945–3.221008, 2.390703–2.593125, 2.519232–2.728218 s. Secondary back: no loss in `ext` runs 01 and 02, 0.105286–0.319104 s in `stp-off`, 0–0.210774 s in `stp-off-repeat` | PASS. host1 to host2 2.71068–2.91781 s (27 lost), host2 to host1 2.71023–2.91409 s (27 lost). No flood probe returned to the sender | Within the range of the old stops. On 27 November 2026 with the official `mikrotik/chr` image and Networka 0.5.2 it failed. |
| Primary reboot | PASS. Primary down, host1 to host2: 2.187891–2.394104, 2.185535–2.391265, 1.980901–2.191478, 2.507501–2.7121 s. Primary back: no loss | PASS. host1 to host2 2.50827–2.71444 s (33 lost), host2 to host1 2.51727–2.72257 s (32 lost) | Close to the longest old stop, 2.507501–2.7121 s. |
| Secondary power loss | PASS. Secondary off: index 0–0.136906 / 0–0.147169 s and 0–0.126443 / 0–0.115665 s, none in `power-loss`. `result.json` of `ext` run 01 gives one failed probe per stream, 0–0.201683 s. Secondary back: none, 0–0.212253 s, 0–0.205269 s | PASS. Power lost: host2 to host1 1 lost, 0–0.210114 s. Power restored: no lost ping | One lost ping, as in the old `result.json`. The old index upper bounds below 0.2 s disagree with the old `result.json` of the same run; that is an old export issue. |
| Primary power loss | PASS. Primary off: no loss in `ext` run 01 and `power-loss`; 0–0.414994 s in `ext` run 02. Primary back: no loss, except 0–0.414994 s for `ext` run 02 | PASS. Power lost: host2 to host1 1 lost, 0–0.208934 s. Power restored: no lost ping | Same verdict. The one lost ping at power off is within the old `ext` run 02 stop of 0–0.414994 s. |

Primary power loss in detail:

- The phase limits differ. The old withdrawal phase ran from power off until the runner saw the new boot; the new power-lost step ends at power on. The `ext` run 02 `result.json` places its only stop, 3 failed probes at 0.207495–0.414987 s, in the withdrawal phase at 49.01 s, 19.7 s after power on and before the boot was observed at 50.76 s. That is the stop when switch1 rejoins as MLAG primary. The old index repeats the run 02 stop in its Primary back row, which its `result.json` does not.
- The old QEMU wrapper cannot account for a difference. It put each veth and TAP on a private two-port bridge with learning off and LACP, LLDP and STP forwarding on, and it set 10 Gbit/s full duplex. A two-port bridge sends every frame to its only other port whether or not it learns, and native CHR links also forward LACP and LLDP at 10 Gbit/s full duplex.
- One remaining difference is the order: Networka pauses the guest and then withdraws carrier, while the old runner withdrew carrier and then paused, both within 0.17 s.

The [Networka lab test guide](https://narrowin.github.io/networka/lab-tests/) explains the evidence and replay.
