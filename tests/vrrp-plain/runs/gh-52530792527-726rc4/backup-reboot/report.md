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

- Uptime before dispatch was 60 s. The switch reported 15 s at +18.3217 s.
- Full lab state was pass at +18.9242 s, against a 180 s limit.

## Bridge host entries

**pass**
- switch1 · 378 samples across 3 steps, longest interval 0.500262 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Reboot the backup | ether2 | ether2 | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Observe after recovery | ether2 | ether2 | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | ARP 5, CDP 6, LLDP 6, MNDP 14, VRRP 188 |
| switch1:eth2 | 00:00:5e:00:01:14 | 0 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.515186 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.516315 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.517450 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.518549 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.519652 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.520750 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.521856 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.522961 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.524073 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.525151 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.526291 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.527395 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.528520 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.529619 | switch1:eth1 | 27 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.530705 | switch1:eth1 | 28 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.530914 | switch1:eth1 | 29 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.532009 | switch1:eth1 | 30 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.533234 | switch1:eth1 | 31 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 22.534433 | switch1:eth1 | 32 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.535644 | switch1:eth1 | 33 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 32.442205 | switch1:eth1 | 42 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 204080804180df00 |
| 32.442228 | switch1:eth1 | 43 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | d76eaa3b7e02ec57 |
| 33.005658 | switch1:eth1 | 45 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 03b854c95562726a |
| 33.005664 | switch1:eth1 | 46 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | add128526be33a0c |
| 33.005669 | switch1:eth1 | 47 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.005676 | switch1:eth1 | 48 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:96:6b:00 | f98f3a48a1cdb686 |
| 36.807752 | switch1:eth1 | 53 | 00:00:5e:00:01:14 | aa:c1:ab:c2:8f:46 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 | 87233ef273c6e6e3 |
| 63.009081 | switch1:eth1 | 80 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | aa680b21431d95cc |
| 63.009091 | switch1:eth1 | 81 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 0f408af61138ffa6 |
| 63.009107 | switch1:eth1 | 82 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 63.009115 | switch1:eth1 | 83 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:96:6b:00 | f98f3a48a1cdb686 |
| 73.671721 | switch1:eth1 | 95 | 00:00:5e:00:01:14 | aa:c1:ab:c2:8f:46 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 | 87233ef273c6e6e3 |
| 93.002545 | switch1:eth1 | 115 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 062301681a0cc494 |
| 93.002556 | switch1:eth1 | 116 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c2567a553f21a511 |
| 93.002562 | switch1:eth1 | 117 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 93.002570 | switch1:eth1 | 118 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:96:6b:00 | f98f3a48a1cdb686 |
| 110.536121 | switch1:eth1 | 136 | 00:00:5e:00:01:14 | aa:c1:ab:c2:8f:46 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 | 87233ef273c6e6e3 |
| 123.002725 | switch1:eth1 | 150 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 3c5a842d11952bbf |
| 123.002732 | switch1:eth1 | 151 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | c74125c0df6873f3 |
| 123.002751 | switch1:eth1 | 152 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 123.002755 | switch1:eth1 | 153 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:96:6b:00 | f98f3a48a1cdb686 |
| 147.399660 | switch1:eth1 | 178 | 00:00:5e:00:01:14 | aa:c1:ab:c2:8f:46 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 | 87233ef273c6e6e3 |
| 153.010256 | switch1:eth1 | 185 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | c119db41ec24b2ea |
| 153.010261 | switch1:eth1 | 186 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5b78bcc1ff2a567c |
| 153.010281 | switch1:eth1 | 187 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 153.010285 | switch1:eth1 | 188 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:96:6b:00 | f98f3a48a1cdb686 |
| 183.004274 | switch1:eth1 | 219 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 70db5ce482f9c3fc |
| 183.004281 | switch1:eth1 | 220 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 1e0c331bbd76ae8f |
| 183.004298 | switch1:eth1 | 221 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 183.004302 | switch1:eth1 | 222 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:96:6b:00 | f98f3a48a1cdb686 |
| 184.264543 | switch1:eth1 | 224 | 00:00:5e:00:01:14 | aa:c1:ab:c2:8f:46 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 | 87233ef273c6e6e3 |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 386 samples, 0 unreachable, longest interval 0.500246 s.
- vrrp-backup · 354 samples, 4 unreachable, longest interval 5.50003 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.136 | test | backup-reboot started in lab vrrp-plain |
| -0.525 | state | lab state before the test, try 1: pass |
| -0.486 | switch1 log | script,info networka backup-reboot start |
| -0.459 | vrrp-backup log | script,info networka backup-reboot start |
| -0.428 | vrrp-primary log | script,info networka backup-reboot start |
| -0.426 | switch log | marker 'networka backup-reboot start' written on switch1, vrrp-backup, vrrp-primary |
| -0.159 | state | check before the steps: pass |
| -0.159 | state | All three CHRs run the selected RouterOS build. pass |
| -0.159 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| -0.159 | state | The CHRs have no bonds or VLAN interfaces. pass |
| -0.159 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| -0.159 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| -0.159 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.159 | vrrp-backup VRRP | backup (read ended at -0.126 s) |
| -0.159 | vrrp-primary VRRP | master (read ended at -0.131 s) |
| -0.055 | capture | started at host3:eth1 |
| -0.004 | virtual-address | started from host3:eth1 to 10.0.20.254 |
| -0.004 | primary-address | started from host3:eth1 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.707 | quiet window | clean |
| 3.707 | state | watching bridge host entries on switch1 |
| 3.707 | step | Steady traffic |
| 3.707 | switch1 00:00:5e:00:01:14 | ether2 (read ended at 3.711 s) |
| 13.708 | step | Reboot the backup |
| 13.775 | reboot | dispatching the reboot to vrrp-backup |
| 13.818 | reboot | vrrp-backup command returned: accepted |
| 13.841 | vrrp-backup VRRP | unreachable: Device did not acknowledge the command (read ended at 13.842 s) |
| 30.841 | vrrp-backup VRRP | backup (read ended at 32.139 s) |
| 32.391 | vrrp-backup log | interface,info lo link up |
| 32.391 | vrrp-backup log | interface,info mgmt link up |
| 32.391 | vrrp-backup log | vrrp,info vrrp-lan now BACKUP |
| 32.453 | vrrp-backup log | script,error collector logging could not find the active management route |
| 32.699 | recovery | full lab state after reboot of vrrp-backup: pass |
| 36.808 | switch1:eth1 ingress #53 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 |
| 42.700 | step | Observe after recovery |
| 73.672 | switch1:eth1 ingress #95 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 |
| 110.536 | switch1:eth1 ingress #136 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 |
| 147.400 | switch1:eth1 ingress #178 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 |
| 184.265 | switch1:eth1 ingress #224 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=aa:c1:ab:c2:8f:46 |
| 192.700 | state | bridge host-entry sampling stopped |
| 192.700 | state | VRRP sampling stopped |
| 192.701 | steps | last step ended |
| 193.567 | state | check after the steps: pass |
| 193.567 | state | All three CHRs run the selected RouterOS build. pass |
| 193.567 | state | The switch bridges the three Ethernet ports with spanning tree, VLAN filtering and MLAG off. pass |
| 193.567 | state | The CHRs have no bonds or VLAN interfaces. pass |
| 193.567 | state | The VRRP primary owns the virtual address and the backup is ready, both on ether2. pass |
| 193.567 | state | The switch has learned the virtual MAC on the primary router's port. pass |
| 193.567 | streams | measurement ended; captures wait for final replies |
| 194.097 | stopped | captures and streams stopped |
| 194.121 | switch1 log | script,info networka backup-reboot end |
| 194.145 | vrrp-backup log | script,info networka backup-reboot end |
| 194.179 | vrrp-primary log | script,info networka backup-reboot end |
| 194.179 | switch log | marker 'networka backup-reboot end' written on switch1, vrrp-backup, vrrp-primary |
