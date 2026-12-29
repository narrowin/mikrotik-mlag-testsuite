# VRRP with local LACP

This control replaces the [MLAG pair](../small-rstp-vrrp/README.md) with one RSTP switch. The routers use the [same startup config](../small-rstp-vrrp/lab/router.rsc), with VRID 20, priorities 200 and 100, a 1 s advertisement interval and a two-member LACP bond each. The [switch](lab/switch.rsc) bridges the local bonds in VLAN 20 with no MLAG peer port.

```mermaid
flowchart TB
    H["Host3 · 10.0.20.3"] ---|ether6 and ether7| S["Switch1 · RSTP"]
    S ---|ether2 and ether3| P["Primary · 10.0.20.101"]
    S ---|ether4 and ether5| B["Backup · 10.0.20.102"]
```

Host3 pings the virtual address `10.0.20.254` and the primary's own address `10.0.20.101`. Both streams allow zero loss. Networka watches the VRRP roles and the virtual MAC on the switch every 500 ms. The virtual MAC should stay on `bond-vrrp-primary`. Ingress captures on all six [cables](lab/topology.clab.yml) distinguish transmissions from the backup from copies forwarded to it.

## Run the comparison

Use [lab calibration](../../docs/tests/README.md#lab-calibration) with lab `vrrp-lacp` and fallback `default`. Start with [baseline](tests/baseline.yaml). On fresh deployments, [reboot the backup](tests/backup-reboot.yaml) or [withdraw and restore its first cable](tests/backup-member-loss.yaml). Compare the roles, incoming frames and traffic during the 160 s after recovery or cable return.

A clean run in which the backup never became master leaves open what would happen after a brief promotion. The [plain bridge comparison](../vrrp-plain/README.md) can trigger that change directly.

## GitHub results

On 29 December 2026, 7 fresh deployments used RouterOS 7.26rc4 CHR and [Networka e0a84822](https://github.com/narrowin/networka/tree/e0a848222eb0a085a00a7c0ea967e029d6834e5a). Live and replay verdicts agreed. The [comparison across labs](../../docs/tests/2026-12-29-vrrp-without-mlag.md) separates loss during promotion from loss after the late ARP.

| Test | Runs | Verdicts and generated reports |
| --- | --- | --- |
| `baseline` | 1 | [PASS 52530856768](runs/gh-52530856768-726rc4/baseline/report.md) |
| `backup-reboot` | 3 | [FAIL 52530861412](runs/gh-52530861412-726rc4/backup-reboot/report.md) · [FAIL 52532159115](runs/gh-52532159115-726rc4/backup-reboot/report.md) · [PASS 52534140666](runs/gh-52534140666-726rc4/backup-reboot/report.md) |
| `backup-member-loss` | 3 | [PASS 52530866062](runs/gh-52530866062-726rc4/backup-member-loss/report.md) · [PASS 52532164188](runs/gh-52532164188-726rc4/backup-member-loss/report.md) · [PASS 52534004204](runs/gh-52534004204-726rc4/backup-member-loss/report.md) |

We excluded runs with loss in the quiet window before the test action ([ERROR 52532143472](runs/gh-52532143472-726rc4/backup-reboot/report.md) · [ERROR 52532149328](runs/gh-52532149328-726rc4/backup-member-loss/report.md) · [ERROR 52533396670](runs/gh-52533396670-726rc4/backup-reboot/report.md)).
