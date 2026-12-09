# PASS — firewall-loss

Power off the dc1 firewall, withdraw its data links, and bring it back with a fresh boot. The dc2 firewall must take over the VRRP address, and dc1 must take it back after power returns. The streams between hosts cross no firewall and must continue; the pings to the VRRP address may stop only while the address moves.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 32 at one ping every 100 ms | 3.22502 to 3.431 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 31 at one ping every 100 ms | 3.11768 to 3.32261 s | pass |
| dc1-firewall power restored | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**dc1-firewall power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

**Power loss of dc1-firewall** · pass

- Data cables lost carrier and the guest was paused for 20.099 s.
- The new boot was detected at +10.840 s, with all lab checks passing at +22.252 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.497 | test | firewall-loss started in lab large-mlag |
| -2.700 | state | lab state before the test, try 1: pass |
| -2.673 | dc1-core1 log | script,info networka firewall-loss start |
| -2.639 | dc1-core2 log | script,info networka firewall-loss start |
| -2.601 | dc1-dist1 log | script,info networka firewall-loss start |
| -2.555 | dc1-dist2 log | script,info networka firewall-loss start |
| -2.518 | dc1-firewall log | script,info networka firewall-loss start |
| -2.480 | dc2-core1 log | script,info networka firewall-loss start |
| -2.447 | dc2-core2 log | script,info networka firewall-loss start |
| -2.422 | dc2-dist1 log | script,info networka firewall-loss start |
| -2.380 | dc2-dist2 log | script,info networka firewall-loss start |
| -2.344 | dc2-firewall log | script,info networka firewall-loss start |
| -2.333 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.126 | state | Every switch runs with spanning tree off. pass |
| -0.126 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.126 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.126 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.068 | capture | started at dc1-service:bond0 |
| -0.068 | capture | started at dc1-traffic:bond0 |
| -0.068 | capture | started at dc1-traffic:vlan390 |
| -0.068 | capture | started at dc2-service:bond0 |
| -0.068 | capture | started at dc2-traffic:bond0 |
| -0.068 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.340 | quiet window | clean |
| 4.340 | step | Baseline |
| 8.340 | step | dc1-firewall power lost |
| 8.606 | power | cutting power to dc1-firewall |
| 8.618 | dc1-traffic-to-vrrp | 32 pings lost at one ping every 100 ms, traffic stopped for 3.225 to 3.431 s, reply absent at source |
| 8.636 | dc2-traffic-to-vrrp | 31 pings lost at one ping every 100 ms, traffic stopped for 3.118 to 3.323 s, reply absent at source |
| 8.653 | dc1-core2 log | interface,info ether5 link down |
| 8.668 | dc1-core2 log | interface,info firewall link down |
| 8.689 | dc1-core1 log | interface,info firewall link down |
| 8.762 | dc1-core1 log | interface,info ether5 link down |
| 9.026 | power | dc1-firewall off and all data cables down |
| 11.855 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.052 | state | dc1-firewall power lost pass |
| 29.052 | step | dc1-firewall power restored |
| 29.125 | power | restoring power to dc1-firewall |
| 29.348 | dc1-core2 log | interface,info firewall link up |
| 29.369 | dc1-core1 log | interface,info firewall link up |
| 29.650 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 29.777 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.060 | power | dc1-firewall running and all data cables up |
| 39.723 | dc1-firewall log | system,error,critical router was rebooted without proper shutdown |
| 39.723 | dc1-firewall log | interface,info lo link up |
| 39.724 | dc1-firewall log | interface,info mgmt link up |
| 39.724 | dc1-firewall log | interface,info vlan390 link up |
| 39.724 | dc1-firewall log | interface,info cores link up |
| 39.724 | dc1-firewall log | vrrp,info vrrp390 now BACKUP |
| 39.724 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe94:5e00 via rest-api |
| 44.193 | recovery | full lab state after the power loss of dc1-firewall: fail |
| 46.446 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 46.450 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 51.377 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 67.378 | step | Power recovery |
| 70.378 | steps | last step ended |
| 73.139 | state | check after the steps: pass |
| 73.139 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 73.139 | state | Every switch runs with spanning tree off. pass |
| 73.139 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 73.139 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 73.139 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 73.139 | state | Both cables of every host are eligible in its LACP bond. pass |
| 73.139 | streams | measurement ended; captures wait for final replies |
| 73.658 | stopped | captures and streams stopped |
| 73.690 | dc1-core1 log | script,info networka firewall-loss end |
| 73.713 | dc1-core2 log | script,info networka firewall-loss end |
| 73.762 | dc1-dist1 log | script,info networka firewall-loss end |
| 73.792 | dc1-dist2 log | script,info networka firewall-loss end |
| 73.833 | dc1-firewall log | script,info networka firewall-loss end |
| 73.859 | dc2-core1 log | script,info networka firewall-loss end |
| 73.894 | dc2-core2 log | script,info networka firewall-loss end |
| 73.939 | dc2-dist1 log | script,info networka firewall-loss end |
| 73.966 | dc2-dist2 log | script,info networka firewall-loss end |
| 73.989 | dc2-firewall log | script,info networka firewall-loss end |
| 73.992 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
