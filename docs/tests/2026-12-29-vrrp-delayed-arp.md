# A delayed gratuitous ARP moves the virtual MAC after VRRP returns to backup

In two RouterOS 7.26rc4 CHR runs, the backup router sent a gratuitous ARP request after it had returned to the backup role. That frame was the only one with the virtual source MAC entering either backup cable between the last read on the primary bond and the first read on the backup bond. Both switches learned the address on the backup bond. Pings to the virtual address went unanswered until the primary advertised again.

The [previous comparison](2026-12-29-mlag-vrrp-freeze.md#vrrp-backup) showed the five-second pattern. These fresh deployments capture the source on the router-facing cables and the corresponding MLAG update on the peer link. They establish the order of events on CHR. They do not show which internal RouterOS operation scheduled the ARP or establish the behaviour of physical switches.

## The frame

The late frame entered switch2 from the backup router on `switch2:eth3` (RouterOS `ether4`). Both captures show the same 42-byte Ethernet broadcast. It carried the virtual MAC `00:00:5e:00:01:14` as both Ethernet source and ARP sender. The ARP sender and target IPv4 addresses were both `10.0.20.254`. The ARP target hardware address was all zeros. The SHA-256 digest of the captured bytes was `fad67ed17e474b70e8116ae44fb79cb213153088e5eaebfedc3901abf74c5c70`. Identical transmissions share a digest. The capture point, frame number and timestamp identify each occurrence.

| Event | Incoming frame | Time (s) | After MASTER log (s) | After BACKUP log (s) | First update to backup bond | Delay (µs) |
| --- | --- | --- | --- | --- | --- | --- |
| [Backup reboot](../../tests/small-rstp-vrrp/runs/gh-52527777451-726rc4/backup-reboot/report.md#ingress-frames-at-watched-bridge-ports) | `switch2:eth3` #1 | 31.856557 | 5.001 | 1.592 | `switch1:eth1` #80 | 385 |
| [Cable return](../../tests/small-rstp-vrrp/runs/gh-52527794076-726rc4/backup-member-loss/report.md#ingress-frames-at-watched-bridge-ports) | `switch2:eth3` #5 | 31.817074 | 5.008 | 4.605 | `switch1:eth1` #85 | 418 |

In the cable run, `switch2:eth3` #2 was the first gratuitous ARP and `switch2:eth3` #5 arrived 5.006604 s later with identical bytes. In the reboot run, only the late ARP reached the monitored backup ports. For the reboot we can measure only from the MASTER log entry. Log times use collector receipt and are rounded to milliseconds. The frame intervals use capture timestamps from the same runner.

## How traffic recovered

The [switch configuration](../../tests/small-rstp-vrrp/lab/switch.rsc) maps MLAG ID 2 to the backup and ID 1 to the primary. In each run the first peer-link record for the late move travelled from switch2 to switch1 and identified VLAN 20, the virtual MAC and ID 2. Both switches then reported the backup bond. A VRRPv3 advertisement from the original master at `10.0.20.101`, priority 200, entered switch1. The next update advertised ID 1 and both switches returned to the primary bond.

### Backup reboot

[Run 52527777451](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52527777451) · [Generated report](../../tests/small-rstp-vrrp/runs/gh-52527777451-726rc4/backup-reboot/report.md#what-happened) · [Result with timestamps and digests](../../tests/small-rstp-vrrp/runs/gh-52527777451-726rc4/backup-reboot/result.json)

| Time in report (s) | Observation |
| --- | --- |
| 26.856 | Backup logs MASTER after its master down timer expires. |
| 30.265 | Backup logs BACKUP after hearing priority 200. |
| 31.856557 | `switch2:eth3` #1 arrives from the backup with the virtual source MAC. |
| 31.856942 | `switch1:eth1` #80 carries the update for ID 2. |
| 31.920486–32.232504 | Pings 308 through 311 go unanswered. Networka bounds the outage at 0.312–0.523 s. |
| 32.266594 | `switch1:eth2` #35 arrives from the primary with VRID 20 and priority 200. |
| 32.266984 | `switch2:eth1` #111 carries the update for ID 1. |

### Cable return

[Run 52527794076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52527794076) · [Generated report](../../tests/small-rstp-vrrp/runs/gh-52527794076-726rc4/backup-member-loss/report.md#what-happened) · [Result with timestamps and digests](../../tests/small-rstp-vrrp/runs/gh-52527794076-726rc4/backup-member-loss/result.json)

| Time in report (s) | Observation |
| --- | --- |
| 26.809 | Backup logs MASTER after its master down timer expires. |
| 27.212 | Backup logs BACKUP after hearing priority 200. |
| 31.817074 | `switch2:eth3` #5 arrives from the backup with the virtual source MAC. |
| 31.817492 | `switch1:eth1` #85 carries the update for ID 2. |
| 31.920767–32.128789 | Pings 308 through 310 go unanswered. Networka bounds the outage at 0.208–0.417 s. |
| 32.217131 | `switch1:eth2` #35 arrives from the primary with VRID 20 and priority 200. |
| 32.217457 | `switch2:eth1` #118 carries the update for ID 1. |

The time between ingress and the first peer-link update includes forwarding and capture time. The switch’s internal learning delay remains unknown. The source capture establishes which pings went unanswered. It cannot show where the missing replies were lost.

## What to ask MikroTik

When a VRRP router leaves MASTER before the five-second mark, should it cancel a pending gratuitous ARP for the virtual address? The cable capture shows the same request twice about five seconds apart. The timing fits a delayed repeat that survives the role change. Confirming that explanation requires RouterOS implementation details. [RFC 9568 section 6.4.2](https://www.rfc-editor.org/rfc/rfc9568.html#section-6.4.2) describes the gratuitous ARP on takeover. The later transmission after returning to BACKUP is the one to investigate.

## Runs and controls

On 29 December 2026 we ran the [Small lab with RSTP and a VRRP pair](../../tests/small-rstp-vrrp/README.md) on fresh GitHub-hosted deployments. With a healthy primary we expected zero unanswered pings and the virtual MAC on the primary bond throughout. Each fault produced one affected run out of three. The baseline and four other fault runs had no virtual source frames from the backup, no sampled MAC moves and no lost pings. Both independent streams between host4 and host5 kept delivering in every usable run. The switches stayed connected at every MLAG sample during the fault tests.

| Test | Backup gratuitous ARPs | Pings lost to virtual address | Moves on switch1 / switch2 | Verdict | Evidence |
| --- | --- | --- | --- | --- | --- |
| Baseline | 0 | 0 | 0 / 0 | PASS | [run 52526759543](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52526759543) · [report](../../tests/small-rstp-vrrp/runs/gh-52526759543-726rc4/baseline/report.md) |
| Backup reboot | 0 | 0 | 0 / 0 | PASS | [run 52527490690](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52527490690) · [report](../../tests/small-rstp-vrrp/runs/gh-52527490690-726rc4/backup-reboot/report.md) |
| Backup reboot | 1 | 4 | 2 / 2 | FAIL | [run 52527777451](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52527777451) · [report](../../tests/small-rstp-vrrp/runs/gh-52527777451-726rc4/backup-reboot/report.md) |
| Backup reboot | 0 | 0 | 0 / 0 | PASS | [run 52527788981](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52527788981) · [report](../../tests/small-rstp-vrrp/runs/gh-52527788981-726rc4/backup-reboot/report.md) |
| Cable return | 0 | 0 | 0 / 0 | PASS | [run 52526770257](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52526770257) · [report](../../tests/small-rstp-vrrp/runs/gh-52526770257-726rc4/backup-member-loss/report.md) |
| Cable return | 0 | 0 | 0 / 0 | PASS | [run 52527783315](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52527783315) · [report](../../tests/small-rstp-vrrp/runs/gh-52527783315-726rc4/backup-member-loss/report.md) |
| Cable return | 2 | 3 | 4 / 4 | FAIL | [run 52527794076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52527794076) · [report](../../tests/small-rstp-vrrp/runs/gh-52527794076-726rc4/backup-member-loss/report.md) |

We excluded [run 52526764759](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52526764759). The [report](../../tests/small-rstp-vrrp/runs/gh-52526764759-726rc4/backup-reboot/report.md) shows that two pings to the virtual address were already lost during the quiet window. Networka returned ERROR before rebooting the backup. All 8 replays matched their live results. The two measured FAIL verdicts had complete ingress evidence and passed their initial and final state checks.

## Measurement details

The [suite revision](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/b236e55d9fb646336b6b723f7f0f0a2dd21b70e0) locked [Networka e0a84822](https://github.com/narrowin/networka/tree/e0a848222eb0a085a00a7c0ea967e029d6834e5a). [Lab calibration](README.md#lab-calibration) verified the RouterOS testing channel and both CHR tags against `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`. The [test definitions](../../tests/small-rstp-vrrp/tests) kept `mlag-lacp-fallback=yes`, the original traffic, limits and 500 ms polling. Use the same three tests on separate deployments for a comparison.

The [host-entry watch](https://narrowin.github.io/networka/lab-tests/#identify-frames-around-a-host-entry-move) captured frames entering each switch from the primary, backup, host3 and peer link. The eight captures checked for early exits and kernel drops. The result retains per-port protocol counts, every ARP and candidate frame, and the matching MLAG records. The sync decoder recognizes the observed RouterOS record layouts. The two host tables provide an independent check of placement. Raw captures stay on the runner.
