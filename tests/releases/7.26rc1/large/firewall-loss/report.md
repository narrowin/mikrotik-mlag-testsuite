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
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 28 at one ping every 100 ms | 2.81124 to 3.016 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 28 at one ping every 100 ms | 2.80981 to 3.01463 s | pass |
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

- Data cables lost carrier and the guest was paused for 20.118 s.
- The new boot was detected at +16.291 s, with all lab checks passing at +27.747 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.607 | test | firewall-loss started in lab large-mlag |
| -2.691 | state | lab state before the test, try 1: pass |
| -2.659 | dc1-core1 log | script,info networka firewall-loss start |
| -2.632 | dc1-core2 log | script,info networka firewall-loss start |
| -2.597 | dc1-dist1 log | script,info networka firewall-loss start |
| -2.566 | dc1-dist2 log | script,info networka firewall-loss start |
| -2.528 | dc1-firewall log | script,info networka firewall-loss start |
| -2.476 | dc2-core1 log | script,info networka firewall-loss start |
| -2.424 | dc2-core2 log | script,info networka firewall-loss start |
| -2.390 | dc2-dist1 log | script,info networka firewall-loss start |
| -2.355 | dc2-dist2 log | script,info networka firewall-loss start |
| -2.316 | dc2-firewall log | script,info networka firewall-loss start |
| -2.308 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.133 | state | check before the steps: pass |
| -0.133 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.133 | state | Every switch runs with spanning tree off. pass |
| -0.133 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.133 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.133 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.133 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.074 | capture | started at dc1-service:bond0 |
| -0.074 | capture | started at dc1-traffic:bond0 |
| -0.074 | capture | started at dc1-traffic:vlan390 |
| -0.074 | capture | started at dc2-service:bond0 |
| -0.074 | capture | started at dc2-traffic:bond0 |
| -0.074 | capture | started at dc2-traffic:vlan390 |
| -0.019 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.015 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.010 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.006 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.005 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.004 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.579 | quiet window | clean |
| 4.579 | step | Baseline |
| 8.579 | step | dc1-firewall power lost |
| 8.882 | power | cutting power to dc1-firewall |
| 8.910 | dc1-core2 log | interface,info firewall link down |
| 8.912 | dc1-core1 log | interface,info firewall link down |
| 8.932 | dc1-traffic-to-vrrp | 28 pings lost at one ping every 100 ms, traffic stopped for 2.811 to 3.016 s, reply absent at source |
| 8.949 | dc2-traffic-to-vrrp | 28 pings lost at one ping every 100 ms, traffic stopped for 2.81 to 3.015 s, reply absent at source |
| 9.088 | dc1-core1 log | interface,info ether5 link down |
| 9.407 | power | dc1-firewall off and all data cables down |
| 9.763 | dc1-core2 log | interface,info ether5 link down |
| 11.777 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.432 | state | dc1-firewall power lost pass |
| 29.432 | step | dc1-firewall power restored |
| 29.525 | power | restoring power to dc1-firewall |
| 29.811 | dc1-core2 log | interface,info firewall link up |
| 29.815 | dc1-core1 log | interface,info firewall link up |
| 30.090 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.573 | power | dc1-firewall running and all data cables up |
| 30.792 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 48.285 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 48.289 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 50.160 | recovery | full lab state after the power loss of dc1-firewall: error |
| 57.272 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 73.272 | step | Power recovery |
| 76.273 | steps | last step ended |
| 79.037 | state | check after the steps: pass |
| 79.037 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 79.037 | state | Every switch runs with spanning tree off. pass |
| 79.037 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 79.037 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 79.037 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 79.037 | state | Both cables of every host are eligible in its LACP bond. pass |
| 79.038 | streams | measurement ended; captures wait for final replies |
| 79.549 | stopped | captures and streams stopped |
| 79.579 | dc1-core1 log | script,info networka firewall-loss end |
| 79.604 | dc1-core2 log | script,info networka firewall-loss end |
| 79.627 | dc1-dist1 log | script,info networka firewall-loss end |
| 79.650 | dc1-dist2 log | script,info networka firewall-loss end |
| 79.676 | dc1-firewall log | script,info networka firewall-loss end |
| 79.700 | dc2-core1 log | script,info networka firewall-loss end |
| 79.725 | dc2-core2 log | script,info networka firewall-loss end |
| 79.747 | dc2-dist1 log | script,info networka firewall-loss end |
| 79.790 | dc2-dist2 log | script,info networka firewall-loss end |
| 79.818 | dc2-firewall log | script,info networka firewall-loss end |
| 79.824 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
