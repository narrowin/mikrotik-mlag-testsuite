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
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 29 at one ping every 100 ms | 2.91203 to 3.11901 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 29 at one ping every 100 ms | 2.91534 to 3.12104 s | pass |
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

- Data cables lost carrier and the guest was paused for 20.095 s.
- The new boot was detected at +9.873 s, with all lab checks passing at +21.131 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.428 | test | firewall-loss started in lab large-mlag |
| -2.655 | state | lab state before the test, try 1: pass |
| -2.622 | dc1-core1 log | script,info networka firewall-loss start |
| -2.584 | dc1-core2 log | script,info networka firewall-loss start |
| -2.557 | dc1-dist1 log | script,info networka firewall-loss start |
| -2.521 | dc1-dist2 log | script,info networka firewall-loss start |
| -2.481 | dc1-firewall log | script,info networka firewall-loss start |
| -2.450 | dc2-core1 log | script,info networka firewall-loss start |
| -2.414 | dc2-core2 log | script,info networka firewall-loss start |
| -2.376 | dc2-dist1 log | script,info networka firewall-loss start |
| -2.341 | dc2-dist2 log | script,info networka firewall-loss start |
| -2.314 | dc2-firewall log | script,info networka firewall-loss start |
| -2.310 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.126 | state | Every switch runs with spanning tree off. pass |
| -0.126 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.126 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.126 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.441 | quiet window | clean |
| 4.441 | step | Baseline |
| 8.441 | step | dc1-firewall power lost |
| 8.696 | power | cutting power to dc1-firewall |
| 8.711 | dc1-core2 log | interface,info firewall link down |
| 8.715 | dc2-traffic-to-vrrp | 29 pings lost at one ping every 100 ms, traffic stopped for 2.915 to 3.121 s, reply absent at source |
| 8.728 | dc1-core1 log | interface,info firewall link down |
| 8.735 | dc1-traffic-to-vrrp | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.119 s, reply absent at source |
| 9.125 | power | dc1-firewall off and all data cables down |
| 9.282 | dc1-core1 log | interface,info ether5 link down |
| 9.550 | dc1-core2 log | interface,info ether5 link down |
| 11.656 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.150 | state | dc1-firewall power lost pass |
| 29.150 | step | dc1-firewall power restored |
| 29.220 | power | restoring power to dc1-firewall |
| 29.501 | dc1-core2 log | interface,info firewall link up |
| 29.517 | dc1-core1 log | interface,info firewall link up |
| 29.557 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.142 | power | dc1-firewall running and all data cables up |
| 30.280 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 39.691 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe60:600 via rest-api |
| 43.239 | recovery | full lab state after the power loss of dc1-firewall: fail |
| 45.456 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 45.459 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 50.351 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 66.352 | step | Power recovery |
| 69.352 | steps | last step ended |
| 72.119 | state | check after the steps: pass |
| 72.119 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 72.119 | state | Every switch runs with spanning tree off. pass |
| 72.119 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 72.119 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 72.119 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 72.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| 72.119 | streams | measurement ended; captures wait for final replies |
| 72.630 | stopped | captures and streams stopped |
| 72.654 | dc1-core1 log | script,info networka firewall-loss end |
| 72.679 | dc1-core2 log | script,info networka firewall-loss end |
| 72.702 | dc1-dist1 log | script,info networka firewall-loss end |
| 72.724 | dc1-dist2 log | script,info networka firewall-loss end |
| 72.747 | dc1-firewall log | script,info networka firewall-loss end |
| 72.784 | dc2-core1 log | script,info networka firewall-loss end |
| 72.812 | dc2-core2 log | script,info networka firewall-loss end |
| 72.845 | dc2-dist1 log | script,info networka firewall-loss end |
| 72.866 | dc2-dist2 log | script,info networka firewall-loss end |
| 72.888 | dc2-firewall log | script,info networka firewall-loss end |
| 72.890 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
