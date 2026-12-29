# VRRP on router bridges

Use this lab to check whether the primary replies to a delayed gratuitous ARP when VRRP runs on a bridge. Each [router](lab/router.rsc) puts its LAN address and VRRP interface on a one-port bridge named `lan`. The [direct Ethernet lab](../vrrp-plain/README.md) puts both on `ether2`. Both labs use the same [switch configuration](../vrrp-plain/lab/switch.rsc), cables, VRRP priorities, traffic and test files. Neither uses MLAG, LACP, spanning tree or VLAN interfaces.

```mermaid
flowchart TB
    H["Host3 · 10.0.20.3"] ---|ether4| S["Switch1 · learning bridge"]
    S ---|ether2| P["Primary · lan on ether2"]
    S ---|ether3| B["Backup · lan on ether2"]
```

## Run the comparison

Use [lab calibration](../../docs/tests/README.md#lab-calibration) with lab `vrrp-bridge` and fallback `default`. The [baseline](tests/baseline.yaml) checks steady traffic. [Missed advertisements](tests/missed-advertisements.yaml) blocks all frames from the switch to the backup for 5 s while the switch continues to receive frames from the backup. Each test starts fresh, allows zero lost pings to the virtual address and the primary's own address and expects the virtual MAC on switch1 ether2.

During the interruption both routers may advertise as master. To check for a separate, later loss, find the backup's return to BACKUP in the report. Compare the next gratuitous ARP from the backup on `switch1:eth2` with the next frame from the primary on `switch1:eth1` and the times of the unanswered pings.

## GitHub results

On 29 December 2026, 4 fresh deployments used RouterOS 7.26rc4 CHR and [Networka e0a84822](https://github.com/narrowin/networka/tree/e0a848222eb0a085a00a7c0ea967e029d6834e5a). Live and replay verdicts agreed. The [comparison across labs](../../docs/tests/2026-12-29-vrrp-without-mlag.md) separates loss during promotion from loss after the late ARP.

| Test | Runs | Verdicts and generated reports |
| --- | --- | --- |
| `baseline` | 1 | [PASS 52532051746](runs/gh-52532051746-726rc4/baseline/report.md) |
| `missed-advertisements` | 3 | [FAIL 52532056371](runs/gh-52532056371-726rc4/missed-advertisements/report.md) · [FAIL 52532061904](runs/gh-52532061904-726rc4/missed-advertisements/report.md) · [FAIL 52533010643](runs/gh-52533010643-726rc4/missed-advertisements/report.md) |

We excluded runs with loss in the quiet window before the test action ([FAIL 52532066902](runs/gh-52532066902-726rc4/missed-advertisements/report.md)).
