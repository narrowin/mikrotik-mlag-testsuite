# Small lab with RSTP and a VRRP pair

Use this lab to check whether rebooting a VRRP backup or withdrawing one of its cables moves the virtual MAC between MLAG bonds or interrupts service. The [forum report](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/97) observed repeated moves while the VRRP primary stayed in service.

Both VRRP routers have one LACP member on each MLAG peer. The MLAG pair is the RSTP root. The routers use VRRPv3 with VRID 20, priorities 200 and 100 and a 1 s advertisement interval. Host3 pings the virtual address `10.0.20.254` on VLAN 20. Both MLAG peers must learn its MAC `00:00:5e:00:01:14` on the VRRP primary's bond before the test starts.

Host4 and host5 use their own MLAG bonds on VLAN 10. Their two ping streams use the same addresses and ICMP identifiers as the [Small lab with two independent hosts](../small-shared-mac-bystanders/README.md). Each test checks both directions on the cables to switch1 for one stream and on the cables to switch2 for the other. The three streams allow zero lost pings.

| Test | What it measures |
| --- | --- |
| [Baseline](tests/baseline.yaml) | Verify both VRRP roles, virtual MAC placement and the two independent paths during steady traffic. |
| [Backup reboot](tests/backup-reboot.yaml) | Reboot the backup with CHR cables kept up. Verify that RouterOS restarted and returned to the backup role. Continue measuring for 160 s after recovery. |
| [Backup member loss](tests/backup-member-loss.yaml) | Withdraw and restore the backup's cable to switch1. Check that the router stays in the backup role with one eligible LACP member and that both members can carry traffic after the cable is restored. |

Compare the two router role histories with the virtual MAC's host entries on the two MLAG peers. Forwarding through another physical member of the same bond keeps the bond name in the host table. A move to the other router's bond is consistent with a VRRP role change when that router becomes master. Repeated moves while the original primary is still master match the reported symptom. Samples are scheduled 500 ms apart and can miss shorter changes.

Compare those observations with the three traffic streams, the MLAG state, the collector log and the rate of MLAG sync frames on the peer link. The rate limit of 300 frames in 10 s and the extended 120 s and final 30 s windows match the independent-host comparison.

## GitHub measurements on 29 December 2026

The [comparison](../../docs/tests/2026-12-29-mlag-vrrp-freeze.md#vrrp-backup) used RouterOS 7.26rc4 and [Networka 1832e2ce](https://github.com/narrowin/networka/commit/1832e2ceacf651051434c65613dd28d752c0ea56). All streams allow zero loss. Both switches must retain the virtual MAC on the primary router's bond. Each verdict links to the report from a fresh deployment.

| Test | Runs | Verdicts and reports |
| --- | --- | --- |
| [baseline](tests/baseline.yaml) | 1 | [PASS 52521708708](runs/gh-52521708708-726rc4/baseline/report.md) |
| [backup-reboot](tests/backup-reboot.yaml) | 3 | [PASS 52521713346](runs/gh-52521713346-726rc4/backup-reboot/report.md) · [PASS 52522807465](runs/gh-52522807465-726rc4/backup-reboot/report.md) · [FAIL 52522820418](runs/gh-52522820418-726rc4/backup-reboot/report.md) |
| [backup-member-loss](tests/backup-member-loss.yaml) | 3 | [FAIL 52521717915](runs/gh-52521717915-726rc4/backup-member-loss/report.md) · [PASS 52522812748](runs/gh-52522812748-726rc4/backup-member-loss/report.md) · [FAIL 52522825903](runs/gh-52522825903-726rc4/backup-member-loss/report.md) |

## Run the comparison

Use [lab calibration](../../docs/tests/README.md#lab-calibration) with lab `small-rstp-vrrp` and `mlag-lacp-fallback=yes` to match the independent-host comparison. Use the same RouterOS image for all three tests. Start with `baseline` and verify both paths before running `backup-reboot` and `backup-member-loss` on fresh deployments.

For a [local run and replay](../../docs/tests/README.md#run-a-lab), use these values from the repository root.

```sh
LAB=tests/small-rstp-vrrp
NAME=small-rstp-vrrp
CONFIG=tests/small-rstp-vrrp/lab/devices.yml
TEST=baseline
```
