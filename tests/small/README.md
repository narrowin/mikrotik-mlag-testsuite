# Small MLAG lab

The lab is two MikroTik CHR switches, `switch1` and `switch2`, joined by a peer link and running MLAG with spanning tree off.
Three Linux hosts, `host1` to `host3`, each have one cable to each switch, bonded with LACP.
A collector node, `syslog`, receives the log of both switches.

## Live runs

Run on 28 November 2026 with RouterOS 7.26beta7 in our CHR image `ghcr.io/narrowin/vrnetlab_mikrotik_routeros@sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10` and Networka 0.5.2+chr.5, in five fresh-deploy rounds; each round ran all four tests once. Every replay produced byte-identical `result.json` and `report.md`. The links open the generated reports, and `image-proof.json` in each run folder records the image of every node; full evidence stays in `test-results/live-20261128-image-dbd8a548/small/` and in `test-results/live-20261128-image-dbd8a548-r2/small/` to `-r5/small/`. The [results table](../../README.md#results) shows round 1, because a summary cell takes one run per test.

| Test | Round 1 | Round 2 | Round 3 | Round 4 | Round 5 |
| --- | --- | --- | --- | --- | --- |
| bond-member-loss | [PASS](runs/live-20261128-image-dbd8a548/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r2/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r3/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r4/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r5/bond-member-loss/report.md) |
| cable-delay | [PASS](runs/live-20261128-image-dbd8a548/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r2/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r3/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r4/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r5/cable-delay/report.md) |
| cable-packet-loss | [ERROR](runs/live-20261128-image-dbd8a548/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r2/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r3/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r4/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r5/cable-packet-loss/report.md) |
| switch-reboot | [PASS](runs/live-20261128-image-dbd8a548/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r2/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r3/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r4/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r5/switch-reboot/report.md) |

bond-member-loss passed in all five rounds. On 27 November 2026 with the official `mikrotik/chr` image and Networka 0.5.2 it failed.
cable-packet-loss is ERROR in all five rounds; each report gives its reasons. [Small strict](../small-strict/README.md) runs the same tests with `lacp-strict=yes min-links=1` on the host bonds and coupled LACP control off on the hosts.

## Stream paths

[lab.yaml](lab/lab.yaml) defines three streams, one ping every 100 ms each: host1 to host2, host2 to host3 and host1 to host3.
Each host cable `eth1` goes to switch1 and `eth2` to switch2.
The Linux layer2 hash of the fixed host MACs puts host1 to host2 and host2 to host3 on the `eth2` cables to switch2, and host1 to host3 on the `eth1` cables to switch1.
The [reboot test](tests/switch-reboot.yaml) proves these paths with a path check in its Baseline step before it reboots switch1, so the reboot measures one stream through switch1 and two around it.
The lab sets no `mlag-priority`, so switch1's MLAG role can differ per deploy; the report's MLAG-state watch records it.

## RouterOS 7.26rc1 with the path check

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48236823843](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48236823843), artifact `lab-small`. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `8cf2d8a` and lab commit `b046dd0`. Each test ran once, and each replay gave the run's exit code. The links open the generated reports.

| Test | Verdict | Measured outages from report.md |
| --- | --- | --- |
| [switch-reboot](runs/gh-48236823843-726rc1-paths/switch-reboot/report.md) | FAIL | Path check pass: host1 to host3 crossed `host1:eth1` and `host3:eth1` with 38 of 38 delivered pings, the other two streams the `eth2` cables with 39 of 39. switch1 was MLAG primary. Reboot switch1, limit 4 s: host1 to host3 (through switch1) 5.49837 to 5.704 s, 59 lost; host1 to host2 (around) 5.49852 to 5.705 s, 58 lost; host2 to host3 (around) 5.49852 to 5.70402 s, 55 lost. |
| [bond-member-loss](runs/gh-48236823843-726rc1-paths/bond-member-loss/report.md) | PASS | host1 to host3: cable to switch1 down 0 to 0.207998 s (1 lost), back 2.392 to 2.60002 s (24 lost); no lost ping while the cable to switch2 went down and came back. host1 to host2: 2.39202 to 2.60004 s (24 lost) when the cable to switch2 came back. |
| [cable-delay](runs/gh-48236823843-726rc1-paths/cable-delay/report.md) | PASS | No lost ping on any stream. |
| [cable-packet-loss](runs/gh-48236823843-726rc1-paths/cable-packet-loss/report.md) | FAIL | host1 to host2: 29.328 to 39.8483 s (283 lost) against 4 s. host2 to host3 and host1 to host3: no lost ping. |

In the reboot, the two streams around switch1 stopped about as long as the stream through it.
The 7.26rc1 [release run](../releases/7.26rc1/small/) also gave FAIL for switch-reboot and cable-packet-loss.

## RouterOS 7.26rc1 reboot with the cables down

[switch-reboot-cables-down](tests/switch-reboot-cables-down.yaml) reboots switch1 as a switch on hardware does. Once switch1 stops sending its SSH greeting, Networka takes every cable of switch1 down at both ends, and it brings them back when the greeting returns. switch-reboot keeps carrier, as a CHR does, and a power loss takes carrier down without a shutdown. The limits are those of switch-reboot.

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48239476936](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48239476936), artifact `lab-small`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `79619cb` and lab commit `56442a8`. The test ran once, and its replay gave the run's exit code.

| Test | Verdict | Measured from report.md, limit 4 s |
| --- | --- | --- |
| [switch-reboot-cables-down](runs/gh-48239476936-726rc1-cables-down/switch-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 was MLAG secondary. switch1 stopped answering at +0.0580843 s, and its four cables were down at both ends by +0.123167 s. It answered again at +16.9655 s, and the cables were up by +17.0345 s. No stream lost a ping. Full lab state pass at +23.0219 s against 60 s. |

This run did not reboot the MLAG primary, so it does not repeat the 1.6 to 2.2 s through the primary from the ports-down CHR runs in MikroTik forum topic 274744. The [Medium primary reboot with the cables down](../medium/README.md#routeros-726rc1-primary-reboot-with-the-cables-down) did.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/small NAME=small-mlag CONFIG=tests/small/lab/devices.yml
```

The cable test is `TEST=bond-member-loss`, the reboot of switch1 in its current MLAG role is `TEST=switch-reboot`, and the same reboot with switch1's cables down is `TEST=switch-reboot-cables-down`. The two test files give the per-stream limits and their reasons. [Cable test](tests/bond-member-loss.yaml), [Reboot test](tests/switch-reboot.yaml)

## Additional Small tests

Cable delay and sustained one-way loss use the same topology. The MAC-move lab adds a MAC-move host on an active-backup bond and runs eleven tests.

[Cable delay](tests/cable-delay.yaml), [Sustained cable loss](tests/cable-packet-loss.yaml), [Small with a MAC-move host](../small-mac-move/README.md)
