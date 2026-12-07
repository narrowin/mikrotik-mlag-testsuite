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
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 34 at one ping every 100 ms | 3.43201 to 3.64 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 34 at one ping every 100 ms | 3.43549 to 3.64 s | pass |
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

- Data cables lost carrier and the guest was paused for 20.093 s.
- The new boot was detected at +24.445 s, with all lab checks passing at +35.830 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.380 | test | firewall-loss started in lab large-mlag |
| -2.609 | state | lab state before the test, try 1: pass |
| -2.582 | dc1-core1 log | script,info networka firewall-loss start |
| -2.554 | dc1-core2 log | script,info networka firewall-loss start |
| -2.515 | dc1-dist1 log | script,info networka firewall-loss start |
| -2.489 | dc1-dist2 log | script,info networka firewall-loss start |
| -2.465 | dc1-firewall log | script,info networka firewall-loss start |
| -2.427 | dc2-core1 log | script,info networka firewall-loss start |
| -2.386 | dc2-core2 log | script,info networka firewall-loss start |
| -2.346 | dc2-dist1 log | script,info networka firewall-loss start |
| -2.318 | dc2-dist2 log | script,info networka firewall-loss start |
| -2.278 | dc2-firewall log | script,info networka firewall-loss start |
| -2.270 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.127 | state | Every switch runs with spanning tree off. pass |
| -0.127 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.127 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.127 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.015 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.418 | quiet window | clean |
| 4.419 | step | Baseline |
| 8.419 | step | dc1-firewall power lost |
| 8.677 | power | cutting power to dc1-firewall |
| 8.730 | dc2-traffic-to-vrrp | 34 pings lost at one ping every 100 ms, traffic stopped for 3.435 to 3.64 s, reply absent at source |
| 8.733 | dc1-traffic-to-vrrp | 34 pings lost at one ping every 100 ms, traffic stopped for 3.432 to 3.64 s, reply absent at source |
| 8.740 | dc1-core1 log | interface,info firewall link down |
| 8.746 | dc1-core2 log | interface,info firewall link down |
| 9.293 | power | dc1-firewall off and all data cables down |
| 9.621 | dc1-core2 log | interface,info ether5 link down |
| 9.685 | dc1-core1 log | interface,info ether5 link down |
| 12.168 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.317 | state | dc1-firewall power lost pass |
| 29.317 | step | dc1-firewall power restored |
| 29.386 | power | restoring power to dc1-firewall |
| 29.751 | dc1-core1 log | interface,info firewall link up |
| 29.756 | dc1-core2 log | interface,info firewall link up |
| 30.560 | power | dc1-firewall running and all data cables up |
| 30.639 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.677 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 53.017 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe0e:3b00 via rest-api |
| 56.623 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 56.627 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 58.024 | recovery | full lab state after the power loss of dc1-firewall: error |
| 65.216 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 81.216 | step | Power recovery |
| 84.216 | steps | last step ended |
| 86.984 | state | check after the steps: pass |
| 86.984 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 86.984 | state | Every switch runs with spanning tree off. pass |
| 86.984 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 86.984 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 86.984 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 86.984 | state | Both cables of every host are eligible in its LACP bond. pass |
| 86.985 | streams | measurement ended; captures wait for final replies |
| 87.499 | stopped | captures and streams stopped |
| 87.520 | dc1-core1 log | script,info networka firewall-loss end |
| 87.541 | dc1-core2 log | script,info networka firewall-loss end |
| 87.565 | dc1-dist1 log | script,info networka firewall-loss end |
| 87.587 | dc1-dist2 log | script,info networka firewall-loss end |
| 87.610 | dc1-firewall log | script,info networka firewall-loss end |
| 87.631 | dc2-core1 log | script,info networka firewall-loss end |
| 87.654 | dc2-core2 log | script,info networka firewall-loss end |
| 87.685 | dc2-dist1 log | script,info networka firewall-loss end |
| 87.712 | dc2-dist2 log | script,info networka firewall-loss end |
| 87.737 | dc2-firewall log | script,info networka firewall-loss end |
| 87.738 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
