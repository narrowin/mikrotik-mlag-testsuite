# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.201248 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.105438 to 0.309897 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 4 at one ping every 100 ms | 0.208017 to 0.412279 s | pass |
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
| Whole test | dc1-core1 -2.63742 to 19.7094 s, dc1-core2 -2.59868 to 19.7338 s, dc1-dist1 -2.56456 to 19.7704 s, dc1-dist2 -2.5237 to 19.7932 s, dc1-firewall -2.48324 to 19.8246 s, dc2-core1 -2.45208 to 19.8461 s, dc2-core2 -2.42124 to 19.8709 s, dc2-dist1 -2.38963 to 19.9152 s, dc2-dist2 -2.35924 to 19.9395 s, dc2-firewall -2.31605 to 19.9605 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 4.3338 to 9.35753 s | must ether4 link down | pass | 2026-12-09T18:50:07.113558+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 4.3338 to 9.35753 s | must ether4 link down | pass | 2026-12-09T18:50:06.986802+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 9.35753 to 16.4299 s | must ether4 link up | pass | 2026-12-09T18:50:12.111522+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 9.35753 to 16.4299 s | must ether4 link up | pass | 2026-12-09T18:50:11.997105+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.484 | test | dci-member-loss started in lab large-mlag |
| -2.676 | state | lab state before the test, try 1: pass |
| -2.637 | dc1-core1 log | script,info networka dci-member-loss start |
| -2.599 | dc1-core2 log | script,info networka dci-member-loss start |
| -2.565 | dc1-dist1 log | script,info networka dci-member-loss start |
| -2.524 | dc1-dist2 log | script,info networka dci-member-loss start |
| -2.483 | dc1-firewall log | script,info networka dci-member-loss start |
| -2.452 | dc2-core1 log | script,info networka dci-member-loss start |
| -2.421 | dc2-core2 log | script,info networka dci-member-loss start |
| -2.390 | dc2-dist1 log | script,info networka dci-member-loss start |
| -2.359 | dc2-dist2 log | script,info networka dci-member-loss start |
| -2.316 | dc2-firewall log | script,info networka dci-member-loss start |
| -2.315 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.129 | state | Every switch runs with spanning tree off. pass |
| -0.129 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.129 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.129 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.129 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.068 | capture | started at dc1-core1:eth3 |
| -0.068 | capture | started at dc1-service:bond0 |
| -0.068 | capture | started at dc1-traffic:bond0 |
| -0.068 | capture | started at dc1-traffic:vlan390 |
| -0.067 | capture | started at dc2-core1:eth3 |
| -0.067 | capture | started at dc2-service:bond0 |
| -0.067 | capture | started at dc2-traffic:bond0 |
| -0.067 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.334 | quiet window | clean |
| 4.334 | step | DCI member down |
| 4.357 | cable | dc1-core1:eth3 set down |
| 4.357 | cable | dc1-core1:eth3 down at both ends |
| 4.410 | dc1-core1 log | interface,info dci link down |
| 4.411 | dc2-core1 log | interface,info dci link down |
| 4.412 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, request absent at destination |
| 5.118 | dc2-core1 log | interface,info ether4 link down |
| 5.245 | dc1-core1 log | interface,info ether4 link down |
| 9.358 | step | DCI member back |
| 9.381 | cable | dc1-core1:eth3 set up |
| 9.381 | cable | dc1-core1:eth3 up at both ends |
| 9.470 | dc1-core1 log | interface,info dci link up |
| 9.471 | dc2-core1 log | interface,info dci link up |
| 9.544 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, request absent at destination |
| 9.566 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 10.128 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 10.243 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 11.785 | dc2-to-dc1-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.412 s, request absent at destination |
| 11.855 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.31 s, request absent at destination |
| 16.430 | state | DCI member back pass |
| 16.430 | steps | last step ended |
| 19.176 | state | check after the steps: pass |
| 19.176 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 19.176 | state | Every switch runs with spanning tree off. pass |
| 19.176 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 19.176 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 19.176 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 19.176 | state | Both cables of every host are eligible in its LACP bond. pass |
| 19.176 | streams | measurement ended; captures wait for final replies |
| 19.688 | stopped | captures and streams stopped |
| 19.709 | dc1-core1 log | script,info networka dci-member-loss end |
| 19.734 | dc1-core2 log | script,info networka dci-member-loss end |
| 19.770 | dc1-dist1 log | script,info networka dci-member-loss end |
| 19.793 | dc1-dist2 log | script,info networka dci-member-loss end |
| 19.825 | dc1-firewall log | script,info networka dci-member-loss end |
| 19.846 | dc2-core1 log | script,info networka dci-member-loss end |
| 19.871 | dc2-core2 log | script,info networka dci-member-loss end |
| 19.915 | dc2-dist1 log | script,info networka dci-member-loss end |
| 19.940 | dc2-dist2 log | script,info networka dci-member-loss end |
| 19.960 | dc2-firewall log | script,info networka dci-member-loss end |
| 19.963 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
