# Small MLAG lab

The lab is two MikroTik CHR switches, `switch1` and `switch2`, joined by a peer link and running MLAG with spanning tree off.
Three Linux hosts, `host1` to `host3`, each have one cable to each switch, bonded with LACP.
A collector node, `syslog`, receives the log of both switches.
To run a test, go to [Commands](#commands). The sections before it record the measured runs.

The [29 December 2026 calibration on RouterOS 7.26rc4 with Networka 0.10.1](../../docs/tests/2026-12-29-mlag-calibration.md#silent-bond-members) compares the two directions of cable loss and the effect of permanent neighbour entries.

## Live runs

Run on 28 November 2026 with RouterOS 7.26beta7 in our CHR image `ghcr.io/narrowin/vrnetlab_mikrotik_routeros@sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10` and Networka 0.5.2+chr.5, in five fresh-deploy rounds; each round ran all four tests once. Every replay produced byte-identical `result.json` and `report.md`. The links open the generated reports, and `image-proof.json` in each run folder records the image of every node; full evidence stays in `test-results/live-20261128-image-dbd8a548/small/` and in `test-results/live-20261128-image-dbd8a548-r2/small/` to `-r5/small/`. The [results table](../../README.md#results) shows round 1, because a summary cell takes one run per test.

| Test | Round 1 | Round 2 | Round 3 | Round 4 | Round 5 |
| --- | --- | --- | --- | --- | --- |
| bond-member-loss | [PASS](runs/live-20261128-image-dbd8a548/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r2/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r3/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r4/bond-member-loss/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r5/bond-member-loss/report.md) |
| cable-delay | [PASS](runs/live-20261128-image-dbd8a548/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r2/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r3/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r4/cable-delay/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r5/cable-delay/report.md) |
| cable-packet-loss | [ERROR](runs/live-20261128-image-dbd8a548/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r2/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r3/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r4/cable-packet-loss/report.md) | [ERROR](runs/live-20261128-image-dbd8a548-r5/cable-packet-loss/report.md) |
| switch-reboot | [PASS](runs/live-20261128-image-dbd8a548/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r2/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r3/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r4/switch-reboot/report.md) | [PASS](runs/live-20261128-image-dbd8a548-r5/switch-reboot/report.md) |

bond-member-loss passed in all five rounds. On 27 November 2026 with the official `mikrotik/chr` image and Networka 0.5.2 it failed.
cable-packet-loss is ERROR in all five rounds; each report gives its reasons. [Small strict](../small-strict/README.md) runs the same four tests with `lacp-strict=yes min-links=1` on the host bonds and coupled LACP control off on the hosts.

## Stream paths

The base Small lab gives host1 and host2 permanent neighbour entries for each other on `bond0`. This lets the sender keep pinging during prolonged one-way loss without waiting for ARP. Other host pairs and other labs retain their existing address resolution.

[lab.yaml](lab/lab.yaml) defines four streams, one ping every 100 ms each: host1 to host2, host2 to host3, host1 to host3, and since 26 December 2026 host2 to host3 from host2's second interface `via-switch1`.
Each host cable `eth1` goes to switch1 and `eth2` to switch2.
The Linux layer2 hash of the fixed host MACs puts host1 to host2 and host2 to host3 on the `eth2` cables to switch2, and host1 to host3 on the `eth1` cables to switch1.
The MAC of `via-switch1` puts its stream on the `eth1` cables too, so all six host cables carry a stream in both directions. Runs before 26 December 2026 have only the first three streams and left host2's cable to switch1 without one.
Both reboot tests check these paths with a path check in their Baseline step before they reboot switch1: every delivered ping of host1 to host3 must cross `host1:eth1` and `host3:eth1`, every ping of the `via-switch1` stream `host2:eth1` and `host3:eth1`, and every ping of the other two streams the `eth2` cables at both hosts. A path check proves presence at its points, not absence elsewhere; with these cables, the two `eth2` streams do not cross switch1, so the reboot measures two streams through switch1 and two around it. Since 9 December 2026 the two streams around switch1 have a 0 s limit, as MLAG must keep them delivering.
`mlag-priority` 10 on switch1 and 20 on switch2 make switch1 the MLAG primary in every deploy, and the lab file checks both roles before a test starts.
Before lab commit `5cf5db61` the lab set no `mlag-priority`, so switch1's MLAG role differed per deploy and decided the verdict of `switch-reboot` on 7.26rc4, see [the full rerun](../releases/7.26rc4-rerun-20261226/README.md#3-the-mlag-role-decides-the-small-reboot-tests).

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

Since 9 December 2026, with Networka `bc12f03`, the cables of this test follow the switch's QEMU guest: they stay up while RouterOS shuts down, go down when the guest resets and each comes back when the booted RouterOS starts that port. On hardware (MikroTik forum topic 274744, post #76) the outages start at the surviving peer's reboot notice, with the rebooting primary's ports still up, and the earlier timing took the cables down before that. Every run of this test in this README used the earlier timing, which the next paragraph describes: cables down from the first missed SSH greeting until the greeting returned. Their outages describe that timing; the runs with the new timing are under [reboot with the ports dropped as on hardware](#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware).

With the earlier timing, [switch-reboot-cables-down](tests/switch-reboot-cables-down.yaml) rebooted switch1 with its cables down. At the first try without an SSH greeting, right after the reboot command returned (+0.0580843 s in run 48239476936), Networka took every cable of switch1 down at both ends, while RouterOS was still shutting down. It brought them back when the greeting returned. The cables held the ports down until then, so those runs cannot show when RouterOS would have started them. Networka `79619cb` waited up to 5 s on each greeting try back, so the greeting times of runs 48239476936 and 48241766026, +16.9655 s and +6.5201 s, fall on the 5.2 s grid of those tries and not on the time switch1 could answer. With that timing the test was a reboot with carrier loss at those two moments, not the carrier timing of a switch on hardware. switch-reboot keeps carrier, as a CHR does, and a power loss takes carrier down without a shutdown. The limits are those of switch-reboot.

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48239476936](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48239476936), artifact `lab-small`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `79619cb` and lab commit `56442a8`. The test ran once, and its replay gave the run's exit code.

| Test | Verdict | Measured from report.md, limit 4 s |
| --- | --- | --- |
| [switch-reboot-cables-down](runs/gh-48239476936-726rc1-cables-down/switch-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 was MLAG secondary. switch1 stopped answering at +0.0580843 s, and its four cables were down at both ends by +0.123167 s. It answered again at +16.9655 s, and the cables were up by +17.0345 s. No stream lost a ping. Full lab state pass at +23.0219 s against 60 s. |

This run rebooted the MLAG secondary, so it says nothing about the 1.6 to 2.2 s through the primary from the ports-down CHR runs in MikroTik forum topic 274744. The [Medium primary reboot with the cables down](../medium/README.md#routeros-726rc1-primary-reboot-with-the-cables-down) rebooted the primary and did not reproduce those outages either.

## RouterOS 7.26rc1 reboots with 0 s around switch1

The cables-down runs of this section were measured with the earlier timing, cables down from the first missed SSH greeting until the greeting returned; [the runs with the ports dropped as on hardware](#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware) use the timing of Networka `bc12f03`.

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48241766026](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48241766026), artifact `lab-small`, with only the two reboot tests. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `79619cb` and lab commit `6fba145`, which gives the two streams around switch1 a 0 s limit. Each test ran once, and each replay gave the run's exit code. switch1 was MLAG primary in both. The links open the generated reports.

| Test | Verdict | Measured from report.md |
| --- | --- | --- |
| [switch-reboot](runs/gh-48241766026-726rc1-around-zero/switch-reboot/report.md) | FAIL | Path check pass, 39 of 39 delivered pings at every point. Reboot switch1: host1 to host3 (through switch1, limit 4 s) 13.824 to 14.032 s, 136 lost; host1 to host2 (around, limit 0 s) 13.624 to 13.832 s, 134 lost; host2 to host3 (around, limit 0 s) at least 6.59423 s, 66 lost. The report also says "Not valid: host2-to-host3 sent a ping at least every 450 ms". Full lab state pass at +19.9752 s against 60 s. |
| [switch-reboot-cables-down](runs/gh-48241766026-726rc1-around-zero/switch-reboot-cables-down/report.md) | FAIL | Path check pass, 39 of 39 delivered pings at every point. switch1 stopped answering at +0.050942 s, and its four cables were down at both ends by +0.095816 s. It answered again at +6.5201 s, and the cables were up by +6.56811 s. host1 to host3 (through switch1, limit 4 s) 0.313036 to 0.520031 s, 4 lost; host1 to host2 (around, limit 0 s) 0.313036 to 0.520996 s, 4 lost; host2 to host3 (around, limit 0 s) 0.313036 to 0.520032 s, 4 lost. Full lab state pass at +18.4774 s against 60 s. |

With carrier kept, host1 to host2, around switch1, stopped for about as long as host1 to host3 through it, both longer than in run 48236823843. host2 to host3, around switch1, measured at least 6.59423 s with 66 lost, and the report flags that measurement as not valid. With the cables down, all three streams lost 4 pings, and the two around switch1 fail their 0 s limit.

## RouterOS 7.26rc1 reboots with one-second greeting tries

The cables-down runs of this section were measured with the earlier timing, cables down from the first missed SSH greeting until the greeting returned; [the runs with the ports dropped as on hardware](#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware) use the timing of Networka `bc12f03`.

Run on 9 December 2026 on a GitHub-hosted runner, Lab calibration [workflow run 48244516862](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48244516862), artifact `lab-small`, with only the two reboot tests. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `fb43864`, which waits up to 1 s on each greeting try back, and lab commit `8b5bfee`. Each test ran once, and each replay gave the run's exit code. switch1 was MLAG primary in both. The links open the generated reports.

| Test | Verdict | Measured from report.md |
| --- | --- | --- |
| [switch-reboot](runs/gh-48244516862-726rc1-greeting-tries/switch-reboot/report.md) | FAIL | Path check pass, 38 of 38 delivered pings at every point. Reboot switch1: host1 to host3 (through switch1, limit 4 s) 5.808 to 6.01602 s, 59 lost; host1 to host2 (around, limit 0 s) 5.80817 to 6.01602 s, 58 lost; host2 to host3 (around, limit 0 s) 5.80808 to 6.01604 s, 58 lost. Full lab state pass at +20.974 s against 60 s. |
| [switch-reboot-cables-down](runs/gh-48244516862-726rc1-greeting-tries/switch-reboot-cables-down/report.md) | PASS | Path check pass, 38 of 38 delivered pings at every point. switch1 stopped answering at +0.0539841 s, and its four cables were down at both ends by +0.122735 s. It answered again at +8.33281 s, and the cables were up by +8.40368 s. No stream lost a ping. Full lab state pass at +20.3071 s against 60 s. |

The 13.824 to 14.032 s outage of run 48241766026 did not repeat: with carrier kept, all three streams stopped for 5.8 to 6.0 s, as in run 48236823843, and all three fail their limits. With the cables down, no stream lost a ping, where run 48241766026 lost 4 pings on each.

## RouterOS 7.26rc1 reboot with overlapping greeting connections

The cables-down runs of this section were measured with the earlier timing, cables down from the first missed SSH greeting until the greeting returned; [the runs with the ports dropped as on hardware](#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware) use the timing of Networka `bc12f03`.

Networka `32d6cb1` and later open a new connection every 0.2 s on the way back, hold each up to 5 s and bring the cables up at the first greeting on any of them. The report gives when the connection that got the greeting was made and when the greeting came; from Networka `2b8fbff` it also gives when that connection was opened. Run 48247015823 used `32d6cb1` and lab commit `6cad572`, run 48248086728 used `2b8fbff` and lab commit `d963678`. Both ran on 9 December 2026 on GitHub-hosted runners, Lab calibration workflow runs [48247015823](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48247015823) and [48248086728](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48248086728), artifact `lab-small`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb` and the default `mlag-lacp-fallback=yes`. The test ran once in each, and each replay gave the run's exit code. switch1 was MLAG primary in both.

| Run | Verdict | Measured from report.md |
| --- | --- | --- |
| [48247015823](runs/gh-48247015823-726rc1-greeting-connections/switch-reboot-cables-down/report.md) | FAIL | Path check pass, 38 of 38 delivered pings at every point. switch1 stopped answering at +0.0438498 s, and its four cables were down at both ends by +0.100523 s. The connection that got the greeting was made at +6.74719 s and got it at +6.75547 s, 0.0082768 s later; the cables were up by +6.81116 s. host1 to host2 (around, limit 0 s) 0.207993 to 0.41602 s, 3 lost; host2 to host3 (around, limit 0 s) no lost ping; host1 to host3 (through, limit 4 s) 0.208006 to 0.416028 s, 4 lost. Full lab state pass at +18.7403 s against 60 s. |
| [48248086728](runs/gh-48248086728-726rc1-greeting-opened/switch-reboot-cables-down/report.md) | FAIL | Path check pass, 38 of 38 delivered pings at every point. switch1 stopped answering at +0.0553353 s, and its four cables were down at both ends by +0.127666 s. The connection that got the greeting was opened at +15.9504 s, made at +16.9634 s and got it at +16.9738 s, 0.0104145 s after it was made; the cables were up by +17.0438 s. host1 to host2 (around, limit 0 s) no lost ping; host2 to host3 (around, limit 0 s) 0.20701 to 0.415994 s, 3 lost; host1 to host3 (through, limit 4 s) 0.207996 to 0.415999 s, 3 lost. Full lab state pass at +23.0276 s against 60 s. |

The greeting came 8 and 10 ms after its connection was made, and the cables were up 56 and 70 ms after the first greeting Networka received. In run 48248086728 the connection that got the greeting was made 1.01 s after it was opened; whether switch1 had not yet answered the first SYN or the host delayed it (for example by ARP) was not checked. The management address of a `mikrotik_chr` node is RouterOS's own `ether1` on a bridge in the container, so no process in front of RouterOS made the connection. The runs therefore do not show when RouterOS could first have answered; they also save only the connection that got the greeting.
switch1 logged its MLAG peer port, ether2, `link up` 0.71 s after the cables came up in run 48247015823; in run 48248086728 that line came in one batch with `lo` and `mgmt`. The MLAG watch's first successful read of switch1 started 0.07 s and 0.28 s before the reboot step saw the greeting; the report times only the start of a sample, so it does not show when the watch got its greeting.
The two runs lost pings at different moments, given here on each report's timeline. In run 48247015823 host1 to host2 and host1 to host3 lost 3 pings from about 23.39 s, after switch1 logged its host bonds up at 23.135 to 23.143 s and before both switches reported MLAG connected at 23.775 and 23.976 s; host1 to host3 lost 1 more ping at 25.471 s. In run 48248086728 host2 to host3 and host1 to host3 lost 3 pings from about 8.316 s, after the reboot dispatch at 8.072 s and the cables down. Each run fails one stream around switch1 against its 0 s limit, where run 48244516862 lost no ping.

## RouterOS 7.26rc1 reboot with the ports dropped as on hardware

Since Networka `bc12f03`, [switch-reboot-cables-down](tests/switch-reboot-cables-down.yaml) keeps switch1's cables up while RouterOS shuts down, takes them down when QEMU reports the guest's reset and brings each back when the booted RouterOS starts that port. That is the order of a switch on hardware, where the MLAG pair first handles the reboot notice with the ports still up; the earlier timing took the cables down at the first missed SSH greeting, before the pair had handled the notice.

Three runs on 9 December 2026 on GitHub-hosted x86_64 runners, Lab calibration workflow runs [48301044912](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48301044912), [48301073746](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48301073746) and [48301100440](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48301100440), artifact `lab-small`, with only this test. Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, the default `mlag-lacp-fallback=yes`, Networka `bc12f03` and lab commit `27e0e0d`. The test ran once in each, and each replay gave the run's exit code. The lab sets no `mlag-priority`, so switch1's MLAG role varies per deploy.

| Run | switch1's MLAG role | Verdict | Report timeline (s) | Reboot step, from the reboot command (s) | Stream that crosses switch1, limit 4 s | Streams around switch1, limit 0 s | Lost pings later in the step | MLAG connected again |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| [48301044912](runs/gh-48301044912-726rc1-ports-down/switch-reboot-cables-down/report.md) | primary | FAIL | command 8.042, `peer rebooted` 8.075, first lost ping 8.213, reset 8.324, switch2 first not connected 8.863 | reset +0.281856, cables down by +0.382269, ports started +5.05413 to +5.05688, cables up by +5.10067 | host1 to host3 5 lost, 0.416005 to 0.624002 s | host1 to host2 5 lost, 0.415997 to 0.623005 s; host2 to host3 4 lost, 0.308889 to 0.513079 s | none | switch2 23.864, full lab state +22.8763 |
| [48301073746](runs/gh-48301073746-726rc1-ports-down/switch-reboot-cables-down/report.md) | secondary | PASS | command 8.134, `peer rebooted` 8.172, first lost ping 8.317, reset 8.438, switch2 first not connected 8.853 | reset +0.304182, cables down by +0.432536, ports started +6.54567 to +6.5534, cables up by +6.61919 | host1 to host3 4 lost, 0.20843 to 0.416023 s | host1 to host2 none; host2 to host3 none | host1 to host3 1 at 25.581 (0 to 0.208 s) | switch2 23.855, full lab state +18.5048 |
| [48301100440](runs/gh-48301100440-726rc1-ports-down/switch-reboot-cables-down/report.md) | primary | FAIL | command 8.062, `peer rebooted` 8.102, first lost ping 8.218, reset 8.352, switch2 first not connected 8.731 | reset +0.290414, cables down by +0.402495, ports started +5.43349 to +5.44261, cables up by +5.48715 | host1 to host3 6 lost, 0.512363 to 0.720003 s | host1 to host2 3 lost, 0.200307 to 0.407995 s; host2 to host3 3 lost, 0.200341 to 0.407016 s | none | switch2 23.732, full lab state +23.3805 |

The timeline column gives moments on each report's timeline; the reboot step column gives the report's times from the reboot command. Each stream cell gives the lost pings of the whole reboot step and the longest outage. The MLAG state is sampled every 1 s, so the moments for switch2 not connected and connected again are sample times, each up to 1 s after the change.

On hardware (MikroTik forum topic 274744, post #76: two CRS318-16P-2S+ on 7.26rc1, `/system reboot` of the MLAG primary, hosts with `lacp-rate=1sec`) the stream through the primary stopped 0.9 to 1.6 s and the stream through the secondary 1.2 to 1.8 s with `mlag-lacp-fallback=yes`, both from the surviving peer's reboot notice, about 15 s before the primary's ports went down; sometimes a second 0.1 to 0.5 s outage followed when the primary rejoined. The [Medium runs](../medium/README.md#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware) add `mlag-lacp-fallback=no`.

The lab now matches hardware in this:

- **Order, stream that crosses switch1.** In all three runs switch2 logged `peer rebooted` right after the command, and the first lost ping of host1 to host3 came after that line and before the reset, while switch1's cables were still up.
- **Streams around the rebooting MLAG primary.** In the two runs with switch1 as MLAG primary both streams around it lost pings, and the runs are FAIL. In the run with switch1 as MLAG secondary neither lost a ping, and the run is PASS; the hardware result has no reboot of the secondary to compare with.

It does not match in this:

- **Order, streams around switch1.** Only in run 48301044912 did their first lost ping come before the reset. In run 48301100440 both came after the reset and after switch1's cables were down at both ends.
- **Outage length.** With switch1 as MLAG primary the longest outages of host1 to host3 lie between 0.416005 and 0.720003 s, against 0.9 to 1.6 s on hardware, and those of the two streams around switch1 between 0.200307 and 0.623005 s, against 1.2 to 1.8 s.
- **Time with the ports up.** QEMU reported the reset at +0.281856 to +0.304182 s and the cables were down by +0.382269 to +0.432536 s, against about 15 s on hardware.
- **Outage at the rejoin.** None of the three runs shows one; run 48301073746 lost 1 more ping on host1 to host3 after switch2's connected sample.
- **Port start against RouterOS's `link up`.** In the 12 x86 runs of this lab and [Medium](../medium/README.md#routeros-726rc1-reboot-with-the-ports-dropped-as-on-hardware) where switch1 started its ports at +4.92 to +7.80 s, switch1's own first `link up` line came 7.2 to 10.1 s later in 11 runs and 1.0 s later in Medium run 48300832658; in Medium run 48301018565, ports started at +16.938 s, it came 1.0 s later. So the cable may come back before RouterOS brings the port up; in those 11 runs switch1's log also has no line between the reset and 19 to 22 s on the timeline, and this was not examined further.

Likely reason for the shorter outages, not tested: a CHR resets about 0.3 s after the command, so its cables go down while the outages still run, or before those around switch1 begin, and the hosts then drop their bond member to switch1 on carrier loss, as their `carrier yes → no` lines in each report show. On hardware the ports stay up about 15 s, so the outage has to end without carrier loss. The test gives the order of hardware for its cables, not for every stream, and not its outage lengths.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/small NAME=small-mlag CONFIG=tests/small/lab/devices.yml
```

Set `TEST` to one of these names. Each test file gives the per-stream limits and their reasons.

| `TEST` | What it does |
| --- | --- |
| [bond-member-loss](tests/bond-member-loss.yaml) | Takes each cable of host1 down and brings it back. |
| [switch-reboot](tests/switch-reboot.yaml) | Reboots switch1, the MLAG primary, with its cables up. |
| [switch-reboot-cables-down](tests/switch-reboot-cables-down.yaml) | Reboots switch1, the MLAG primary, with its cables following it as the ports of a switch on hardware do. |
| [cable-delay](tests/cable-delay.yaml) | Delays the frames host1 sends to switch2 by 50 ms. |
| [cable-packet-loss](tests/cable-packet-loss.yaml) | Drops every frame host1 sends to switch2 for 25 s while the cable keeps carrier. |
| [cable-packet-loss-towards-host](tests/cable-packet-loss-towards-host.yaml) | Drops every frame from switch2 to host1 for 25 s with carrier up. Only host1 to host2 may stop, for up to 4 s during loss and 4 s during rejoin. All four streams must resume on their original paths. |

[Small with a MAC-move host](../small-mac-move/README.md) replaces host3 with a MAC-move host on an active-backup bond and has eleven tests.
