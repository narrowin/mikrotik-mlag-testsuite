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
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 30 at one ping every 100 ms | 3.01871 to 3.22396 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 30 at one ping every 100 ms | 3.01833 to 3.22297 s | pass |
| dc1-firewall power restored | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 1 at one ping every 100 ms | 0 to 0.208002 s | pass |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**dc1-firewall power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

**Power loss of dc1-firewall** · pass

- Data cables lost carrier and the guest was paused for 20.111 s.
- The new boot was detected at +24.183 s, with all lab checks passing at +28.336 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.475 | test | firewall-loss started in lab large-mlag |
| -0.763 | state | lab state before the test, try 1: pass |
| -0.733 | dc1-core1 log | script,info networka firewall-loss start |
| -0.704 | dc1-core2 log | script,info networka firewall-loss start |
| -0.664 | dc1-dist1 log | script,info networka firewall-loss start |
| -0.634 | dc1-dist2 log | script,info networka firewall-loss start |
| -0.612 | dc1-firewall log | script,info networka firewall-loss start |
| -0.573 | dc2-core1 log | script,info networka firewall-loss start |
| -0.532 | dc2-core2 log | script,info networka firewall-loss start |
| -0.491 | dc2-dist1 log | script,info networka firewall-loss start |
| -0.439 | dc2-dist2 log | script,info networka firewall-loss start |
| -0.395 | dc2-firewall log | script,info networka firewall-loss start |
| -0.390 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.125 | state | Every switch runs with spanning tree off. pass |
| -0.125 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.125 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.125 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.354 | quiet window | clean |
| 4.354 | step | Baseline |
| 8.354 | step | dc1-firewall power lost |
| 8.667 | power | cutting power to dc1-firewall |
| 8.698 | dc1-core1 log | interface,info firewall link down |
| 8.708 | dc1-core2 log | interface,info firewall link down |
| 8.731 | dc1-traffic-to-vrrp | 30 pings lost at one ping every 100 ms, traffic stopped for 3.019 to 3.224 s, reply absent at source |
| 8.731 | dc2-traffic-to-vrrp | 30 pings lost at one ping every 100 ms, traffic stopped for 3.018 to 3.223 s, reply absent at source |
| 9.111 | power | dc1-firewall off and all data cables down |
| 9.158 | dc1-core1 log | interface,info ether5 link down |
| 9.596 | dc1-core2 log | interface,info ether5 link down |
| 11.820 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.156 | state | dc1-firewall power lost pass |
| 29.156 | step | dc1-firewall power restored |
| 29.222 | power | restoring power to dc1-firewall |
| 29.488 | dc1-core1 log | interface,info firewall link up |
| 29.497 | dc1-core2 log | interface,info firewall link up |
| 29.617 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.123 | power | dc1-firewall running and all data cables up |
| 30.186 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 52.779 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe10:9a00 via rest-api |
| 55.418 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 55.420 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 55.429 | dc2-traffic-to-vrrp | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 57.558 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 73.558 | step | Power recovery |
| 76.559 | steps | last step ended |
| 77.458 | state | check after the steps: pass |
| 77.458 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 77.458 | state | Every switch runs with spanning tree off. pass |
| 77.458 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 77.458 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 77.458 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 77.458 | state | Both cables of every host are eligible in its LACP bond. pass |
| 77.458 | streams | measurement ended; captures wait for final replies |
| 77.971 | stopped | captures and streams stopped |
| 77.996 | dc1-core1 log | script,info networka firewall-loss end |
| 78.026 | dc1-core2 log | script,info networka firewall-loss end |
| 78.070 | dc1-dist1 log | script,info networka firewall-loss end |
| 78.115 | dc1-dist2 log | script,info networka firewall-loss end |
| 78.140 | dc1-firewall log | script,info networka firewall-loss end |
| 78.170 | dc2-core1 log | script,info networka firewall-loss end |
| 78.198 | dc2-core2 log | script,info networka firewall-loss end |
| 78.229 | dc2-dist1 log | script,info networka firewall-loss end |
| 78.263 | dc2-dist2 log | script,info networka firewall-loss end |
| 78.296 | dc2-firewall log | script,info networka firewall-loss end |
| 78.297 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
