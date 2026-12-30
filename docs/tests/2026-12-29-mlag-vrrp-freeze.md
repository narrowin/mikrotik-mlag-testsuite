# VRRP backup and paused MLAG primary on RouterOS 7.26rc4

The backup briefly became master before a short interruption to the virtual address. We saw this after both a reboot and a cable return. The virtual MAC returned to the primary router’s bond. In the separate Two-pair lab, forwarding recovered during a guest pause only when the inter-pair bonds used both strict LACP and a minimum of one active member.

On 29 December 2026, 22 GitHub workflows ran 32 fresh CHR deployments. Networka reported 10 PASS, 22 FAIL and 0 ERROR. Every live exit code matched its replay. We excluded one pause with incomplete evidence and repeated it. The comparison includes 31 deployments. The workflow checks that the tests ran and saved reports. The test verdicts describe forwarding and state. Each fault and setting has three usable measurements. These observations do not establish failure probabilities or behaviour on switch hardware.

## VRRP backup

The [Small lab with RSTP and a VRRP pair](../../tests/small-rstp-vrrp/README.md) lost pings to the virtual address in 1 of 3 backup reboots and 2 of 3 cable returns. In each affected run, four pings were lost. Both independent streams between host4 and host5 kept delivering. Neither switch showed continued movement during the later 120 s and 30 s observations. We reproduced a short interruption on CHR. The sustained movement reported on [CRS318 hardware in post 97](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/97) remains unconfirmed here.

We expected the original master to keep serving `10.0.20.254` and both MLAG peers to keep its virtual MAC on the primary router’s bond. We rebooted the backup with carrier up or removed just its cable to switch1 for 10 s and restored it. Each test continued for 160 s after the reboot recovery check or cable return. A move is a sampled change of bond on one switch. Moving away and back counts twice. The sync limit is 300 frames in 10 s. The table gives the higher peak of the two ends of the peer link.

| Test | Pings lost to virtual address | Longest outage (s) | MAC moves on switch1 / switch2 | Peak sync frames in 10 s | Verdict | Run and evidence |
| --- | --- | --- | --- | --- | --- | --- |
| Baseline | 0 | 0 | 0 / 0 | 52 | PASS | [52521708708](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52521708708) · [report](../../tests/small-rstp-vrrp/runs/gh-52521708708-726rc4/baseline/report.md) |
| Reboot | 0 | 0 | 0 / 0 | 56 | PASS | [52521713346](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52521713346) · [report](../../tests/small-rstp-vrrp/runs/gh-52521713346-726rc4/backup-reboot/report.md) |
| Reboot | 0 | 0 | 0 / 0 | 54 | PASS | [52522807465](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522807465) · [report](../../tests/small-rstp-vrrp/runs/gh-52522807465-726rc4/backup-reboot/report.md) |
| Reboot | 4 | 0.313–0.520 | 2 / 2 | 56 | FAIL | [52522820418](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522820418) · [report](../../tests/small-rstp-vrrp/runs/gh-52522820418-726rc4/backup-reboot/report.md) |
| Cable | 4 | 0.311–0.520 | 4 / 4 | 60 | FAIL | [52521717915](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52521717915) · [report](../../tests/small-rstp-vrrp/runs/gh-52521717915-726rc4/backup-member-loss/report.md) |
| Cable | 0 | 0 | 0 / 0 | 54 | PASS | [52522812748](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522812748) · [report](../../tests/small-rstp-vrrp/runs/gh-52522812748-726rc4/backup-member-loss/report.md) |
| Cable | 4 | 0.312–0.524 | 4 / 4 | 58 | FAIL | [52522825903](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522825903) · [report](../../tests/small-rstp-vrrp/runs/gh-52522825903-726rc4/backup-member-loss/report.md) |

### What happened around the lost pings

In every affected run the backup logged that its master down timer had expired. It then logged a return to backup after hearing the higher priority router. The first unanswered ping was sent 5.013–5.088 s after the master log entry. Both switches briefly showed the virtual MAC on the backup’s bond around that loss. The original primary was master at every readable sample. The times below are seconds from each report’s own timeline.

| Run | Backup logs MASTER | Logs BACKUP again | First unanswered ping | Last sample on backup bond at switch1 |
| --- | --- | --- | --- | --- |
| [52522820418](../../tests/small-rstp-vrrp/runs/gh-52522820418-726rc4/backup-reboot/report.md) | 26.836 | 30.247 | 31.924 | 32.102 |
| [52521717915](../../tests/small-rstp-vrrp/runs/gh-52521717915-726rc4/backup-member-loss/report.md) | 26.946 | 27.339 | 32.025 | 31.977 |
| [52522825903](../../tests/small-rstp-vrrp/runs/gh-52522825903-726rc4/backup-member-loss/report.md) | 26.853 | 27.256 | 31.866 | 31.938 |

The two cable returns with loss showed an earlier move to the backup around its brief turn as master, followed by a move back to the primary. Only the later move coincided with lost pings. Both logs also contain a looped packet warning from the primary. The backup’s short turns as master were visible in the collector log and missed by the 500 ms role samples. The log timestamps reflect collection and the MAC timestamps mark the start of each read. These observations cannot identify which frame caused a switch to relearn the address or where the reply was lost.

The independent streams use the same hosts and member selection as the [shared MAC comparison](2026-12-29-mlag-follow-up.md). Both experiments used `mlag-lacp-fallback=yes`. Here the peer link stayed within its sync limit, both switches remained connected at every MLAG sample and the loss was confined to the virtual address.

## Two-pair

Only the combination of `lacp-strict=yes` and `min-links=1` on all four inter-pair bonds met both limits. With either setting alone, or with both at their defaults, the two affected streams lost traffic for about as long as the fault lasted. The stream through both secondaries lost no pings in any of these runs.

Both faults kept carrier up. The switches used `mlag-lacp-fallback=no`, spanning tree off and the default host bond settings. Before the fault and after recovery, captures verified the requests and replies on the intended members. Each row gives the longest outage of each stream, bounded by the numbered pings. An outage spanning two steps appears once. Zero means no measured loss.

### Paused primary

[Forum post 63](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/63) describes a peer that stops processing frames while its links stay up. [The test](../../tests/two-pair/tests/freeze-a-primary.yaml) pauses the guest on switch-a1 for 20 s. We expected both affected streams to recover within 5 s while the guest remained paused. With strict LACP and a minimum of one, the initial outages fell within 2.288–3.328 s. Across the other settings they fell within 19.967–20.695 s.

| Strict LACP | Minimum | Host1 → host2 (s) | Host2 → host1 (s) | Via secondaries (s) | Verdict | Run and evidence |
| --- | --- | --- | --- | --- | --- | --- |
| no | 0 | 20.072–20.280 | 20.072–20.280 | 0 | FAIL | [52521722450](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52521722450) · [report](../../tests/two-pair/runs/gh-52521722450-726rc4/freeze-a-primary/report.md) |
| no | 0 | 20.279–20.488 | 20.278–20.488 | 0 | FAIL | [52522713183](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522713183) · [report](../../tests/two-pair/runs/gh-52522713183-726rc4/freeze-a-primary/report.md) |
| no | 0 | 19.968–20.175 | 19.969–20.176 | 0 | FAIL | [52522734356](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522734356) · [report](../../tests/two-pair/runs/gh-52522734356-726rc4/freeze-a-primary/report.md) |
| yes | 0 | 20.179–20.385 | 20.179–20.384 | 0 | FAIL | [52521727231](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52521727231) · [report](../../tests/two-pair-strict/runs/gh-52521727231-726rc4/freeze-a-primary/report.md) |
| yes | 0 | 19.969–20.176 | 19.968–20.176 | 0 | FAIL | [52522718408](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522718408) · [report](../../tests/two-pair-strict/runs/gh-52522718408-726rc4/freeze-a-primary/report.md) |
| yes | 0 | 20.487–20.695 | 20.384–20.592 | 0 | FAIL | [52524397642](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52524397642) · [report](../../tests/two-pair-strict/runs/gh-52524397642-726rc4/freeze-a-primary/report.md) |
| no | 1 | 19.968–20.176 | 20.072–20.279 | 0 | FAIL | [52522703494](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522703494) · [report](../../tests/two-pair-min-links-1/runs/gh-52522703494-726rc4/freeze-a-primary/report.md) |
| no | 1 | 20.072–20.281 | 19.967–20.176 | 0 | FAIL | [52522723876](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522723876) · [report](../../tests/two-pair-min-links-1/runs/gh-52522723876-726rc4/freeze-a-primary/report.md) |
| no | 1 | 20.176–20.385 | 20.072–20.279 | 0 | FAIL | [52522745884](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522745884) · [report](../../tests/two-pair-min-links-1/runs/gh-52522745884-726rc4/freeze-a-primary/report.md) |
| yes | 1 | 2.288–2.495 | 2.291–2.495 | 0 | PASS | [52522708362](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522708362) · [report](../../tests/two-pair-strict-min-links-1/runs/gh-52522708362-726rc4/freeze-a-primary/report.md) |
| yes | 1 | 3.121–3.328 | 3.120–3.327 | 0 | PASS | [52522728912](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522728912) · [report](../../tests/two-pair-strict-min-links-1/runs/gh-52522728912-726rc4/freeze-a-primary/report.md) |
| yes | 1 | 3.016–3.224 | 3.015–3.228 | 0 | PASS | [52522750908](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522750908) · [report](../../tests/two-pair-strict-min-links-1/runs/gh-52522750908-726rc4/freeze-a-primary/report.md) |

We excluded the [pause in run 52522740451](../../tests/two-pair-strict/runs/gh-52522740451-726rc4/freeze-a-primary/report.md) and used [run 52524397642](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52524397642) with the same checks. The first run exceeded the outage limit, so its overall verdict was FAIL. Its guest pause check reported ERROR. QEMU confirmed pause and resume, but the TAP interface counters could not establish both traffic toward the paused guest and traffic from the resumed guest. The saved report does not distinguish which observation was missing. The separate silent-member deployment in that workflow passed its fault checks and remains in the comparison.

Networka checked that the guest stopped transmitting while traffic was offered, all three data cables kept carrier and the same guest resumed without a reboot. The surviving peer logged a heartbeat timeout. The original MLAG and host bond state returned.

In [run 52522708362](../../tests/two-pair-strict-min-links-1/runs/gh-52522708362-726rc4/freeze-a-primary/report.md), the last unanswered ping in the initial interruption was sent at 10.606 s. Switch-a2 logged the heartbeat timeout at 22.568 s and QEMU confirmed resumption at 28.390 s. Traffic recovered before both events. The gap between good pings measures service interruption. The heartbeat timeout and the time until all state checks pass answer different questions.

### Silent inter-pair member

[The comparison](../../tests/two-pair/tests/inter-pair-member-two-way-loss.yaml) drops every frame on the cable between switch-a1 and switch-b1 in both directions for 25 s. Both guests keep running. Networka verified drops at both ends and checked that the surviving member was in use. The affected streams allow 4 s for failover and 4 s on return. The initial outages fell within 2.704–3.121 s with both settings and 24.959–25.277 s across the other settings.

| Strict LACP | Minimum | Host1 → host2 (s) | Host2 → host1 (s) | Via secondaries (s) | Verdict | Run and evidence |
| --- | --- | --- | --- | --- | --- | --- |
| no | 0 | 24.960–25.168 | 24.960–25.168 | 0 | FAIL | [52521731633](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52521731633) · [report](../../tests/two-pair/runs/gh-52521731633-726rc4/inter-pair-member-two-way-loss/report.md) |
| no | 0 | 25.064–25.273 | 24.960–25.167 | 0 | FAIL | [52522713183](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522713183) · [report](../../tests/two-pair/runs/gh-52522713183-726rc4/inter-pair-member-two-way-loss/report.md) |
| no | 0 | 25.063–25.272 | 25.065–25.272 | 0 | FAIL | [52522734356](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522734356) · [report](../../tests/two-pair/runs/gh-52522734356-726rc4/inter-pair-member-two-way-loss/report.md) |
| yes | 0 | 25.065–25.272 | 25.064–25.272 | 0 | FAIL | [52521736822](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52521736822) · [report](../../tests/two-pair-strict/runs/gh-52521736822-726rc4/inter-pair-member-two-way-loss/report.md) |
| yes | 0 | 25.063–25.272 | 25.064–25.272 | 0 | FAIL | [52522718408](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522718408) · [report](../../tests/two-pair-strict/runs/gh-52522718408-726rc4/inter-pair-member-two-way-loss/report.md) |
| yes | 0 | 25.064–25.272 | 25.063–25.277 | 0 | FAIL | [52522740451](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522740451) · [report](../../tests/two-pair-strict/runs/gh-52522740451-726rc4/inter-pair-member-two-way-loss/report.md) |
| no | 1 | 25.065–25.273 | 25.064–25.272 | 0 | FAIL | [52522703494](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522703494) · [report](../../tests/two-pair-min-links-1/runs/gh-52522703494-726rc4/inter-pair-member-two-way-loss/report.md) |
| no | 1 | 24.960–25.169 | 24.959–25.169 | 0 | FAIL | [52522723876](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522723876) · [report](../../tests/two-pair-min-links-1/runs/gh-52522723876-726rc4/inter-pair-member-two-way-loss/report.md) |
| no | 1 | 25.064–25.272 | 25.064–25.273 | 0 | FAIL | [52522745884](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522745884) · [report](../../tests/two-pair-min-links-1/runs/gh-52522745884-726rc4/inter-pair-member-two-way-loss/report.md) |
| yes | 1 | 2.704–2.911 | 2.704–2.911 | 0 | PASS | [52522708362](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522708362) · [report](../../tests/two-pair-strict-min-links-1/runs/gh-52522708362-726rc4/inter-pair-member-two-way-loss/report.md) |
| yes | 1 | 2.915–3.120 | 2.912–3.121 | 0 | PASS | [52522728912](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522728912) · [report](../../tests/two-pair-strict-min-links-1/runs/gh-52522728912-726rc4/inter-pair-member-two-way-loss/report.md) |
| yes | 1 | 2.808–3.016 | 2.808–3.016 | 0 | PASS | [52522750908](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52522750908) · [report](../../tests/two-pair-strict-min-links-1/runs/gh-52522750908-726rc4/inter-pair-member-two-way-loss/report.md) |

Even the passing runs showed brief loss on return. After the initial recovery, 2 of 3 pauses had another interruption of less than 0.21 s on resumption. In 3 of 3 silent-member runs a second interruption of less than 0.42 s occurred after clearing the fault. The combination met these local limits without guaranteeing uninterrupted service.

## Reproduce the comparison

Use [Lab calibration](README.md#lab-calibration) with [suite revision 5b96f182](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/5b96f18286c2ad00de7ebf945021e8eff3a124e1) for the initial baseline, reboot, cable return and the first runs with a minimum of zero. [Revision b9cf7a41](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/b9cf7a41ed004e4e5d26b5367735efa53f8f6371) adds the same two fault definitions to both labs with a minimum of one. It supplied all further runs. The first seven workflow IDs start with `525217`. Both revisions lock [Networka 1832e2ce](https://github.com/narrowin/networka/commit/1832e2ceacf651051434c65613dd28d752c0ea56). The PyPI release 0.10.3 predates these measurements.

The testing channel and both CHR tags matched `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`. Choose `small-rstp-vrrp` with fallback enabled for the VRRP tests. For the other comparison, select `freeze-a-primary` and `inter-pair-member-two-way-loss` with fallback disabled in [Two-pair](../../tests/two-pair/README.md), [Two-pair strict](../../tests/two-pair-strict/README.md), [Two-pair with a minimum of one](../../tests/two-pair-min-links-1/README.md) and [Two-pair strict with a minimum of one](../../tests/two-pair-strict-min-links-1/README.md). Each linked report has its result, test definition, lab definition and collector log in the same folder.
