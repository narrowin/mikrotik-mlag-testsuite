# Two-pair MLAG lab

Four MikroTik CHR switches form two MLAG pairs. Pair A is `switch-a1` and `switch-a2`, pair B is `switch-b1` and `switch-b2`, and each pair has its own peer link (`ether2`).
Switch-a1 and switch-b1 are configured as MLAG primary (`mlag-priority=10`), switch-a2 and switch-b2 as MLAG secondary (`mlag-priority=20`).
One inter-pair bond, `inter-pair`, joins the pairs: switch-a1 to switch-b1 and switch-a2 to switch-b2, each on `ether3` (mlag-id 11 on pair A, 21 on pair B).
`host1` has an LACP bond to pair B and `host2` to pair A, so every host stream crosses both pairs.
Every bridge runs with spanning tree off and the inter-pair bond with `lacp-strict=no`, both set in the startup config [switch.rsc](lab/switch.rsc).
The bridge settings, the host bond hash (`layer2+3`), the host MACs and addresses and the permanent neighbour entries follow the old two-pair suite, so the streams between the two host bonds use the cables to the MLAG primaries.
A collector node, `syslog`, receives the log of all four switches.
The [two-pair strict lab](../two-pair-strict/README.md) is the same lab with `lacp-strict=yes`.
To run a test, go to [Commands](#commands) and [Tests and their limits](#tests-and-their-limits).

The [29 December 2026 calibration on RouterOS 7.26rc4 with Networka 0.10.1](../../docs/tests/2026-12-29-mlag-calibration.md#pair-a-reboots) compares pair A reboots with carrier up and down and [silent inter-pair bond members](../../docs/tests/2026-12-29-mlag-calibration.md#silent-bond-members).

The four pair A reboot tests also record [flood delivery](https://narrowin.github.io/networka/lab-tests/). Compare sequence numbers at the receiver and the sender to distinguish duplicate delivery from a frame returning to its sender. The timing records let you compare each observation with the reboot and MLAG state changes.

## Secondary reboot with cables down

The [7.26rc4 comparison](../../docs/tests/2026-12-29-mlag-rejoin.md) found a second interruption after the cables returned. Strict LACP and a minimum of one on the inter-pair bond prevented the multi-second interruption in these runs. Flooded traffic still returned to the sender.

[Reboot switch-a2](tests/reboot-a-secondary-cables-down.yaml) checks the three ping streams against the same 5 s limit throughout the reboot. Networka also checks for unanswered pings sent from the time both ends of all three data cables are confirmed up. This local zero-loss check can catch an interruption shorter than 5 s. A cable being up does not establish that LACP has finished negotiating.

Compare [strict LACP on the host-facing switch bonds](../two-pair-host-strict-min-links-1/README.md), [on the inter-pair bond](../two-pair-strict-min-links-1/README.md) and [on both](../two-pair-all-strict-min-links-1/README.md). Each uses `min-links=1` on the bonds with strict LACP. The [Linux receive diagnostic](../two-pair-host-rx-all/README.md) keeps the default switch settings and changes only which frames host2 accepts.

## GitHub measurements on 29 December 2026

The [comparison](../../docs/tests/2026-12-29-mlag-vrrp-freeze.md#two-pair) used RouterOS 7.26rc4 and [Networka 1832e2ce](https://github.com/narrowin/networka/commit/1832e2ceacf651051434c65613dd28d752c0ea56). The affected streams allow up to 5 s for the pause and 4 s for a silent member, with the same limits on return. The independent stream allows zero loss. Each verdict links to the report from a fresh deployment.

| Test | Runs | Verdicts and reports |
| --- | --- | --- |
| [freeze-a-primary](tests/freeze-a-primary.yaml) | 3 | [FAIL 52521722450](runs/gh-52521722450-726rc4/freeze-a-primary/report.md) · [FAIL 52522713183](runs/gh-52522713183-726rc4/freeze-a-primary/report.md) · [FAIL 52522734356](runs/gh-52522734356-726rc4/freeze-a-primary/report.md) |
| [inter-pair-member-two-way-loss](tests/inter-pair-member-two-way-loss.yaml) | 3 | [FAIL 52521731633](runs/gh-52521731633-726rc4/inter-pair-member-two-way-loss/report.md) · [FAIL 52522713183](runs/gh-52522713183-726rc4/inter-pair-member-two-way-loss/report.md) · [FAIL 52522734356](runs/gh-52522734356-726rc4/inter-pair-member-two-way-loss/report.md) |

## Live runs

Run on 28 November 2026 with RouterOS 7.26beta7 in our CHR image `ghcr.io/narrowin/vrnetlab_mikrotik_routeros@sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10` and Networka 0.5.2+chr.5. Each listed test ran once. Every replay produced byte-identical `result.json` and `report.md`. The links open the generated reports, and [image-proof.json](runs/live-20261128-image-dbd8a548/image-proof.json) records the image of every node; full evidence stays in `test-results/live-20261128-image-dbd8a548/two-pair/`.

- [PASS — baseline](runs/live-20261128-image-dbd8a548/baseline/report.md)
- [PASS — inter-pair-member-flap](runs/live-20261128-image-dbd8a548/inter-pair-member-flap/report.md)
- [FAIL — reboot-a-primary](runs/live-20261128-image-dbd8a548/reboot-a-primary/report.md)
- [PASS — reboot-a-secondary](runs/live-20261128-image-dbd8a548/reboot-a-secondary/report.md)
- [FAIL — reboot-b-primary](runs/live-20261128-image-dbd8a548/reboot-b-primary/report.md)
- [PASS — reboot-b-secondary](runs/live-20261128-image-dbd8a548/reboot-b-secondary/report.md)

## RouterOS 7.26beta8 and 7.26rc1 reboots

On 8 December 2026 the four reboot tests ran three times for each combination of RouterOS 7.26beta8 or 7.26rc1 and the bridge setting `mlag-lacp-fallback=yes` (the default of both releases) or `no`. The runs check whether the long outage at an MLAG primary reboot, measured on 7.26beta7 above, is still there and whether the setting changes it. Each run started a fresh lab from the official `mikrotik/chr` image on a GitHub-hosted runner, at commit `d8acb63` of this repository, and rebooted each of the four switches once, while one ping every 100 ms ran in each direction between the two hosts. The limit is 5 s of outage per reboot.

| RouterOS | `mlag-lacp-fallback` | MLAG primary reboots | Longest outage per reboot, smallest to largest | Lost pings per reboot, smallest to largest | MLAG secondary reboots | Longest outage per reboot |
| --- | --- | --- | --- | --- | --- | --- |
| 7.26beta8 | yes | 6 | 7.70 to 9.26 s | 73 to 88 | 6 | no lost ping |
| 7.26beta8 | no | 6 | 8.11 to 17.58 s | 77 to 168 | 6 | no lost ping |
| 7.26rc1 | yes | 6 | 6.76 to 14.77 s | 128 to 165 | 6 | no lost ping |
| 7.26rc1 | no | 6 | 7.38 to 19.24 s | 127 to 184 | 6 | no lost ping |

All 24 MLAG primary reboots stopped traffic for longer than the 5 s limit, on both versions and with either setting, and no MLAG secondary reboot lost a ping. A reboot can stop traffic more than once, so the lost pings show its whole cost: at one ping every 100 ms, an MLAG primary reboot lost 7 to 9 s of traffic on 7.26beta8, apart from one reboot with `no` that lost 17 s, and 13 to 18 s on 7.26rc1 with either setting. On 7.26rc1 with `mlag-lacp-fallback=no`, three reboots had one outage of 14.35 to 19.24 s; the other three had two, of 7.38 to 7.60 s and then 5.93 to 6.03 s, and lost 127 or 128 pings each.

A report gives an outage as a range about 0.2 s wide; the numbers here are the upper end of that range, for the direction with the longer outage. Lost pings are the sum of the lost pings the report lists for the test, for the direction that lost more. In the list, a report without a number lost no ping.

- 7.26beta8, `mlag-lacp-fallback=yes`, [run 48104368930](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104368930): [reboot-a-primary](runs/gh-48104368930-726beta8-fallback-yes/reboot-a-primary/report.md) 9.15 s, [reboot-b-primary](runs/gh-48104368930-726beta8-fallback-yes/reboot-b-primary/report.md) 9.26 s, [reboot-a-secondary](runs/gh-48104368930-726beta8-fallback-yes/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104368930-726beta8-fallback-yes/reboot-b-secondary/report.md)
- 7.26beta8, `mlag-lacp-fallback=yes`, [run 48104562422](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104562422): [reboot-a-primary](runs/gh-48104562422-726beta8-fallback-yes/reboot-a-primary/report.md) 8.32 s, [reboot-b-primary](runs/gh-48104562422-726beta8-fallback-yes/reboot-b-primary/report.md) 8.11 s, [reboot-a-secondary](runs/gh-48104562422-726beta8-fallback-yes/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104562422-726beta8-fallback-yes/reboot-b-secondary/report.md)
- 7.26beta8, `mlag-lacp-fallback=yes`, [run 48104752211](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104752211): [reboot-a-primary](runs/gh-48104752211-726beta8-fallback-yes/reboot-a-primary/report.md) 7.70 s, [reboot-b-primary](runs/gh-48104752211-726beta8-fallback-yes/reboot-b-primary/report.md) 8.74 s, [reboot-a-secondary](runs/gh-48104752211-726beta8-fallback-yes/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104752211-726beta8-fallback-yes/reboot-b-secondary/report.md)
- 7.26beta8, `mlag-lacp-fallback=no`, [run 48104375131](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104375131): [reboot-a-primary](runs/gh-48104375131-726beta8-fallback-no/reboot-a-primary/report.md) 8.22 s, [reboot-b-primary](runs/gh-48104375131-726beta8-fallback-no/reboot-b-primary/report.md) 8.42 s, [reboot-a-secondary](runs/gh-48104375131-726beta8-fallback-no/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104375131-726beta8-fallback-no/reboot-b-secondary/report.md)
- 7.26beta8, `mlag-lacp-fallback=no`, [run 48104570355](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104570355): [reboot-a-primary](runs/gh-48104570355-726beta8-fallback-no/reboot-a-primary/report.md) 8.74 s, [reboot-b-primary](runs/gh-48104570355-726beta8-fallback-no/reboot-b-primary/report.md) 8.84 s, [reboot-a-secondary](runs/gh-48104570355-726beta8-fallback-no/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104570355-726beta8-fallback-no/reboot-b-secondary/report.md)
- 7.26beta8, `mlag-lacp-fallback=no`, [run 48104759719](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104759719): [reboot-a-primary](runs/gh-48104759719-726beta8-fallback-no/reboot-a-primary/report.md) 8.11 s, [reboot-b-primary](runs/gh-48104759719-726beta8-fallback-no/reboot-b-primary/report.md) 17.58 s, [reboot-a-secondary](runs/gh-48104759719-726beta8-fallback-no/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104759719-726beta8-fallback-no/reboot-b-secondary/report.md)
- 7.26rc1, `mlag-lacp-fallback=yes`, [run 48104429699](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104429699): [reboot-a-primary](runs/gh-48104429699-726rc1-fallback-yes/reboot-a-primary/report.md) 14.77 s, [reboot-b-primary](runs/gh-48104429699-726rc1-fallback-yes/reboot-b-primary/report.md) 13.73 s, [reboot-a-secondary](runs/gh-48104429699-726rc1-fallback-yes/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104429699-726rc1-fallback-yes/reboot-b-secondary/report.md)
- 7.26rc1, `mlag-lacp-fallback=yes`, [run 48104623497](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104623497): [reboot-a-primary](runs/gh-48104623497-726rc1-fallback-yes/reboot-a-primary/report.md) 14.32 s, [reboot-b-primary](runs/gh-48104623497-726rc1-fallback-yes/reboot-b-primary/report.md) 14.14 s, [reboot-a-secondary](runs/gh-48104623497-726rc1-fallback-yes/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104623497-726rc1-fallback-yes/reboot-b-secondary/report.md)
- 7.26rc1, `mlag-lacp-fallback=yes`, [run 48104806635](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104806635): [reboot-a-primary](runs/gh-48104806635-726rc1-fallback-yes/reboot-a-primary/report.md) 6.76 s, [reboot-b-primary](runs/gh-48104806635-726rc1-fallback-yes/reboot-b-primary/report.md) 14.07 s, [reboot-a-secondary](runs/gh-48104806635-726rc1-fallback-yes/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104806635-726rc1-fallback-yes/reboot-b-secondary/report.md)
- 7.26rc1, `mlag-lacp-fallback=no`, [run 48104437628](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104437628): [reboot-a-primary](runs/gh-48104437628-726rc1-fallback-no/reboot-a-primary/report.md) 7.59 s, [reboot-b-primary](runs/gh-48104437628-726rc1-fallback-no/reboot-b-primary/report.md) 7.60 s, [reboot-a-secondary](runs/gh-48104437628-726rc1-fallback-no/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104437628-726rc1-fallback-no/reboot-b-secondary/report.md)
- 7.26rc1, `mlag-lacp-fallback=no`, [run 48104632469](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104632469): [reboot-a-primary](runs/gh-48104632469-726rc1-fallback-no/reboot-a-primary/report.md) 14.35 s, [reboot-b-primary](runs/gh-48104632469-726rc1-fallback-no/reboot-b-primary/report.md) 17.99 s, [reboot-a-secondary](runs/gh-48104632469-726rc1-fallback-no/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104632469-726rc1-fallback-no/reboot-b-secondary/report.md)
- 7.26rc1, `mlag-lacp-fallback=no`, [run 48104815250](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104815250): [reboot-a-primary](runs/gh-48104815250-726rc1-fallback-no/reboot-a-primary/report.md) 19.24 s, [reboot-b-primary](runs/gh-48104815250-726rc1-fallback-no/reboot-b-primary/report.md) 7.38 s, [reboot-a-secondary](runs/gh-48104815250-726rc1-fallback-no/reboot-a-secondary/report.md), [reboot-b-secondary](runs/gh-48104815250-726rc1-fallback-no/reboot-b-secondary/report.md)

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/two-pair NAME=two-pair CONFIG=tests/two-pair/lab/devices.yml
```

## Streams and state

[lab.yaml](lab/lab.yaml) defines three streams, one ping every 100 ms each. Host1 to host2 and host2 to host1 cross switch-b1 and switch-a1.
Since 26 December 2026 a third stream leaves host1 from its second interface `via-secondaries`, whose MAC and address put it on the cables of switch-b2 and switch-a2 in both directions.
Together they use all four host cables and both inter-pair cables. The path check in the first step of the baseline, reboot and power loss tests proves it; the member flap has no step before its fault and no path check.
Runs before 26 December 2026 have only the first two streams.
Before and after every test, and after a reboot before the hold, it checks MLAG connected with the configured roles, spanning tree off, `lacp-strict=no` on the inter-pair bond, both inter-pair bond members synchronized, collecting and distributing at all four ends, and both bond members of each host eligible.

## Tests and their limits

The limits, holds and expectations come from the old suite's case catalogue for the `two-pair-stp-off-*` cases ([`src/mlag_lab/intent/two-pair.yaml`](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/95c7482/src/mlag_lab/intent/two-pair.yaml)) and from the Small tests of the same kind.

| Test | What it does | Limit per host stream | Source of limit and holds |
| --- | --- | --- | --- |
| [baseline](tests/baseline.yaml) | 4 s of traffic with a path check, then host bond and bridge port checks on all four switches | 0 s | `two-pair-stp-off-baseline`; hold from the [MAC-move lab baseline](../small-mac-move/tests/baseline.yaml) |
| [reboot-a-primary](tests/reboot-a-primary.yaml), [reboot-a-secondary](tests/reboot-a-secondary.yaml), [reboot-b-primary](tests/reboot-b-primary.yaml), [reboot-b-secondary](tests/reboot-b-secondary.yaml) | Reboot one switch, wait up to 60 s for the lab state, hold 16 s, then 3 s recovery. The two pair A tests also send a flood probe from host2, which must reach host1 once and never return to host2. | 5 s | `two-pair-stp-off-reboot-*`; recovery wait from the [MAC-move lab primary reboot](../small-mac-move/tests/primary-reboot.yaml) |
| [reboot-a-primary-cables-down](tests/reboot-a-primary-cables-down.yaml), [reboot-a-secondary-cables-down](tests/reboot-a-secondary-cables-down.yaml) | Repeat the pair A reboots with the same path and flood checks. Drop carrier on every data cable at guest reset and restore each cable as its port starts. | 5 s over the reboot, also 0 s after all cables return for the secondary | [Check for a second interruption](#secondary-reboot-with-cables-down) even if the longest one met the 5 s limit |
| [power-loss-a-primary](tests/power-loss-a-primary.yaml), [power-loss-a-secondary](tests/power-loss-a-secondary.yaml), [power-loss-b-primary](tests/power-loss-b-primary.yaml), [power-loss-b-secondary](tests/power-loss-b-secondary.yaml) | Stop one switch with containerlab, so its neighbours lose carrier, and keep it off for 20 s. Start it again and prove a fresh boot and recovered lab state. | 5 s at power off and again at power on | [Reboot and power loss ADR](../../docs/adr/0015-reboot-and-power-loss-are-separate-tests-and-a-reboot-is-a-real-routeros-reboot.md) |
| [inter-pair-member-one-way-loss](tests/inter-pair-member-one-way-loss.yaml), [inter-pair-member-two-way-loss](tests/inter-pair-member-two-way-loss.yaml) | Keep carrier up and drop every frame from switch-a1 to switch-b1 or in both directions for 25 s. Check the surviving bond member and MLAG state, then clear the impairment and check the original paths again. | 4 s during loss and 4 s on return | One fast LACP timeout and one message interval, as in [Small](../small/tests/cable-packet-loss.yaml) |
| [freeze-a-primary](tests/freeze-a-primary.yaml) | Pause switch-a1 for 20 s with carrier up, resume it and verify both directions on the original paths | 5 s during the pause and 5 s on return for the two affected streams, zero for the independent stream | [Forum post 63](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/63) gives the hold. The power loss test supplies the availability limits. |
| [inter-pair-member-flap](tests/inter-pair-member-flap.yaml) | Cable switch-a1 `ether3` to switch-b1 `ether3` down 8 s and back 8 s, then 3 s recovery, sampling the host entries of both hosts on all four switches | 3 s | `two-pair-stp-off-interpair-member-flap`; 0.35 s sampling from the [MAC-move lab member flap](../small-mac-move/tests/member-flap-repeat.yaml) |

The limits in the table hold for a stream that crosses the faulted switch or cable. The `via-secondaries` stream has 0 s when the fault is on switch-a1, switch-b1 or the cable between them. The other two streams keep the table's limit in every reboot and power loss test.

A reboot test judges the withdrawal and the return of the switch as one step, so its limit applies to the longest stop of either.

## Comparison with the old suite

Old values are quoted from the results index at commit `3af4cd8`: the per-run rows of `results/index/phases.jsonl` and the fault rows of `results/index/faults.tsv`, Medium lab, STP off, cases `two-pair-stp-off-*`.
`d1` and `d2` are `2026-11-24-forwarding-checks/debian-two-pair-stp-off-suite/01-*` and `02-*`, `f1` is `2026-11-24-forwarding-checks/debian-two-pair-stp-off-flap-once/01-*`, `t1` is `2026-11-24-two-pair/stp-off/01-*`, and `g1` is `2026-11-24-two-pair/invalid-priority-gate-stp-off/01-*`.
Old stops are the worst graded stream per phase. The old suite graded a reboot's withdrawal and return as two phases; here one step covers both.

| Test | Old verdict and loss | New verdict and loss | Reason for the difference |
| --- | --- | --- | --- |
| baseline | d1, d2, t1 pass, no loss. g1 error: the bridge priority gate withheld the fault. | PASS, no loss | Same |
| inter-pair-member-flap | f1 pass, down 0.212446 to 0.417557 s, back 0.104846 to 0.310466 s. d1 pass, down 0.102805 to 0.308185 s, back 0.104577 to 0.309174 s. d2 pass, down 0.316025 to 0.527068 s, back 0.206342 to 0.411297 s. | PASS. Down: host1 to host2 0 to 0.202643 s (1 lost), host2 to host1 0.103072 to 0.309124 s (2 lost). Back: host1 to host2 1.45541 to 1.66019 s (15 lost), host2 to host1 1.35402 to 1.56082 s (14 lost) | Same verdict; the stop at member down is within the old 0.1 to 0.5 s, and the stop at member back is longer than the old 0.1 to 0.4 s. See the flap section below. |
| reboot-a-primary | faults.tsv: loss over the limit in Pair A primary down, 3 of 3 runs, 19.668 to 23.344 s | FAIL, 16.2435 to 16.4562 s | Same finding, below the old range. |
| reboot-a-secondary | d1, d2 pass, no loss in either phase. t1 did not reach evaluation. | PASS, 0 lost | Same |
| reboot-b-primary | faults.tsv: loss over the limit in Pair B primary down, 2 of 2 runs, 20.664 to 22.177 s | FAIL, 16.5525 to 16.8001 s | Same finding, below the old range. |
| reboot-b-secondary | d1, d2 pass, no loss in either phase | PASS, 0 lost | Same |

Primary reboots: the other pair keeps sending into the rebooting switch, as in the old suite. [Finding 2](../../docs/findings/mlag-bond-without-lacp-partner-keeps-forwarding.md#finding-2-two-mlag-pairs-keep-sending-into-a-rebooting-switch)
The stop ends within about 0.2 s of its peer logging `"bridge" peer link down`.
In one run each, both stops are below the old ranges.

### Inter-pair member flap

Before the bypass cable was removed ([ADR 0018](../../docs/adr/0018-labs-have-no-bypass-cable-between-hosts.md)), the flap stopped the host streams for the whole 8 s down hold in every recorded run, and the cause was not found.
The runs without the bypass cable pass: the Networka 0.5.2 run of 27 November 2026 and the live run listed above, where member down stopped the host streams for at most 0.31 s against the 3 s limit.
Whether the bypass cable caused the 8 s stop is not proven, because no run tested that alone.
The diagnosis of the 8 s stop stays in the evidence under `test-results/medium-two-pair/`.
