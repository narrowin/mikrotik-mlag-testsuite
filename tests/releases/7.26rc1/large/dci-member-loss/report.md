# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 5 at one ping every 100 ms | 0.211059 to 0.415154 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 5 at one ping every 100 ms | 0.207169 to 0.412384 s | pass |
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
| Whole test | dc1-core1 -2.62052 to 19.8055 s, dc1-core2 -2.59057 to 19.8324 s, dc1-dist1 -2.54923 to 19.8546 s, dc1-dist2 -2.50976 to 19.8775 s, dc1-firewall -2.47389 to 19.8988 s, dc2-core1 -2.43948 to 19.9227 s, dc2-core2 -2.39445 to 19.9514 s, dc2-dist1 -2.3538 to 19.9783 s, dc2-dist2 -2.31826 to 20.019 s, dc2-firewall -2.27691 to 20.0581 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 4.43612 to 9.4613 s | must ether4 link down | pass | 2026-12-07T21:10:11.933420+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 4.43612 to 9.4613 s | must ether4 link down | pass | 2026-12-07T21:10:12.608662+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 9.4613 to 16.5323 s | must ether4 link up | pass | 2026-12-07T21:10:16.931005+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 9.4613 to 16.5323 s | must ether4 link up | pass | 2026-12-07T21:10:17.616794+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.413 | test | dci-member-loss started in lab large-mlag |
| -2.660 | state | lab state before the test, try 1: pass |
| -2.621 | dc1-core1 log | script,info networka dci-member-loss start |
| -2.591 | dc1-core2 log | script,info networka dci-member-loss start |
| -2.549 | dc1-dist1 log | script,info networka dci-member-loss start |
| -2.510 | dc1-dist2 log | script,info networka dci-member-loss start |
| -2.474 | dc1-firewall log | script,info networka dci-member-loss start |
| -2.439 | dc2-core1 log | script,info networka dci-member-loss start |
| -2.394 | dc2-core2 log | script,info networka dci-member-loss start |
| -2.354 | dc2-dist1 log | script,info networka dci-member-loss start |
| -2.318 | dc2-dist2 log | script,info networka dci-member-loss start |
| -2.277 | dc2-firewall log | script,info networka dci-member-loss start |
| -2.272 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.129 | state | Every switch runs with spanning tree off. pass |
| -0.129 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.129 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.129 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.129 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at dc1-core1:eth3 |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-core1:eth3 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.015 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.436 | quiet window | clean |
| 4.436 | step | DCI member down |
| 4.461 | cable | dc1-core1:eth3 set down |
| 4.461 | cable | dc1-core1:eth3 down at both ends |
| 4.465 | dc2-core1 log | interface,info dci link down |
| 4.493 | dc1-core1 log | interface,info dci link down |
| 4.556 | dc1-core1 log | interface,info ether4 link down |
| 5.231 | dc2-core1 log | interface,info ether4 link down |
| 9.461 | step | DCI member back |
| 9.485 | cable | dc1-core1:eth3 set up |
| 9.485 | cable | dc1-core1:eth3 up at both ends |
| 9.525 | dc2-core1 log | interface,info dci link up |
| 9.535 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.308 s, reply absent at source, request absent at destination |
| 9.548 | dc2-to-dc1-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.312 s, request absent at destination |
| 9.553 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 9.553 | dc1-core1 log | interface,info dci link up |
| 10.239 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 11.860 | dc1-to-dc2-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.211 to 0.415 s, request absent at destination |
| 11.896 | dc2-to-dc1-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.412 s, request absent at destination |
| 16.532 | state | DCI member back pass |
| 16.532 | steps | last step ended |
| 19.265 | state | check after the steps: pass |
| 19.265 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 19.265 | state | Every switch runs with spanning tree off. pass |
| 19.265 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 19.265 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 19.265 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 19.265 | state | Both cables of every host are eligible in its LACP bond. pass |
| 19.265 | streams | measurement ended; captures wait for final replies |
| 19.779 | stopped | captures and streams stopped |
| 19.805 | dc1-core1 log | script,info networka dci-member-loss end |
| 19.832 | dc1-core2 log | script,info networka dci-member-loss end |
| 19.855 | dc1-dist1 log | script,info networka dci-member-loss end |
| 19.877 | dc1-dist2 log | script,info networka dci-member-loss end |
| 19.899 | dc1-firewall log | script,info networka dci-member-loss end |
| 19.923 | dc2-core1 log | script,info networka dci-member-loss end |
| 19.951 | dc2-core2 log | script,info networka dci-member-loss end |
| 19.978 | dc2-dist1 log | script,info networka dci-member-loss end |
| 20.019 | dc2-dist2 log | script,info networka dci-member-loss end |
| 20.058 | dc2-firewall log | script,info networka dci-member-loss end |
| 20.064 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
