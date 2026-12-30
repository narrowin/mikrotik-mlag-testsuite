# PASS — backup-reboot

Check for an announcement from the returning VRRP backup without bonding or MLAG.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the backup | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot the backup | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Observe after recovery | host3:eth1 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Observe after recovery | host3:eth1 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:eth1 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:eth1 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of vrrp-backup

Reboot the backup · pass

- Uptime before dispatch was 59 s. The switch reported 13 s at +16.3402 s.
- Full lab state was pass at +16.9077 s, against a 180 s limit.

## Bridge host entries

**pass**
- switch1 · 374 samples across 3 steps, longest interval 0.501388 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Reboot the backup | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Observe after recovery | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 7, CDP 6, LLDP 6, MNDP 14, VRRP 187 |
| switch1:eth2 | 00:00:5e:00:01:14 | 0 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 3.963817 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 4.964961 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.966080 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.966828 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.967954 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.968637 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.969772 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.970893 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.971968 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.973103 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.973992 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.975064 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.976245 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.977093 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.978265 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.978885 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.979953 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.981086 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.982220 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.983297 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 25.869554 | switch1:eth1 | 35 | 00:00:5e:00:01:14 | aa:c1:ab:d8:be:62 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 | 116469e243951ce5 |
| 31.098642 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | e4b5d551902ae333 |
| 31.098672 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | d4b475c4cba68dc6 |
| 33.399185 | switch1:eth1 | 46 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 34e72e044046e2cd |
| 33.399200 | switch1:eth1 | 47 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5848c04e7124da10 |
| 33.399214 | switch1:eth1 | 48 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.399248 | switch1:eth1 | 49 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:dc:c4:00 | fb2758cf2bf5b623 |
| 51.470419 | switch1:eth1 | 68 | 00:00:5e:00:01:14 | aa:c1:ab:d8:be:62 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 | 116469e243951ce5 |
| 63.404612 | switch1:eth1 | 81 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ce6eb1a409e65a8a |
| 63.404628 | switch1:eth1 | 82 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | fd446d46f81a478e |
| 63.404654 | switch1:eth1 | 83 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 63.404666 | switch1:eth1 | 84 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:dc:c4:00 | fb2758cf2bf5b623 |
| 77.069475 | switch1:eth1 | 99 | 00:00:5e:00:01:14 | aa:c1:ab:d8:be:62 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 | 116469e243951ce5 |
| 93.402043 | switch1:eth1 | 116 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | da2efcac4ffd09ef |
| 93.402058 | switch1:eth1 | 117 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 46ebe1c3353a1ce4 |
| 93.402082 | switch1:eth1 | 118 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 93.402091 | switch1:eth1 | 119 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:dc:c4:00 | fb2758cf2bf5b623 |
| 102.669541 | switch1:eth1 | 129 | 00:00:5e:00:01:14 | aa:c1:ab:d8:be:62 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 | 116469e243951ce5 |
| 123.410886 | switch1:eth1 | 151 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | a47a103be360c40c |
| 123.410904 | switch1:eth1 | 152 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2d245e1626662467 |
| 123.410930 | switch1:eth1 | 153 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 123.410938 | switch1:eth1 | 154 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:dc:c4:00 | fb2758cf2bf5b623 |
| 128.269547 | switch1:eth1 | 160 | 00:00:5e:00:01:14 | aa:c1:ab:d8:be:62 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 | 116469e243951ce5 |
| 153.407456 | switch1:eth1 | 186 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ecd9fde91b8eed56 |
| 153.407475 | switch1:eth1 | 187 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | d29771d3b8acc8f7 |
| 153.407496 | switch1:eth1 | 188 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 153.407505 | switch1:eth1 | 189 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:dc:c4:00 | fb2758cf2bf5b623 |
| 153.869570 | switch1:eth1 | 190 | 00:00:5e:00:01:14 | aa:c1:ab:d8:be:62 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 | 116469e243951ce5 |
| 179.469622 | switch1:eth1 | 217 | 00:00:5e:00:01:14 | aa:c1:ab:d8:be:62 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 | 116469e243951ce5 |
| 183.408299 | switch1:eth1 | 222 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | f4eed56444052be7 |
| 183.408319 | switch1:eth1 | 223 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 655472b616a8810e |
| 183.408344 | switch1:eth1 | 224 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 183.408355 | switch1:eth1 | 225 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:dc:c4:00 | fb2758cf2bf5b623 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 382 samples, 0 unreachable, longest interval 0.500665 s.
- vrrp-backup · 354 samples, 3 unreachable, longest interval 5.50003 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.148 | test | backup-reboot started in lab vrrp-plain |
| -0.545 | state | lab state before the test, try 1: pass |
| -0.510 | switch1 log | script,info networka backup-reboot start |
| -0.480 | vrrp-backup log | script,info networka backup-reboot start |
| -0.456 | vrrp-primary log | script,info networka backup-reboot start |
| -0.454 | switch log | marker 'networka backup-reboot start' written on switch1, vrrp-backup, vrrp-primary |
| -0.187 | state | check before the steps: pass |
| -0.187 | state | All three CHRs run the selected RouterOS build. pass |
| -0.187 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.187 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.187 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| -0.187 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.187 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.187 | vrrp-primary VRRP | master (read ended at -0.143 s) |
| -0.187 | vrrp-backup VRRP | backup (read ended at -0.153 s) |
| -0.083 | capture | started at host3:eth1 |
| -0.032 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.031 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.731 | quiet window | clean |
| 3.731 | state | watching bridge host entries on switch1 |
| 3.732 | step | Steady traffic |
| 3.732 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.735 s) |
| 13.732 | step | Reboot the backup |
| 13.831 | reboot | dispatching the reboot to vrrp-backup |
| 13.906 | reboot | vrrp-backup command returned: accepted |
| 14.314 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 14.314 s) |
| 25.814 | vrrp-backup VRRP | backup (read ended at 30.139 s) |
| 25.870 | switch1:eth1 ingress #35 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 |
| 30.302 | vrrp-backup log | interface,info lo link up |
| 30.302 | vrrp-backup log | interface,info mgmt link up |
| 30.302 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP |
| 30.302 | vrrp-backup log | script,error collector logging could not find the active management route |
| 30.739 | recovery | full lab state after reboot of vrrp-backup: pass |
| 40.739 | step | Observe after recovery |
| 51.470 | switch1:eth1 ingress #68 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 |
| 77.069 | switch1:eth1 ingress #99 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 |
| 102.670 | switch1:eth1 ingress #129 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 |
| 128.270 | switch1:eth1 ingress #160 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 |
| 153.870 | switch1:eth1 ingress #190 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 |
| 179.470 | switch1:eth1 ingress #217 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:d8:be:62 |
| 190.739 | state | bridge host-entry sampling stopped |
| 190.740 | state | VRRP sampling stopped |
| 190.740 | steps | last step ended |
| 191.577 | state | check after the steps: pass |
| 191.577 | state | All three CHRs run the selected RouterOS build. pass |
| 191.577 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 191.577 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 191.577 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| 191.577 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 191.577 | streams | measurement ended; captures wait for final replies |
| 192.104 | stopped | captures and streams stopped |
| 192.135 | switch1 log | script,info networka backup-reboot end |
| 192.163 | vrrp-backup log | script,info networka backup-reboot end |
| 192.208 | vrrp-primary log | script,info networka backup-reboot end |
| 192.212 | switch log | marker 'networka backup-reboot end' written on switch1, vrrp-backup, vrrp-primary |
