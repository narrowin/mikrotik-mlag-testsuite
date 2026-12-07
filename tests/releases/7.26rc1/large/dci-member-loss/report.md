# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.206765 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.208034 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 5 at one ping every 100 ms | 0.210454 to 0.415143 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 5 at one ping every 100 ms | 0.206534 to 0.410938 s | pass |
| DCI member back | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |

**DCI member back state** · pass
- Both ends of the returned member are synchronized, collecting and distributing. · pass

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

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -2.69099 to 19.9205 s, dc1-core2 -2.65033 to 19.9429 s, dc1-dist1 -2.60094 to 19.9639 s, dc1-dist2 -2.57001 to 19.9901 s, dc1-firewall -2.52633 to 20.0302 s, dc2-core1 -2.49119 to 20.0697 s, dc2-core2 -2.44277 to 20.1027 s, dc2-dist1 -2.40559 to 20.1521 s, dc2-dist2 -2.36074 to 20.197 s, dc2-firewall -2.32631 to 20.2245 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 4.5437 to 9.57778 s | must ether4 link down | pass | 2026-12-07T17:38:38.170899+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 4.5437 to 9.57778 s | must ether4 link down | pass | 2026-12-07T17:38:38.150917+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 9.57778 to 16.6716 s | must ether4 link up | pass | 2026-12-07T17:38:43.173188+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 9.57778 to 16.6716 s | must ether4 link up | pass | 2026-12-07T17:38:43.149942+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.702 | test | dci-member-loss started in lab large-mlag |
| -2.730 | state | lab state before the test, try 1: pass |
| -2.691 | dc1-core1 log | script,info networka dci-member-loss start |
| -2.650 | dc1-core2 log | script,info networka dci-member-loss start |
| -2.601 | dc1-dist1 log | script,info networka dci-member-loss start |
| -2.570 | dc1-dist2 log | script,info networka dci-member-loss start |
| -2.526 | dc1-firewall log | script,info networka dci-member-loss start |
| -2.491 | dc2-core1 log | script,info networka dci-member-loss start |
| -2.443 | dc2-core2 log | script,info networka dci-member-loss start |
| -2.406 | dc2-dist1 log | script,info networka dci-member-loss start |
| -2.361 | dc2-dist2 log | script,info networka dci-member-loss start |
| -2.326 | dc2-firewall log | script,info networka dci-member-loss start |
| -2.325 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.144 | state | check before the steps: pass |
| -0.144 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.144 | state | Every switch runs with spanning tree off. pass |
| -0.144 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.144 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.144 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.144 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.128 | capture | started at dc1-core1:eth3 |
| -0.127 | capture | started at dc1-service:bond0 |
| -0.125 | capture | started at dc1-traffic:bond0 |
| -0.074 | capture | started at dc1-traffic:vlan390 |
| -0.074 | capture | started at dc2-core1:eth3 |
| -0.074 | capture | started at dc2-service:bond0 |
| -0.074 | capture | started at dc2-traffic:bond0 |
| -0.074 | capture | started at dc2-traffic:vlan390 |
| -0.019 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.014 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.010 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.544 | quiet window | clean |
| 4.544 | step | DCI member down |
| 4.577 | cable | dc1-core1:eth3 set down |
| 4.578 | cable | dc1-core1:eth3 down at both ends |
| 4.592 | dc2-core1 log | interface,info dci link down |
| 4.621 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 4.628 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 4.632 | dc1-core1 log | interface,info dci link down |
| 4.733 | dc2-core1 log | interface,info ether4 link down |
| 4.753 | dc1-core1 log | interface,info ether4 link down |
| 9.578 | step | DCI member back |
| 9.608 | cable | dc1-core1:eth3 set up |
| 9.608 | cable | dc1-core1:eth3 up at both ends |
| 9.652 | dc2-core1 log | interface,info dci link up |
| 9.668 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.313 s, reply absent at source, request absent at destination |
| 9.677 | dc2-to-dc1-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.311 s, request absent at destination |
| 9.692 | dc1-core1 log | interface,info dci link up |
| 9.732 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 9.755 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 12.094 | dc1-to-dc2-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.21 to 0.415 s, request absent at destination |
| 12.097 | dc2-to-dc1-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.411 s, request absent at destination |
| 16.672 | state | DCI member back pass |
| 16.672 | steps | last step ended |
| 19.386 | state | check after the steps: pass |
| 19.386 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 19.386 | state | Every switch runs with spanning tree off. pass |
| 19.386 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 19.386 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 19.386 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 19.386 | state | Both cables of every host are eligible in its LACP bond. pass |
| 19.387 | streams | measurement ended; captures wait for final replies |
| 19.898 | stopped | captures and streams stopped |
| 19.920 | dc1-core1 log | script,info networka dci-member-loss end |
| 19.943 | dc1-core2 log | script,info networka dci-member-loss end |
| 19.964 | dc1-dist1 log | script,info networka dci-member-loss end |
| 19.990 | dc1-dist2 log | script,info networka dci-member-loss end |
| 20.030 | dc1-firewall log | script,info networka dci-member-loss end |
| 20.070 | dc2-core1 log | script,info networka dci-member-loss end |
| 20.103 | dc2-core2 log | script,info networka dci-member-loss end |
| 20.152 | dc2-dist1 log | script,info networka dci-member-loss end |
| 20.197 | dc2-dist2 log | script,info networka dci-member-loss end |
| 20.225 | dc2-firewall log | script,info networka dci-member-loss end |
| 20.226 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
