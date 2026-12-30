# Small lab with RSTP and a VRRP pair

Use [primary failover](tests/primary-failover.yaml) to check a deliberate VRRP takeover and return on one MLAG pair. The other tests check whether rebooting a VRRP backup or withdrawing one of its cables moves the virtual MAC between MLAG bonds or interrupts service. The [forum report](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/97) observed repeated moves while the VRRP primary stayed in service.

Both VRRP routers have one LACP member on each MLAG peer. The MLAG pair is the RSTP root. The routers use VRRPv3 with VRID 20, priorities 200 and 100 and a 1 s advertisement interval. Host3 pings the virtual address `10.0.20.254` on VLAN 20. Both MLAG peers must learn its MAC `00:00:5e:00:01:14` on the VRRP primary's bond before the test starts.

Host4 and host5 use their own MLAG bonds on VLAN 10. Their two ping streams use the same addresses and ICMP identifiers as the [Small lab with two independent hosts](../small-shared-mac-bystanders/README.md). Each test checks both directions on the cables to switch1 for one stream and on the cables to switch2 for the other. The independent streams allow zero lost pings. The virtual address has a separate allowance during deliberate takeover and return.

| Test | What it measures |
| --- | --- |
| [Baseline](tests/baseline.yaml) | Verify both VRRP roles, virtual MAC placement and the two independent paths during steady traffic. |
| [Primary failover](tests/primary-failover.yaml) | Power off the active router, check takeover by the backup, then restore power and check preemption. |
| [Backup reboot](tests/backup-reboot.yaml) | Reboot the backup with CHR cables kept up. Verify that RouterOS restarted and returned to the backup role. Continue measuring for 160 s after recovery. |
| [Backup member loss](tests/backup-member-loss.yaml) | Withdraw and restore the backup's cable to switch1. Check that the router stays in the backup role with one eligible LACP member and that both members can carry traffic after the cable is restored. |

Compare the two router role histories with the virtual MAC's host entries on the two MLAG peers. Forwarding through another physical member of the same bond keeps the bond name in the host table. A move to the other router's bond is consistent with a VRRP role change when that router becomes master. Repeated moves while the original primary is still master match the reported symptom. Samples are scheduled 500 ms apart and can miss shorter changes.

Compare those observations with the three traffic streams, the MLAG state, the collector log and the rate of MLAG sync frames on the peer link. The rate limit of 300 frames in 10 s and the extended 120 s and final 30 s windows match the independent-host comparison.

## Deliberate takeover and return

The [primary failover test](tests/primary-failover.yaml) powers off the active router. The backup must become master and both switches must learn the virtual MAC on its bond. The test verifies uninterrupted service on the backup while the primary is off, then restores power and checks both switches again after preemption. The virtual address has the [Large lab](../large/tests/firewall-loss.yaml) limit of four seconds for each transition. Both independent streams must continue throughout.

The frame counts cover both directions on each router cable. The primary is off during takeover. On return, samples of VRRP roles and host entries cannot rule out brief simultaneous transmission. The [handoff results](../../docs/tests/2026-12-30-mlag-handoffs.md) report loss and sync traffic separately.

## GitHub measurements on 29 December 2026

The [comparison](../../docs/tests/2026-12-29-mlag-vrrp-freeze.md#vrrp-backup) used RouterOS 7.26rc4 and [Networka 1832e2ce](https://github.com/narrowin/networka/commit/1832e2ceacf651051434c65613dd28d752c0ea56). All streams allow zero loss. Both switches must retain the virtual MAC on the primary router's bond. Each verdict links to the report from a fresh deployment.

| Test | Runs | Verdicts and reports |
| --- | --- | --- |
| [baseline](tests/baseline.yaml) | 1 | [PASS 52521708708](runs/gh-52521708708-726rc4/baseline/report.md) |
| [backup-reboot](tests/backup-reboot.yaml) | 3 | [PASS 52521713346](runs/gh-52521713346-726rc4/backup-reboot/report.md) · [PASS 52522807465](runs/gh-52522807465-726rc4/backup-reboot/report.md) · [FAIL 52522820418](runs/gh-52522820418-726rc4/backup-reboot/report.md) |
| [backup-member-loss](tests/backup-member-loss.yaml) | 3 | [FAIL 52521717915](runs/gh-52521717915-726rc4/backup-member-loss/report.md) · [PASS 52522812748](runs/gh-52522812748-726rc4/backup-member-loss/report.md) · [FAIL 52522825903](runs/gh-52522825903-726rc4/backup-member-loss/report.md) |

## Incoming frames on 29 December 2026

The [frame comparison](../../docs/tests/2026-12-29-vrrp-delayed-arp.md) used RouterOS 7.26rc4 with [Networka e0a84822](https://github.com/narrowin/networka/tree/e0a848222eb0a085a00a7c0ea967e029d6834e5a). We captured incoming frames on all eight switch ports in VLAN 20 and decoded the MLAG updates on the peer link. Both failures showed a gratuitous ARP from the backup after it had stepped down. The traffic limits and observation windows were unchanged.

| Test | Runs | Verdicts and reports |
| --- | --- | --- |
| [baseline](tests/baseline.yaml) | 1 | [PASS 52526759543](runs/gh-52526759543-726rc4/baseline/report.md) |
| [backup-reboot](tests/backup-reboot.yaml) | 3 | [PASS 52527490690](runs/gh-52527490690-726rc4/backup-reboot/report.md) · [FAIL 52527777451](runs/gh-52527777451-726rc4/backup-reboot/report.md) · [PASS 52527788981](runs/gh-52527788981-726rc4/backup-reboot/report.md) |
| [backup-member-loss](tests/backup-member-loss.yaml) | 3 | [PASS 52526770257](runs/gh-52526770257-726rc4/backup-member-loss/report.md) · [PASS 52527783315](runs/gh-52527783315-726rc4/backup-member-loss/report.md) · [FAIL 52527794076](runs/gh-52527794076-726rc4/backup-member-loss/report.md) |

The [excluded reboot run](runs/gh-52526764759-726rc4/backup-reboot/report.md) returned ERROR during the quiet window. The table counts only the fresh deployments that reached the test steps.

## Run the comparison

Use [lab calibration](../../docs/tests/README.md#lab-calibration) with lab `small-rstp-vrrp` and `mlag-lacp-fallback=yes` to match the independent-host comparison. Use the same RouterOS image for all tests. Start with `baseline` and verify both paths before running `backup-reboot`, `backup-member-loss` and `primary-failover` on fresh deployments.

For a [local run and replay](../../docs/tests/README.md#run-a-lab), use these values from the repository root.

```sh
LAB=tests/small-rstp-vrrp
NAME=small-rstp-vrrp
CONFIG=tests/small-rstp-vrrp/lab/devices.yml
TEST=baseline
```
