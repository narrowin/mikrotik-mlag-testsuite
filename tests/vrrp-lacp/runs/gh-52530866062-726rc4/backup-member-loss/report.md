# PASS — backup-member-loss

Take down and restore one of the VRRP backup's cables and measure virtual MAC placement and traffic across local LACP bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host3:bond0 → 10.0.20.101 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Take down the backup's first cable | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Take down the backup's first cable | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's first cable | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore the backup's first cable | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| After the cable returns | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Final observation | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Take down the backup's first cable state** · pass
- The backup still has a working member and both VRRP roles remain the same. · pass

**Restore the backup's first cable state** · pass
- Both of the backup's bond members collect and distribute again. · pass

**quiet window** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host3:bond0 → 10.0.20.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host3:bond0 → 10.0.20.101 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Bridge host entries

**pass**
- switch1 · 360 samples across 5 steps, longest interval 0.50012 s.

| Switch | MAC | Step | Expected port | Last port | Moves | Missing | Unexpected |
| --- | --- | --- | --- | --- | --- | --- | --- |
| switch1 | 00:00:5e:00:01:14 | Steady traffic | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Take down the backup's first cable | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Restore the backup's first cable | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | After the cable returns | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |
| switch1 | 00:00:5e:00:01:14 | Final observation | bond-vrrp-primary | bond-vrrp-primary | 0 | 0 | 0 |

## Ingress frames at watched bridge ports

The counts cover Ethernet source frames during the host-entry watch. Frame numbers refer to the ingress capture at each point. A sync record names the watched address in its payload.

| Point | Source MAC | Frames by protocol |
| --- | --- | --- |
| switch1:eth1 | 00:00:5e:00:01:14 | CDP 6, LLDP 6, VRRP 180 |
| switch1:eth2 | 00:00:5e:00:01:14 | ARP 8, MNDP 12 |
| switch1:eth3 | 00:00:5e:00:01:14 | 0 |
| switch1:eth4 | 00:00:5e:00:01:14 | 0 |
| switch1:eth5 | 00:00:5e:00:01:14 | 0 |
| switch1:eth6 | 00:00:5e:00:01:14 | 0 |

Shown below are up to 20 examples per point, address and protocol, all ARP frames, all candidates and all matching sync records. The result includes the capture times and full SHA-256 digests.

| Time (s) | Point | Frame | Source | Destination | Bytes | Protocol | Detail | SHA-256 prefix |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 4.023770 | switch1:eth1 | 7 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 5.024825 | switch1:eth1 | 8 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 6.025972 | switch1:eth1 | 9 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 7.027071 | switch1:eth1 | 10 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 8.028179 | switch1:eth1 | 11 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 9.028874 | switch1:eth1 | 12 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 10.030003 | switch1:eth1 | 13 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 11.031080 | switch1:eth1 | 14 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 12.032209 | switch1:eth1 | 15 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 13.032654 | switch1:eth1 | 16 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 14.033720 | switch1:eth1 | 17 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 15.034826 | switch1:eth1 | 18 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 16.035937 | switch1:eth1 | 19 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 17.037056 | switch1:eth1 | 20 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 18.038134 | switch1:eth1 | 21 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 19.038797 | switch1:eth1 | 22 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 20.039930 | switch1:eth1 | 23 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.041038 | switch1:eth1 | 24 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 21.670830 | switch1:eth2 | 5 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 22.042147 | switch1:eth1 | 25 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 23.042650 | switch1:eth1 | 26 | 00:00:5e:00:01:14 | 01:00:5e:00:00:12 | 46 | VRRP | src=10.0.20.101 dst=224.0.0.18 version=3 vrid=20 priority=200 | fef1d0e7b2bcca6f |
| 33.270178 | switch1:eth1 | 37 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 33.270208 | switch1:eth1 | 38 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4d:54:00 | 25f5e758dac0edfa |
| 33.270272 | switch1:eth2 | 6 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 6905ffb6b7445a4a |
| 33.270286 | switch1:eth2 | 7 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 5114e7f25af76558 |
| 43.686802 | switch1:eth2 | 8 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 63.276130 | switch1:eth2 | 9 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | ab8d0a0d4ff06abe |
| 63.276154 | switch1:eth2 | 10 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 68035952b8141ed0 |
| 63.276186 | switch1:eth1 | 69 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 63.276287 | switch1:eth1 | 70 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4d:54:00 | 25f5e758dac0edfa |
| 65.702004 | switch1:eth2 | 11 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 87.717971 | switch1:eth2 | 12 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 93.272721 | switch1:eth2 | 13 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | d3ceb0976aeddad1 |
| 93.272743 | switch1:eth2 | 14 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | db300c55c3b51ec9 |
| 93.272766 | switch1:eth1 | 101 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 93.272861 | switch1:eth1 | 102 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4d:54:00 | 25f5e758dac0edfa |
| 109.733894 | switch1:eth2 | 15 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 123.275361 | switch1:eth1 | 133 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 123.275382 | switch1:eth1 | 134 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4d:54:00 | 25f5e758dac0edfa |
| 123.275446 | switch1:eth2 | 16 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 08f318e59a11847b |
| 123.275458 | switch1:eth2 | 17 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | a63498c97bf2caf9 |
| 131.750097 | switch1:eth2 | 18 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 153.269644 | switch1:eth2 | 19 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 72faee046637bdae |
| 153.269666 | switch1:eth2 | 20 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 2cb1b7983091e56e |
| 153.269692 | switch1:eth1 | 165 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 153.269719 | switch1:eth1 | 166 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4d:54:00 | 25f5e758dac0edfa |
| 153.765984 | switch1:eth2 | 21 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 175.782024 | switch1:eth2 | 22 | 00:00:5e:00:01:14 | 02:00:00:00:00:03 | 42 | ARP | op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 | 74a7fdad5dfa65d4 |
| 183.271303 | switch1:eth2 | 23 | 00:00:5e:00:01:14 | 33:33:00:00:00:01 | 220 | MNDP | src=fe80::200:5eff:fe00:114 dst=ff02::1 identity=vrrp-primary mac=00:00:5e:00:01:14 | 362c775af98d4868 |
| 183.271322 | switch1:eth2 | 24 | 00:00:5e:00:01:14 | ff:ff:ff:ff:ff:ff | 200 | MNDP | src=10.0.20.254 dst=255.255.255.255 identity=vrrp-primary mac=00:00:5e:00:01:14 | 906321199f2b4dd9 |
| 183.271354 | switch1:eth1 | 197 | 00:00:5e:00:01:14 | 01:00:0c:cc:cc:cc | 191 | CDP | device=vrrp-primary port=vrrp-lan | 1a9ab104d45b6397 |
| 183.271370 | switch1:eth1 | 198 | 00:00:5e:00:01:14 | 01:80:c2:00:00:0e | 170 | LLDP | system=vrrp-primary chassis=52:54:00:4d:54:00 | 25f5e758dac0edfa |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 369 samples, 0 unreachable, longest interval 0.500181 s.
- vrrp-backup · 369 samples, 0 unreachable, longest interval 0.500985 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.076 | test | backup-member-loss started in lab vrrp-lacp |
| -0.532 | state | lab state before the test, try 1: pass |
| -0.499 | switch1 log | script,info networka backup-member-loss start |
| -0.463 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.414 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.413 | switch log | marker 'networka backup-member-loss start' written on switch1, vrrp-backup, vrrp-primary |
| -0.162 | state | check before the steps: pass |
| -0.162 | state | All three CHRs run the selected RouterOS build. pass |
| -0.162 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| -0.162 | state | Both members of each LACP bond can collect and distribute. pass |
| -0.162 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.162 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| -0.161 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.161 | vrrp-primary VRRP | master (read ended at -0.137 s) |
| -0.161 | vrrp-backup VRRP | backup (read ended at -0.127 s) |
| -0.055 | capture | started at host3:bond0 |
| -0.055 | capture | started at switch1:eth3 |
| -0.055 | capture | started at vrrp-backup:eth1 |
| -0.004 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| -0.003 | primary-address | started from host3:bond0 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.734 | quiet window | clean |
| 3.734 | state | watching bridge host entries on switch1 |
| 3.734 | step | Steady traffic |
| 3.734 | switch1 00:00:5e:00:01:14 | bond-vrrp-primary (read ended at 3.738 s) |
| 13.734 | step | Take down the backup's first cable |
| 13.765 | cable | vrrp-backup:eth1 set down |
| 13.765 | cable | vrrp-backup:eth1 down at both ends |
| 13.857 | vrrp-backup log | interface,info ether2 link down |
| 14.649 | switch1 log | interface,info ether4 link down |
| 21.671 | switch1:eth2 ingress #5 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 23.838 | state | Take down the backup's first cable pass |
| 23.838 | step | Restore the backup's first cable |
| 23.859 | vrrp-backup log | interface,info ether2 link up (speed 10G, full duplex) |
| 23.860 | cable | vrrp-backup:eth1 set up |
| 23.860 | cable | vrrp-backup:eth1 up at both ends |
| 24.651 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 33.958 | state | Restore the backup's first cable pass |
| 33.958 | step | After the cable returns |
| 43.687 | switch1:eth2 ingress #8 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 65.702 | switch1:eth2 ingress #11 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 87.718 | switch1:eth2 ingress #12 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 109.734 | switch1:eth2 ingress #15 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 131.750 | switch1:eth2 ingress #18 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 153.766 | switch1:eth2 ingress #21 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 153.958 | step | Final observation |
| 175.782 | switch1:eth2 ingress #22 | ARP · op=reply spa=10.0.20.254 tpa=10.0.20.3 sha=00:00:5e:00:01:14 tha=02:00:00:00:00:03 |
| 183.959 | state | bridge host-entry sampling stopped |
| 183.959 | state | VRRP sampling stopped |
| 183.959 | steps | last step ended |
| 184.843 | state | check after the steps: pass |
| 184.843 | state | All three CHRs run the selected RouterOS build. pass |
| 184.843 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| 184.843 | state | Both members of each LACP bond can collect and distribute. pass |
| 184.843 | state | The primary owns the VRRP address and the backup is ready. pass |
| 184.843 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| 184.843 | streams | measurement ended; captures wait for final replies |
| 185.367 | stopped | captures and streams stopped |
| 185.392 | switch1 log | script,info networka backup-member-loss end |
| 185.415 | vrrp-backup log | script,info networka backup-member-loss end |
| 185.457 | vrrp-primary log | script,info networka backup-member-loss end |
| 185.461 | switch log | marker 'networka backup-member-loss end' written on switch1, vrrp-backup, vrrp-primary |
