# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.200881 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.104021 to 0.312026 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 4 at one ping every 100 ms | 0.105921 to 0.31588 s | pass |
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

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 86 frames (43 from 52:54:00:39:71:01, 43 from 52:54:00:53:c3:01), most in 10 s: 50, from -0.089378 s (before the quiet window), most in 1 s: 8 · pass.
- dc1-core2:eth1 · 86 frames (43 from 52:54:00:39:71:01, 43 from 52:54:00:53:c3:01), most in 10 s: 50, from -0.08937 s (before the quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 82 frames (41 from 52:54:00:68:37:01, 41 from 52:54:00:d1:f2:01), most in 10 s: 50, from 1.17466 s (quiet window), most in 1 s: 8 · pass.
- dc1-dist2:eth1 · 82 frames (41 from 52:54:00:68:37:01, 41 from 52:54:00:d1:f2:01), most in 10 s: 50, from 1.17466 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 86 frames (43 from 52:54:00:4c:a6:01, 43 from 52:54:00:f1:2c:01), most in 10 s: 52, from 2.48891 s (quiet window), most in 1 s: 8 · pass.
- dc2-core2:eth1 · 86 frames (43 from 52:54:00:4c:a6:01, 43 from 52:54:00:f1:2c:01), most in 10 s: 52, from 2.4889 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 78 frames (39 from 52:54:00:15:4d:01, 39 from 52:54:00:99:ba:01), most in 10 s: 48, from 6.12341 s (DCI member down), most in 1 s: 8 · pass.
- dc2-dist2:eth1 · 78 frames (39 from 52:54:00:15:4d:01, 39 from 52:54:00:99:ba:01), most in 10 s: 48, from 6.12342 s (DCI member down), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.724399 to 17.9617 s, dc1-core2 -0.692216 to 17.9906 s, dc1-dist1 -0.660378 to 18.0299 s, dc1-dist2 -0.618645 to 18.0578 s, dc1-firewall -0.59129 to 18.0845 s, dc2-core1 -0.556301 to 18.1089 s, dc2-core2 -0.524513 to 18.1476 s, dc2-dist1 -0.487344 to 18.1813 s, dc2-dist2 -0.447898 to 18.2162 s, dc2-firewall -0.396265 to 18.2431 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 4.41746 to 9.44023 s | must ether4 link down | pass | 2026-12-26T11:35:48.475884+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 4.41746 to 9.44023 s | must ether4 link down | pass | 2026-12-26T11:35:48.078746+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 9.44023 to 16.5241 s | must ether4 link up | pass | 2026-12-26T11:35:53.482856+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 9.44023 to 16.5241 s | must ether4 link up | pass | 2026-12-26T11:35:53.078146+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.423 | test | dci-member-loss started in lab large-mlag |
| -0.744 | state | lab state before the test, try 1: pass |
| -0.724 | dc1-core1 log | script,info networka dci-member-loss start |
| -0.692 | dc1-core2 log | script,info networka dci-member-loss start |
| -0.660 | dc1-dist1 log | script,info networka dci-member-loss start |
| -0.619 | dc1-dist2 log | script,info networka dci-member-loss start |
| -0.591 | dc1-firewall log | script,info networka dci-member-loss start |
| -0.556 | dc2-core1 log | script,info networka dci-member-loss start |
| -0.525 | dc2-core2 log | script,info networka dci-member-loss start |
| -0.487 | dc2-dist1 log | script,info networka dci-member-loss start |
| -0.448 | dc2-dist2 log | script,info networka dci-member-loss start |
| -0.396 | dc2-firewall log | script,info networka dci-member-loss start |
| -0.395 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.137 | state | check before the steps: pass |
| -0.137 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.137 | state | Every switch runs with spanning tree off. pass |
| -0.137 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.137 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.137 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.137 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.118 | capture | started at dc1-core1:eth1 |
| -0.118 | capture | started at dc1-core1:eth3 |
| -0.118 | capture | started at dc1-core2:eth1 |
| -0.118 | capture | started at dc1-dist1:eth1 |
| -0.118 | capture | started at dc1-dist2:eth1 |
| -0.118 | capture | started at dc1-service:bond0 |
| -0.117 | capture | started at dc1-traffic:bond0 |
| -0.117 | capture | started at dc2-core1:eth1 |
| -0.117 | capture | started at dc2-core1:eth3 |
| -0.067 | capture | started at dc1-traffic:vlan390 |
| -0.067 | capture | started at dc2-core2:eth1 |
| -0.067 | capture | started at dc2-dist1:eth1 |
| -0.067 | capture | started at dc2-dist2:eth1 |
| -0.067 | capture | started at dc2-service:bond0 |
| -0.067 | capture | started at dc2-traffic:bond0 |
| -0.067 | capture | started at dc2-traffic:vlan390 |
| -0.013 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.009 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.417 | quiet window | clean |
| 4.417 | step | DCI member down |
| 4.440 | cable | dc1-core1:eth3 set down |
| 4.440 | cable | dc1-core1:eth3 down at both ends |
| 4.470 | dc1-core1 log | interface,info dci link down |
| 4.488 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, request absent at destination |
| 4.517 | dc2-core1 log | interface,info dci link down |
| 4.648 | dc2-core1 log | interface,info ether4 link down |
| 5.046 | dc1-core1 log | interface,info ether4 link down |
| 9.440 | step | DCI member back |
| 9.463 | cable | dc1-core1:eth3 set up |
| 9.463 | cable | dc1-core1:eth3 up at both ends |
| 9.467 | dc2-core1 log | interface,info dci link up |
| 9.506 | dc2-to-dc1-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.31 s, request absent at destination |
| 9.530 | dc1-core1 log | interface,info dci link up |
| 9.548 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, request absent at destination |
| 9.648 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 10.053 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 11.932 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 11.988 | dc2-to-dc1-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.316 s, request absent at destination |
| 16.524 | state | DCI member back pass |
| 16.524 | steps | last step ended |
| 17.408 | state | check after the steps: pass |
| 17.408 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 17.408 | state | Every switch runs with spanning tree off. pass |
| 17.408 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 17.408 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 17.408 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 17.408 | state | Both cables of every host are eligible in its LACP bond. pass |
| 17.409 | streams | measurement ended; captures wait for final replies |
| 17.924 | stopped | captures and streams stopped |
| 17.962 | dc1-core1 log | script,info networka dci-member-loss end |
| 17.991 | dc1-core2 log | script,info networka dci-member-loss end |
| 18.030 | dc1-dist1 log | script,info networka dci-member-loss end |
| 18.058 | dc1-dist2 log | script,info networka dci-member-loss end |
| 18.084 | dc1-firewall log | script,info networka dci-member-loss end |
| 18.109 | dc2-core1 log | script,info networka dci-member-loss end |
| 18.148 | dc2-core2 log | script,info networka dci-member-loss end |
| 18.181 | dc2-dist1 log | script,info networka dci-member-loss end |
| 18.216 | dc2-dist2 log | script,info networka dci-member-loss end |
| 18.243 | dc2-firewall log | script,info networka dci-member-loss end |
| 18.246 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
