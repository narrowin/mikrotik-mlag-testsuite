# VRRP sends a delayed gratuitous ARP without MLAG

One switch and two RouterOS 7.26rc4 CHR routers reproduced the late outage without MLAG, LACP or spanning tree. The backup briefly became master, stepped down and then broadcast a gratuitous ARP for the virtual address. The broadcast came about five seconds after promotion. We saw it with VRRP on Ethernet and on a one-port bridge. Only the bridged routers showed an interruption after the late request.

## What changed when we moved VRRP onto a bridge

The [direct Ethernet lab](../../tests/vrrp-plain/README.md) connects each router and a Linux host to a single learning switch. The [router bridge lab](../../tests/vrrp-bridge/README.md) moves each router's LAN address and VRRP interface from Ethernet to a one-port bridge. Both use the same switch configuration and test files, with no MLAG, LACP, spanning tree or VLAN interfaces.

We blocked all frames travelling from the switch to the backup for 5 s. The backup could still transmit. It missed the primary's advertisements, became master and stepped down when it heard the higher priority router again. The original primary stayed master. The 1.5 s interruption on direct Ethernet left the backup in BACKUP.

- **Direct Ethernet.** The primary answered the late request with an ARP reply after 348–471 µs. All lost pings in these runs preceded the return to BACKUP. The switch never showed a late move in our samples.
- **Router bridges.** The primary sent no ARP reply with the virtual source MAC before its next advertisement. That advertisement arrived 399.9–410.3 ms after the late request. In all three valid runs the switch showed the virtual MAC on the backup port and then back on the primary port. Each lost 3–4 pings between the late ARP and the advertisement. Networka bounded the late outages at 0.208–0.520 s.

## A backup reboot without an artificial interruption

The [local LACP lab](../../tests/vrrp-lacp/README.md) uses the [same router configuration](../../tests/small-rstp-vrrp/lab/router.rsc) as the [earlier MLAG comparison](2026-12-29-vrrp-delayed-arp.md). A single RSTP switch carries VLAN 20 over local LACP bonds. In run [52530861412](../../tests/vrrp-lacp/runs/gh-52530861412-726rc4/backup-reboot/report.md), we rebooted only the backup. The switch learned the virtual MAC on the backup bond even though the backup had already stepped down.

| Time (s) | Observation |
| --- | --- |
| 30.778 | The backup logged MASTER when its master down timer expired. |
| 31.520 | The backup logged BACKUP after hearing priority 200 from the primary. |
| 31.824482 | A separate role read had confirmed BACKUP by this time. |
| 35.785007 | The backup sent the late request on `switch1:eth4` #6. It was the only candidate for the switch's move to the backup bond. |
| 35.877393–36.502387 | Pings 346 through 352 to the virtual address went unanswered. Networka bounded the outage at 0.625–0.832 s. |
| 36.525186 | The primary advertised VRID 20 on `switch1:eth1` #42. The switch learned the virtual MAC on the primary bond again. |

## Results by lab

The backup briefly became master in 2 of 3 valid local LACP reboots. Both showed late loss. Rebooting the backup on direct Ethernet, returning a cable on local LACP and briefly interrupting reception on direct Ethernet produced no recorded promotion and no late request.

Each row counts fresh deployments. A late ARP had to enter the switch from the backup after the router logged its return from MASTER to BACKUP. A late move means the switch changed its entry from the primary port to the backup port with the request as the sole candidate in the capture window. Late loss counts runs with unanswered pings to the virtual address after that request.

| Lab | Test | Runs | Late ARP | Late move seen | Late loss |
| --- | --- | --- | --- | --- | --- |
| Ethernet | `baseline` | 1 | 0 | 0 | 0 |
| Ethernet | `backup-reboot` | 3 | 0 | 0 | 0 |
| Ethernet | `brief-isolation` | 3 | 0 | 0 | 0 |
| Ethernet | `missed-advertisements` | 3 | 3 | 0 | 0 |
| Router bridges | `baseline` | 1 | 0 | 0 | 0 |
| Router bridges | `missed-advertisements` | 3 | 3 | 3 | 3 |
| Local LACP | `baseline` | 1 | 0 | 0 | 0 |
| Local LACP | `backup-reboot` | 3 | 2 | 1 | 2 |
| Local LACP | `backup-member-loss` | 3 | 0 | 0 | 0 |

In [52532061904](../../tests/vrrp-bridge/runs/gh-52532061904-726rc4/missed-advertisements/report.md) the request overlapped the switch read that first showed the late move, so the exact order within that read is unresolved.

## Frame timing

The late broadcast had the same captured bytes as the [earlier frame](2026-12-29-vrrp-delayed-arp.md#the-frame). The Ethernet source and ARP sender were `00:00:5e:00:01:14`. Both IPv4 fields contained `10.0.20.254`. The ARP target hardware address was all zeros. The 42-byte frame had SHA-256 `fad67ed17e474b70e8116ae44fb79cb213153088e5eaebfedc3901abf74c5c70`.

In [52532159115](../../tests/vrrp-lacp/runs/gh-52532159115-726rc4/backup-reboot/report.md), the logs placed MASTER and BACKUP about 102 ms apart. The switch never showed a move in the samples. A ping went unanswered about 25 ms after the late request. The reports preserve every ARP and move candidate but only 20 examples per protocol, address and port otherwise. They do not identify the next primary advertisement in this run.

Across the runs with a late request, it arrived 4.996–5.009 s after the MASTER log entry and 2.592–4.904 s after the BACKUP entry. The timing follows promotion more closely than demotion.

The gap is the interval between the first and late gratuitous ARP requests from the backup. The next frame column gives the first primary frame with the virtual source MAC after the late request where the capture examples or move candidates resolve it. Frame intervals use capture timestamps on the same runner. Log times use collector receipt rounded to milliseconds.

| Run | Lab | Late frame | Gap (s) | After BACKUP log (s) | Next frame | Late outage (s) |
| --- | --- | --- | --- | --- | --- | --- |
| [52530797100](../../tests/vrrp-plain/runs/gh-52530797100-726rc4/missed-advertisements/report.md#ingress-frames-at-watched-bridge-ports) | Ethernet | `switch1:eth2` #21 | 4.997652 | 2.592 | ARP after 389 µs | 0 |
| [52531663009](../../tests/vrrp-plain/runs/gh-52531663009-726rc4/missed-advertisements/report.md#ingress-frames-at-watched-bridge-ports) | Ethernet | `switch1:eth2` #22 | 5.008783 | 2.603 | ARP after 348 µs | 0 |
| [52531672701](../../tests/vrrp-plain/runs/gh-52531672701-726rc4/missed-advertisements/report.md#ingress-frames-at-watched-bridge-ports) | Ethernet | `switch1:eth2` #22 | 5.001617 | 2.602 | ARP after 471 µs | 0 |
| [52532056371](../../tests/vrrp-bridge/runs/gh-52532056371-726rc4/missed-advertisements/report.md#ingress-frames-at-watched-bridge-ports) | Router bridges | `switch1:eth2` #22 | 5.006865 | 2.602 | VRRP after 399.91 ms | 0.313–0.520 |
| [52532061904](../../tests/vrrp-bridge/runs/gh-52532061904-726rc4/missed-advertisements/report.md#ingress-frames-at-watched-bridge-ports) | Router bridges | `switch1:eth2` #22 | 4.996678 | 2.592 | VRRP after 410.04 ms | 0.312–0.520 |
| [52533010643](../../tests/vrrp-bridge/runs/gh-52533010643-726rc4/missed-advertisements/report.md#ingress-frames-at-watched-bridge-ports) | Router bridges | `switch1:eth2` #22 | 5.001708 | 2.592 | VRRP after 410.29 ms | 0.208–0.416 |
| [52530861412](../../tests/vrrp-lacp/runs/gh-52530861412-726rc4/backup-reboot/report.md#ingress-frames-at-watched-bridge-ports) | Local LACP | `switch1:eth4` #6 | 5.006936 | 4.265 | VRRP after 740.18 ms | 0.625–0.832 |
| [52532159115](../../tests/vrrp-lacp/runs/gh-52532159115-726rc4/backup-reboot/report.md#ingress-frames-at-watched-bridge-ports) | Local LACP | `switch1:eth4` #2 | 5.006111 | 4.904 | unresolved | 0.000–0.207 |

## How to read the runs

Each [GitHub calibration](README.md#lab-calibration) used a fresh deployment of RouterOS CHR 7.26rc4 on 29 December 2026 with [Networka e0a84822](https://github.com/narrowin/networka/tree/e0a848222eb0a085a00a7c0ea967e029d6834e5a). The testing image was `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`. The live and replay verdicts agreed in all 25 runs. Replay checks the same evidence.

The tables cover 21 valid deployments. We excluded the following runs because the host lost pings in the quiet window before the test action. We kept the original verdicts and repeated each test on a fresh deployment. The cause of the initial loss is unresolved.

- [run 52532066902](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532066902) · [report](../../tests/vrrp-bridge/runs/gh-52532066902-726rc4/missed-advertisements/report.md) · `vrrp-bridge` · `missed-advertisements` · FAIL · 3 unanswered pings
- [run 52532143472](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532143472) · [report](../../tests/vrrp-lacp/runs/gh-52532143472-726rc4/backup-reboot/report.md) · `vrrp-lacp` · `backup-reboot` · ERROR · 2 unanswered pings
- [run 52532149328](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532149328) · [report](../../tests/vrrp-lacp/runs/gh-52532149328-726rc4/backup-member-loss/report.md) · `vrrp-lacp` · `backup-member-loss` · ERROR · 1 unanswered ping
- [run 52533396670](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52533396670) · [report](../../tests/vrrp-lacp/runs/gh-52533396670-726rc4/backup-reboot/report.md) · `vrrp-lacp` · `backup-reboot` · ERROR · 2 unanswered pings

Host3 pinged the virtual address and the primary's own address (`10.0.20.101`) every 100 ms. The primary's own address lost no pings. A FAIL can come from an earlier move or loss while both routers advertise as master. The last column splits unanswered pings to the virtual address before and after the late request, or shows the total when there was no late request.

| Evidence | Lab | Test | Verdict | Late ARP | Late move seen | Lost pings |
| --- | --- | --- | --- | --- | --- | --- |
| [run 52530783575](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52530783575) · [report](../../tests/vrrp-plain/runs/gh-52530783575-726rc4/baseline/report.md) | Ethernet | `baseline` | PASS | no | — | 0 |
| [run 52530792527](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52530792527) · [report](../../tests/vrrp-plain/runs/gh-52530792527-726rc4/backup-reboot/report.md) | Ethernet | `backup-reboot` | PASS | no | — | 0 |
| [run 52532138498](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532138498) · [report](../../tests/vrrp-plain/runs/gh-52532138498-726rc4/backup-reboot/report.md) | Ethernet | `backup-reboot` | PASS | no | — | 0 |
| [run 52532154177](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532154177) · [report](../../tests/vrrp-plain/runs/gh-52532154177-726rc4/backup-reboot/report.md) | Ethernet | `backup-reboot` | PASS | no | — | 0 |
| [run 52530787910](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52530787910) · [report](../../tests/vrrp-plain/runs/gh-52530787910-726rc4/brief-isolation/report.md) | Ethernet | `brief-isolation` | PASS | no | — | 0 |
| [run 52531667967](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52531667967) · [report](../../tests/vrrp-plain/runs/gh-52531667967-726rc4/brief-isolation/report.md) | Ethernet | `brief-isolation` | PASS | no | — | 0 |
| [run 52531677729](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52531677729) · [report](../../tests/vrrp-plain/runs/gh-52531677729-726rc4/brief-isolation/report.md) | Ethernet | `brief-isolation` | PASS | no | — | 0 |
| [run 52530797100](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52530797100) · [report](../../tests/vrrp-plain/runs/gh-52530797100-726rc4/missed-advertisements/report.md) | Ethernet | `missed-advertisements` | FAIL | yes | no | 9 / 0 |
| [run 52531663009](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52531663009) · [report](../../tests/vrrp-plain/runs/gh-52531663009-726rc4/missed-advertisements/report.md) | Ethernet | `missed-advertisements` | FAIL | yes | no | 11 / 0 |
| [run 52531672701](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52531672701) · [report](../../tests/vrrp-plain/runs/gh-52531672701-726rc4/missed-advertisements/report.md) | Ethernet | `missed-advertisements` | FAIL | yes | no | 8 / 0 |
| [run 52532051746](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532051746) · [report](../../tests/vrrp-bridge/runs/gh-52532051746-726rc4/baseline/report.md) | Router bridges | `baseline` | PASS | no | — | 0 |
| [run 52532056371](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532056371) · [report](../../tests/vrrp-bridge/runs/gh-52532056371-726rc4/missed-advertisements/report.md) | Router bridges | `missed-advertisements` | FAIL | yes | yes | 7 / 4 |
| [run 52532061904](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532061904) · [report](../../tests/vrrp-bridge/runs/gh-52532061904-726rc4/missed-advertisements/report.md) | Router bridges | `missed-advertisements` | FAIL | yes | yes | 8 / 4 |
| [run 52533010643](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52533010643) · [report](../../tests/vrrp-bridge/runs/gh-52533010643-726rc4/missed-advertisements/report.md) | Router bridges | `missed-advertisements` | FAIL | yes | yes | 8 / 3 |
| [run 52530856768](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52530856768) · [report](../../tests/vrrp-lacp/runs/gh-52530856768-726rc4/baseline/report.md) | Local LACP | `baseline` | PASS | no | — | 0 |
| [run 52530861412](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52530861412) · [report](../../tests/vrrp-lacp/runs/gh-52530861412-726rc4/backup-reboot/report.md) | Local LACP | `backup-reboot` | FAIL | yes | yes | 0 / 7 |
| [run 52532159115](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532159115) · [report](../../tests/vrrp-lacp/runs/gh-52532159115-726rc4/backup-reboot/report.md) | Local LACP | `backup-reboot` | FAIL | yes | no | 0 / 1 |
| [run 52534140666](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52534140666) · [report](../../tests/vrrp-lacp/runs/gh-52534140666-726rc4/backup-reboot/report.md) | Local LACP | `backup-reboot` | PASS | no | — | 0 |
| [run 52530866062](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52530866062) · [report](../../tests/vrrp-lacp/runs/gh-52530866062-726rc4/backup-member-loss/report.md) | Local LACP | `backup-member-loss` | PASS | no | — | 0 |
| [run 52532164188](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52532164188) · [report](../../tests/vrrp-lacp/runs/gh-52532164188-726rc4/backup-member-loss/report.md) | Local LACP | `backup-member-loss` | PASS | no | — | 0 |
| [run 52534004204](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52534004204) · [report](../../tests/vrrp-lacp/runs/gh-52534004204-726rc4/backup-member-loss/report.md) | Local LACP | `backup-member-loss` | PASS | no | — | 0 |

Networka sampled roles and the switch host table every 500 ms. A brief move can fall between reads, and an interruption shorter than the ping interval can escape detection. These CHR runs establish the order of events. They cannot identify which RouterOS operation scheduled the request, explain the primary's internal handling of it or establish behaviour on physical switches.
