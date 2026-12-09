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
Both reboot tests check these paths with a path check in their Baseline step before they reboot switch1: every delivered ping of host1 to host3 crossed `host1:eth1` and `host3:eth1`, and every ping of the other two streams the `eth2` cables at both hosts. A path check proves presence at its points, not absence elsewhere; with these cables, the two `eth2` streams do not cross switch1, so the reboot measures one stream through switch1 and two around it. Since 9 December 2026 the two streams around switch1 have a 0 s limit, as MLAG must keep them delivering.
The lab sets no `mlag-priority`, so switch1's MLAG role can differ per deploy; the report's MLAG-state watch records it.

## RouterOS 7.26rc1 with the path check

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48236823843](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48236823843), artifact `lab-small`. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `8cf2d8a` and lab commit `b046dd0`. Each test ran once, and each replay gave the run's exit code. The links open the generated reports.

| Test | Verdict | Measured outages from report.md |
| --- | --- | --- |
| [switch-reboot](runs/gh-48236823843-726rc1-paths/switch-reboot/report.md) | FAIL | Path check pass: host1 to host3 crossed `host1:eth1` and `host3:eth1` with 38 of 38 delivered pings, the other two streams the `eth2` cables with 39 of 39. switch1 was MLAG primary. Reboot switch1, limit 4 s: host1 to host3 (through switch1) 5.49837 to 5.704 s, 59 lost; host1 to host2 (around) 5.49852 to 5.705 s, 58 lost; host2 to host3 (around) 5.49852 to 5.70402 s, 55 lost. |
| [bond-member-loss](runs/gh-48236823843-726rc1-paths/bond-member-loss/report.md) | PASS | host1 to host3: cable to switch1 down 0 to 0.207998 s (1 lost), back 2.392 to 2.60002 s (24 lost); no lost ping while the cable to switch2 went down and came back. host1 to host2: 2.39202 to 2.60004 s (24 lost) when the cable to switch2 came back. |
| [cable-delay](runs/gh-48236823843-726rc1-paths/cable-delay/report.md) | PASS | No lost ping on any stream. |
| [cable-packet-loss](runs/gh-48236823843-726rc1-paths/cable-packet-loss/report.md) | FAIL | host1 to host2: 29.328 to 39.8483 s (283 lost) against 4 s. host2 to host3 and host1 to host3: no lost ping. |

In the reboot, the two streams around switch1 stopped about as long as the stream through it. This run had the earlier 4 s limit on those two streams.
The 7.26rc1 [release run](../releases/7.26rc1/small/) also gave FAIL for switch-reboot and cable-packet-loss.

## RouterOS 7.26rc1 reboot with the cables down

Since 9 December 2026, with Networka `bc12f03`, the cables of this test follow the switch's QEMU guest: they stay up while RouterOS shuts down, go down when the guest resets and each comes back when the booted RouterOS starts that port. On hardware (MikroTik forum topic 274744, post #76) the outages start at the surviving peer's reboot notice, with the rebooting primary's ports still up, and the earlier timing took the cables down before that. Every run of this test in this README used the earlier timing, which the next paragraph describes: cables down from the first missed SSH greeting until the greeting returned. Their outages describe that timing; no run with the new timing is listed here yet.

[switch-reboot-cables-down](tests/switch-reboot-cables-down.yaml) reboots switch1 with its cables down. At the first try without an SSH greeting, right after the reboot command returns (+0.0580843 s in run 48239476936), Networka takes every cable of switch1 down at both ends, while RouterOS is still shutting down. It brings them back when the greeting returns. The cables hold the ports down until then, so a run cannot show when RouterOS would have started them. Networka `79619cb` waited up to 5 s on each greeting try back, so the greeting times of runs 48239476936 and 48241766026, +16.9655 s and +6.5201 s, fall on the 5.2 s grid of those tries and not on the time switch1 could answer. The [Networka lab test guide](https://narrowin.github.io/networka/lab-tests/#what-the-run-measures) gives these limits; the test is a reboot with carrier loss at those two moments, not the carrier timing of a switch on hardware. switch-reboot keeps carrier, as a CHR does, and a power loss takes carrier down without a shutdown. The limits are those of switch-reboot.

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48239476936](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48239476936), artifact `lab-small`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `79619cb` and lab commit `56442a8`. The test ran once, and its replay gave the run's exit code.

| Test | Verdict | Measured from report.md, limit 4 s |
| --- | --- | --- |
| [switch-reboot-cables-down](runs/gh-48239476936-726rc1-cables-down/switch-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 was MLAG secondary. switch1 stopped answering at +0.0580843 s, and its four cables were down at both ends by +0.123167 s. It answered again at +16.9655 s, and the cables were up by +17.0345 s. No stream lost a ping. Full lab state pass at +23.0219 s against 60 s. |

This run rebooted the MLAG secondary, so it says nothing about the 1.6 to 2.2 s through the primary from the ports-down CHR runs in MikroTik forum topic 274744. The [Medium primary reboot with the cables down](../medium/README.md#routeros-726rc1-primary-reboot-with-the-cables-down) rebooted the primary and did not reproduce those outages either.

## RouterOS 7.26rc1 reboots with 0 s around switch1

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48241766026](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48241766026), artifact `lab-small`, with only the two reboot tests. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `79619cb` and lab commit `6fba145`, which gives the two streams around switch1 a 0 s limit. Each test ran once, and each replay gave the run's exit code. switch1 was MLAG primary in both. The links open the generated reports.

| Test | Verdict | Measured from report.md |
| --- | --- | --- |
| [switch-reboot](runs/gh-48241766026-726rc1-around-zero/switch-reboot/report.md) | FAIL | Path check pass, 39 of 39 delivered pings at every point. Reboot switch1: host1 to host3 (through switch1, limit 4 s) 13.824 to 14.032 s, 136 lost; host1 to host2 (around, limit 0 s) 13.624 to 13.832 s, 134 lost; host2 to host3 (around, limit 0 s) at least 6.59423 s, 66 lost. The report also says "Not valid: host2-to-host3 sent a ping at least every 450 ms". Full lab state pass at +19.9752 s against 60 s. |
| [switch-reboot-cables-down](runs/gh-48241766026-726rc1-around-zero/switch-reboot-cables-down/report.md) | FAIL | Path check pass, 39 of 39 delivered pings at every point. switch1 stopped answering at +0.050942 s, and its four cables were down at both ends by +0.095816 s. It answered again at +6.5201 s, and the cables were up by +6.56811 s. host1 to host3 (through switch1, limit 4 s) 0.313036 to 0.520031 s, 4 lost; host1 to host2 (around, limit 0 s) 0.313036 to 0.520996 s, 4 lost; host2 to host3 (around, limit 0 s) 0.313036 to 0.520032 s, 4 lost. Full lab state pass at +18.4774 s against 60 s. |

With carrier kept, host1 to host2, around switch1, stopped for about as long as host1 to host3 through it, both longer than in run 48236823843. host2 to host3, around switch1, measured at least 6.59423 s with 66 lost, and the report flags that measurement as not valid. With the cables down, all three streams lost 4 pings, and the two around switch1 fail their 0 s limit.

## RouterOS 7.26rc1 reboots with one-second greeting tries

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48244516862](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48244516862), artifact `lab-small`, with only the two reboot tests. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `fb43864`, which waits up to 1 s on each greeting try back, and lab commit `8b5bfee`. Each test ran once, and each replay gave the run's exit code. switch1 was MLAG primary in both. The links open the generated reports.

| Test | Verdict | Measured from report.md |
| --- | --- | --- |
| [switch-reboot](runs/gh-48244516862-726rc1-greeting-tries/switch-reboot/report.md) | FAIL | Path check pass, 38 of 38 delivered pings at every point. Reboot switch1: host1 to host3 (through switch1, limit 4 s) 5.808 to 6.01602 s, 59 lost; host1 to host2 (around, limit 0 s) 5.80817 to 6.01602 s, 58 lost; host2 to host3 (around, limit 0 s) 5.80808 to 6.01604 s, 58 lost. Full lab state pass at +20.974 s against 60 s. |
| [switch-reboot-cables-down](runs/gh-48244516862-726rc1-greeting-tries/switch-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 stopped answering at +0.0539841 s, and its four cables were down at both ends by +0.122735 s. It answered again at +8.33281 s, and the cables were up by +8.40368 s. No stream lost a ping. Full lab state pass at +20.3071 s against 60 s. |

The 13.824 to 14.032 s outage of run 48241766026 did not repeat: with carrier kept, all three streams stopped for 5.8 to 6.0 s, as in run 48236823843, and all three fail their limits. With the cables down, no stream lost a ping, where run 48241766026 lost 4 pings on each.

## RouterOS 7.26rc1 reboot with overlapping greeting connections

Networka `32d6cb1` and later open a new connection every 0.2 s on the way back, hold each up to 5 s and bring the cables up at the first greeting on any of them. The report gives when the connection that got the greeting was made and when the greeting came; from Networka `2b8fbff` it also gives when that connection was opened. Run 48247015823 used `32d6cb1` and lab commit `6cad572`, run 48248086728 used `2b8fbff` and lab commit `d963678`. Both ran on 9 December 2026 on GitHub-hosted runners, Lab calibration workflow runs [48247015823](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48247015823) and [48248086728](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48248086728), artifact `lab-small`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb` and the default `mlag-lacp-fallback=yes`. The test ran once in each, and each replay gave the run's exit code. switch1 was MLAG primary in both.

| Run | Verdict | Measured from report.md |
| --- | --- | --- |
| [48247015823](runs/gh-48247015823-726rc1-greeting-connections/switch-reboot-cables-down/report.md) | FAIL | Path check pass, 38 of 38 delivered pings at every point. switch1 stopped answering at +0.0438498 s, and its four cables were down at both ends by +0.100523 s. The connection that got the greeting was made at +6.74719 s and got it at +6.75547 s, 0.0082768 s later; the cables were up by +6.81116 s. host1 to host2 (around, limit 0 s) 0.207993 to 0.41602 s, 3 lost; host2 to host3 (around, limit 0 s) no lost ping; host1 to host3 (through, limit 4 s) 0.208006 to 0.416028 s, 4 lost. Full lab state pass at +18.7403 s against 60 s. |
| [48248086728](runs/gh-48248086728-726rc1-greeting-opened/switch-reboot-cables-down/report.md) | FAIL | Path check pass, 38 of 38 delivered pings at every point. switch1 stopped answering at +0.0553353 s, and its four cables were down at both ends by +0.127666 s. The connection that got the greeting was opened at +15.9504 s, made at +16.9634 s and got it at +16.9738 s, 0.0104145 s after it was made; the cables were up by +17.0438 s. host1 to host2 (around, limit 0 s) no lost ping; host2 to host3 (around, limit 0 s) 0.20701 to 0.415994 s, 3 lost; host1 to host3 (through, limit 4 s) 0.207996 to 0.415999 s, 3 lost. Full lab state pass at +23.0276 s against 60 s. |

The greeting came 8 and 10 ms after its connection was made, and the cables were up 56 and 70 ms after the first greeting Networka received. In run 48248086728 the connection that got the greeting was made 1.01 s after it was opened; whether switch1 had not yet answered the first SYN or the host delayed it (for example by ARP) was not checked. The management address of a `mikrotik_chr` node is RouterOS's own `ether1` on a bridge in the container, so no process in front of RouterOS made the connection. The runs therefore do not show when RouterOS could first have answered; they also save only the connection that got the greeting.
switch1 logged its MLAG peer port, ether2, `link up` 0.71 s after the cables came up in run 48247015823; in run 48248086728 that line came in one batch with `lo` and `mgmt`. The MLAG watch's first successful read of switch1 started 0.07 s and 0.28 s before the reboot step saw the greeting; the report times only the start of a sample, so it does not show when the watch got its greeting.
The two runs lost pings at different moments, given here on each report's timeline. In run 48247015823 host1 to host2 and host1 to host3 lost 3 pings from about 23.39 s, after switch1 logged its host bonds up at 23.135 to 23.143 s and before both switches reported MLAG connected at 23.775 and 23.976 s; host1 to host3 lost 1 more ping at 25.471 s. In run 48248086728 host2 to host3 and host1 to host3 lost 3 pings from about 8.316 s, after the reboot dispatch at 8.072 s and the cables down. Each run fails one stream around switch1 against its 0 s limit, where run 48244516862 lost no ping.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/small NAME=small-mlag CONFIG=tests/small/lab/devices.yml
```

The cable test is `TEST=bond-member-loss`, the reboot of switch1 in its current MLAG role is `TEST=switch-reboot`, and the same reboot with switch1's cables down is `TEST=switch-reboot-cables-down`. The three test files give the per-stream limits and their reasons. [Cable test](tests/bond-member-loss.yaml), [Reboot test](tests/switch-reboot.yaml), [Reboot test with the cables down](tests/switch-reboot-cables-down.yaml)

## Additional Small tests

Cable delay and sustained one-way loss use the same topology. The MAC-move lab adds a MAC-move host on an active-backup bond and runs eleven tests.

[Cable delay](tests/cable-delay.yaml), [Sustained cable loss](tests/cable-packet-loss.yaml), [Small with a MAC-move host](../small-mac-move/README.md)
