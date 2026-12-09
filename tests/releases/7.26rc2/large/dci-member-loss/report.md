# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.204189 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.206868 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.211713 to 0.417007 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.210793 to 0.414998 s | pass |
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
| Whole test | dc1-core1 -2.6422 to 19.8856 s, dc1-core2 -2.60482 to 19.913 s, dc1-dist1 -2.57167 to 19.9387 s, dc1-dist2 -2.54427 to 19.9715 s, dc1-firewall -2.50419 to 20.0101 s, dc2-core1 -2.46743 to 20.039 s, dc2-core2 -2.43544 to 20.0617 s, dc2-dist1 -2.39252 to 20.0906 s, dc2-dist2 -2.36599 to 20.1246 s, dc2-firewall -2.32891 to 20.1491 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 4.44687 to 9.47382 s | must ether4 link down | pass | 2026-12-09T17:43:18.098624+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 4.44687 to 9.47382 s | must ether4 link down | pass | 2026-12-09T17:43:18.707394+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 9.47382 to 16.5601 s | must ether4 link up | pass | 2026-12-09T17:43:23.094903+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 9.47382 to 16.5601 s | must ether4 link up | pass | 2026-12-09T17:43:23.724844+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.416 | test | dci-member-loss started in lab large-mlag |
| -2.672 | state | lab state before the test, try 1: pass |
| -2.642 | dc1-core1 log | script,info networka dci-member-loss start |
| -2.605 | dc1-core2 log | script,info networka dci-member-loss start |
| -2.572 | dc1-dist1 log | script,info networka dci-member-loss start |
| -2.544 | dc1-dist2 log | script,info networka dci-member-loss start |
| -2.504 | dc1-firewall log | script,info networka dci-member-loss start |
| -2.467 | dc2-core1 log | script,info networka dci-member-loss start |
| -2.435 | dc2-core2 log | script,info networka dci-member-loss start |
| -2.393 | dc2-dist1 log | script,info networka dci-member-loss start |
| -2.366 | dc2-dist2 log | script,info networka dci-member-loss start |
| -2.329 | dc2-firewall log | script,info networka dci-member-loss start |
| -2.321 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.130 | state | Every switch runs with spanning tree off. pass |
| -0.130 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.130 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.130 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.119 | capture | started at dc1-core1:eth3 |
| -0.119 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-core1:eth3 |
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
| 4.447 | quiet window | clean |
| 4.447 | step | DCI member down |
| 4.473 | cable | dc1-core1:eth3 set down |
| 4.474 | cable | dc1-core1:eth3 down at both ends |
| 4.487 | dc1-core1 log | interface,info dci link down |
| 4.500 | dc1-core1 log | interface,info ether4 link down |
| 4.522 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 4.559 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 4.563 | dc2-core1 log | interface,info dci link down |
| 5.109 | dc2-core1 log | interface,info ether4 link down |
| 9.474 | step | DCI member back |
| 9.496 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 9.497 | cable | dc1-core1:eth3 set up |
| 9.498 | cable | dc1-core1:eth3 up at both ends |
| 9.513 | dc2-core1 log | interface,info dci link up |
| 9.547 | dc1-core1 log | interface,info dci link up |
| 10.126 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 11.862 | dc1-to-dc2-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.212 to 0.417 s, request absent at destination |
| 11.919 | dc2-to-dc1-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.211 to 0.415 s, request absent at destination |
| 16.560 | state | DCI member back pass |
| 16.560 | steps | last step ended |
| 19.351 | state | check after the steps: pass |
| 19.351 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 19.351 | state | Every switch runs with spanning tree off. pass |
| 19.351 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 19.351 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 19.351 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 19.351 | state | Both cables of every host are eligible in its LACP bond. pass |
| 19.351 | streams | measurement ended; captures wait for final replies |
| 19.864 | stopped | captures and streams stopped |
| 19.886 | dc1-core1 log | script,info networka dci-member-loss end |
| 19.913 | dc1-core2 log | script,info networka dci-member-loss end |
| 19.939 | dc1-dist1 log | script,info networka dci-member-loss end |
| 19.971 | dc1-dist2 log | script,info networka dci-member-loss end |
| 20.010 | dc1-firewall log | script,info networka dci-member-loss end |
| 20.039 | dc2-core1 log | script,info networka dci-member-loss end |
| 20.062 | dc2-core2 log | script,info networka dci-member-loss end |
| 20.091 | dc2-dist1 log | script,info networka dci-member-loss end |
| 20.125 | dc2-dist2 log | script,info networka dci-member-loss end |
| 20.149 | dc2-firewall log | script,info networka dci-member-loss end |
| 20.150 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
