# VRRP on a plain bridge

Use this lab to check whether a router sends a gratuitous ARP for the virtual address after it has returned to BACKUP. The [earlier observation](../../docs/tests/2026-12-29-vrrp-delayed-arp.md) involved two MLAG switches. Here one switch learns the virtual MAC on individual Ethernet ports. The routers run VRRP directly on Ethernet. No node needs MLAG, LACP, spanning tree or VLAN interfaces.

```mermaid
flowchart TB
    H["Host3 · 10.0.20.3"] ---|ether4| S["Switch1 · learning bridge"]
    S ---|ether2| P["Primary · 10.0.20.101"]
    S ---|ether3| B["Backup · 10.0.20.102"]
```

The [routers](lab/router.rsc) use VRRPv3 with VRID 20, priorities 200 and 100 and a 1 s advertisement interval. Host3 pings both the virtual address `10.0.20.254` and the primary router's own address `10.0.20.101`. The latter checks that the original primary remains reachable. Networka records frames with source `00:00:5e:00:01:14` entering each of the [switch ports](lab/topology.clab.yml), samples the host table and roles every 500 ms and collects RouterOS messages.

## Run the comparison

Use [lab calibration](../../docs/tests/README.md#lab-calibration) with lab `vrrp-plain` and fallback `default`. The workflow deploys a fresh lab for each test. The tests allow zero lost pings and check that the virtual MAC stays on ether2.

| Test | What changes |
| --- | --- |
| [Baseline](tests/baseline.yaml) | Observe both addresses for 30 s. |
| [Backup reboot](tests/backup-reboot.yaml) | Reboot only the backup and keep measuring for 160 s after the recovery check. |
| [Brief isolation](tests/brief-isolation.yaml) | Drop frames travelling from switch1 to the backup for 1.5 s. The backup should retain its role. |
| [Missed advertisements](tests/missed-advertisements.yaml) | Extend the same one-way interruption to 5 s so the backup can become master. Restore reception and watch the backup yield to the higher priority router. |

The interruption affects all frames travelling toward the backup. Its outbound frames can still reach the switch. During forced promotion, a move or a lost ping can already cause FAIL. To identify a delayed announcement, check for a new ARP request entering ether3 **after** the backup has stepped down. Compare its timestamp with the role history, the primary's next advertisement and any new interruption to the virtual address. The [local LACP comparison](../vrrp-lacp/README.md) retains the original router bonds.

## GitHub results

On 29 December 2026, 10 fresh deployments used RouterOS 7.26rc4 CHR and [Networka e0a84822](https://github.com/narrowin/networka/tree/e0a848222eb0a085a00a7c0ea967e029d6834e5a). Live and replay verdicts agreed. The [comparison across labs](../../docs/tests/2026-12-29-vrrp-without-mlag.md) separates loss during promotion from loss after the late ARP.

| Test | Runs | Verdicts and generated reports |
| --- | --- | --- |
| `baseline` | 1 | [PASS 52530783575](runs/gh-52530783575-726rc4/baseline/report.md) |
| `backup-reboot` | 3 | [PASS 52530792527](runs/gh-52530792527-726rc4/backup-reboot/report.md) · [PASS 52532138498](runs/gh-52532138498-726rc4/backup-reboot/report.md) · [PASS 52532154177](runs/gh-52532154177-726rc4/backup-reboot/report.md) |
| `brief-isolation` | 3 | [PASS 52530787910](runs/gh-52530787910-726rc4/brief-isolation/report.md) · [PASS 52531667967](runs/gh-52531667967-726rc4/brief-isolation/report.md) · [PASS 52531677729](runs/gh-52531677729-726rc4/brief-isolation/report.md) |
| `missed-advertisements` | 3 | [FAIL 52530797100](runs/gh-52530797100-726rc4/missed-advertisements/report.md) · [FAIL 52531663009](runs/gh-52531663009-726rc4/missed-advertisements/report.md) · [FAIL 52531672701](runs/gh-52531672701-726rc4/missed-advertisements/report.md) |
