# Does moving a MAC between MLAG bonds trigger a sync storm?

On RouterOS 7.26rc4, none of the three handoffs produced a sync storm. All nine final GitHub runs passed and replay matched each live verdict. The highest peak was 64 sync frames in ten seconds. Only the VRRP address lost pings, during takeover after power loss. Every independent ping arrived.

These results narrow the earlier observation to the conditions tested. We reproduced a storm with overlapping senders. We have no evidence here that routine MAC moves or VRRP handoffs cause the same storm. The runs cannot establish that simultaneous transmission is required or exclude a rarer timing condition.

## What the suite already covered

The [Small mac-move report](../../tests/releases/7.26rc4-rerun-20261226/small-mac-move/mac-move/report.md) showed an active-backup host moving between ordinary bridge ports. The [Large firewall-loss report](../../tests/releases/7.26rc4-rerun-20261226/large/firewall-loss/report.md) showed a VRRP takeover between sites and the original router taking the address back. Both passed their sync checks. The [Small VRRP backup tests](2026-12-29-vrrp-delayed-arp.md) also exposed a delayed gratuitous ARP during backup recovery. The primary remained available in those tests.

These three GitHub tests check changes between distinct MLAG bonds on one pair. Each deployment starts fresh. The lab limit is 300 EtherType `0x88b5` frames in any ten seconds. Both ends see the same exchange, so the tables use the peak at switch1 only. A passing sync check can coexist with lost pings.

## One host and one IP address

[Medium with a MAC-move host](../../tests/medium-mac-move/README.md) runs [access-move](../../tests/medium-mac-move/tests/access-move.yaml). One active-backup host changes access switches and returns while both LACP uplinks remain up. The switches must learn the host on access1, then access2, then access1 again. The test exercises Ethernet relearning during continuous traffic. It does not migrate a running VM.

Both peers learned each change. In every final run, the selected cable carried all measured requests and replies during the stable windows. After the gratuitous ARP in each direction the old cable carried no further unicast frames addressed to the moving host.

| GitHub run | Report | Peak in 10 s | Pings lost to or from the moving host | Independent pings lost |
| --- | --- | --- | --- | --- |
| [52695892588](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52695892588) | [PASS](../../tests/medium-mac-move/runs/gh-52695892588-726rc4/access-move/report.md) | 56 | 0 | 0 |
| [52695892785](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52695892785) | [PASS](../../tests/medium-mac-move/runs/gh-52695892785-726rc4/access-move/report.md) | 56 | 0 | 0 |
| [52695892842](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52695892842) | [PASS](../../tests/medium-mac-move/runs/gh-52695892842-726rc4/access-move/report.md) | 52 | 0 | 0 |

### Why the first cable check failed

The first version required zero frames with the moving source MAC on the standby cable. The capture counts both directions, including multicast sent back toward the host. All three original reports below recorded FAIL on that check. The host tables, gratuitous ARP, unicast forwarding, pings and sync rate passed.

| GitHub run | Report | Peak in 10 s | Pings lost to or from the moving host | Independent pings lost |
| --- | --- | --- | --- | --- |
| [52694782515](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52694782515) | [FAIL](../../tests/medium-mac-move/runs/gh-52694782515-726rc4/access-move/report.md) | 56 | 0 | 0 |
| [52694782748](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52694782748) | [FAIL](../../tests/medium-mac-move/runs/gh-52694782748-726rc4/access-move/report.md) | 55 | 0 | 0 |
| [52694782806](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52694782806) | [FAIL](../../tests/medium-mac-move/runs/gh-52694782806-726rc4/access-move/report.md) | 56 | 0 | 0 |

The [revised test and runner diagnostic](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/891012c6) kept the cable counts and checked the selected path of each ping. In the revised runs, each standby observation during a stable window matched an IPv6 Router Solicitation ([ICMPv6 type 133](https://www.rfc-editor.org/rfc/rfc4861.html#section-4.1)). The active cable saw a matching multicast frame first. This timing is consistent with forwarding a copy to the standby cable. The counts alone cannot determine direction.

For example, the [runner log](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52695892842/job/163084257421) shows type 133 at 1798612769.586893 on access1 and 1798612769.587479 on access2. Subtracting the [traffic start time](../../tests/medium-mac-move/runs/gh-52695892842-726rc4/access-move/result.json) gives 6.284939 seconds for the second frame, exactly the standby observation in the report. The initial runs did not record protocol summaries, so we cannot identify their individual frames.

## Two senders separated in time

[Small with two independent hosts](../../tests/small-shared-mac-bystanders/README.md) runs [sequential-move](../../tests/small-shared-mac-bystanders/tests/sequential-move.yaml). Host1 sends 96 UDP datagrams, then host2 sends 1,400 from the same MAC and a different IP address. Both use the MLAG secondary. The gap runs from the last frame on the first bond to the first on the second. Both switches must retain the first location through the silent interval and learn the second after the move.

| GitHub run | Report | Peak in 10 s | Sender gap | Datagrams lost | Independent pings lost |
| --- | --- | --- | --- | --- | --- |
| [52693609360](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693609360) | [PASS](../../tests/small-shared-mac-bystanders/runs/gh-52693609360-726rc4/sequential-move/report.md) | 56 | 2.086 s | 0 | 0 |
| [52693701323](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693701323) | [PASS](../../tests/small-shared-mac-bystanders/runs/gh-52693701323-726rc4/sequential-move/report.md) | 56 | 2.076 s | 0 | 0 |
| [52694782839](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52694782839) | [PASS](../../tests/small-shared-mac-bystanders/runs/gh-52694782839-726rc4/sequential-move/report.md) | 52 | 2.059 s | 0 | 0 |

In [the earlier overlapping test](../../tests/small-shared-mac-bystanders/runs/gh-52516724878-726rc4/duplicate-burst-secondary-long-silent/report.md), host1 pinged throughout host2's burst. That run peaked at 11,693 sync frames in ten seconds. Timing, packet type and the number of frames from host1 changed between tests. The comparison cannot establish that overlap is necessary for a storm.

## VRRP takeover and return

[Small RSTP with VRRP](../../tests/small-rstp-vrrp/README.md) runs [primary-failover](../../tests/small-rstp-vrrp/tests/primary-failover.yaml). Powering off the primary rules out a competing sender during takeover. Both peers must learn the virtual MAC on the backup bond and then on the primary bond after its return. The test permits a four-second interruption to the virtual address at each transition. The two independent streams must lose no pings. The measurements cannot exclude brief overlap when the primary returns.

| GitHub run | Report | Peak in 10 s | Takeover outage | Lost on takeover | Lost on return | Independent pings lost |
| --- | --- | --- | --- | --- | --- | --- |
| [52693657217](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693657217) | [PASS](../../tests/small-rstp-vrrp/runs/gh-52693657217-726rc4/primary-failover/report.md) | 60 | 3.54–3.74 s | 35 | 0 | 0 |
| [52693697912](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693697912) | [PASS](../../tests/small-rstp-vrrp/runs/gh-52693697912-726rc4/primary-failover/report.md) | 64 | 2.60–2.81 s | 26 | 0 | 0 |
| [52693701092](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693701092) | [PASS](../../tests/small-rstp-vrrp/runs/gh-52693701092-726rc4/primary-failover/report.md) | 62 | 2.70–2.91 s | 27 | 0 | 0 |

## Reproduction and exclusions

The [calibration workflow](../../.github/workflows/lab-calibration.yml) verified the RouterOS testing channel against the CHR tag. The runs used `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436` and [Networka 0.10.3 at e0a84822](https://github.com/narrowin/networka/commit/e0a848222eb0a085a00a7c0ea967e029d6834e5a). Choose the linked lab and test with `mlag-lacp-fallback=yes` and leave the heartbeat input empty. Use the same image digest for all runs in a comparison.

The first access-move deployments [52693947222](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693947222), [52693950957](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693950957) and [52693954792](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693954792) stopped before traffic because the lab compared a text value with a boolean. We [fixed the check](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/da1b9ce0) and repeated the deployments. [Sequential run 52693697978](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52693697978) returned ERROR on invalid captures. None of these runs establishes whether a storm followed a clean handoff.
