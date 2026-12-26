# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.202678 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.206491 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.103773 to 0.308224 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.101296 to 0.306647 s | pass |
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
- dc1-core1:eth1 · 82 frames (41 from 52:54:00:c7:f5:01, 41 from 52:54:00:dd:4a:01), most in 10 s: 54, from 4.36275 s (DCI member down), most in 1 s: 12 · pass.
- dc1-core2:eth1 · 82 frames (41 from 52:54:00:c7:f5:01, 41 from 52:54:00:dd:4a:01), most in 10 s: 54, from 4.36275 s (DCI member down), most in 1 s: 12 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 84 frames (42 from 52:54:00:94:ed:01, 42 from 52:54:00:fa:74:01), most in 10 s: 48, from 0.719535 s (quiet window), most in 1 s: 10 · pass.
- dc1-dist2:eth1 · 84 frames (42 from 52:54:00:94:ed:01, 42 from 52:54:00:fa:74:01), most in 10 s: 48, from 0.719529 s (quiet window), most in 1 s: 10 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 84 frames (42 from 52:54:00:59:f4:01, 42 from 52:54:00:9c:7e:01), most in 10 s: 52, from 1.45206 s (quiet window), most in 1 s: 8 · pass.
- dc2-core2:eth1 · 84 frames (42 from 52:54:00:59:f4:01, 42 from 52:54:00:9c:7e:01), most in 10 s: 52, from 1.45207 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 84 frames (42 from 52:54:00:3c:c8:01, 42 from 52:54:00:d7:9d:01), most in 10 s: 50, from 5.19006 s (DCI member down), most in 1 s: 10 · pass.
- dc2-dist2:eth1 · 84 frames (42 from 52:54:00:3c:c8:01, 42 from 52:54:00:d7:9d:01), most in 10 s: 50, from 5.19005 s (DCI member down), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.728738 to 17.8818 s, dc1-core2 -0.700984 to 17.9135 s, dc1-dist1 -0.666879 to 17.9675 s, dc1-dist2 -0.636645 to 17.9983 s, dc1-firewall -0.6072 to 18.0213 s, dc2-core1 -0.574738 to 18.0614 s, dc2-core2 -0.53389 to 18.0907 s, dc2-dist1 -0.495198 to 18.1291 s, dc2-dist2 -0.449184 to 18.1699 s, dc2-firewall -0.406287 to 18.2052 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 4.32822 to 9.34801 s | must ether4 link down | pass | 2026-12-26T12:31:27.794003+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 4.32822 to 9.34801 s | must ether4 link down | pass | 2026-12-26T12:31:27.934123+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 9.34801 to 16.4313 s | must ether4 link up | pass | 2026-12-26T12:31:32.796164+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 9.34801 to 16.4313 s | must ether4 link up | pass | 2026-12-26T12:31:32.933645+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.475 | test | dci-member-loss started in lab large-mlag |
| -0.753 | state | lab state before the test, try 1: pass |
| -0.729 | dc1-core1 log | script,info networka dci-member-loss start |
| -0.701 | dc1-core2 log | script,info networka dci-member-loss start |
| -0.667 | dc1-dist1 log | script,info networka dci-member-loss start |
| -0.637 | dc1-dist2 log | script,info networka dci-member-loss start |
| -0.607 | dc1-firewall log | script,info networka dci-member-loss start |
| -0.575 | dc2-core1 log | script,info networka dci-member-loss start |
| -0.534 | dc2-core2 log | script,info networka dci-member-loss start |
| -0.495 | dc2-dist1 log | script,info networka dci-member-loss start |
| -0.449 | dc2-dist2 log | script,info networka dci-member-loss start |
| -0.406 | dc2-firewall log | script,info networka dci-member-loss start |
| -0.401 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.137 | state | check before the steps: pass |
| -0.137 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.137 | state | Every switch runs with spanning tree off. pass |
| -0.137 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.137 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.137 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.137 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.116 | capture | started at dc1-core1:eth1 |
| -0.116 | capture | started at dc1-core1:eth3 |
| -0.116 | capture | started at dc1-core2:eth1 |
| -0.116 | capture | started at dc1-dist1:eth1 |
| -0.116 | capture | started at dc1-dist2:eth1 |
| -0.115 | capture | started at dc1-service:bond0 |
| -0.115 | capture | started at dc1-traffic:bond0 |
| -0.115 | capture | started at dc1-traffic:vlan390 |
| -0.115 | capture | started at dc2-core1:eth3 |
| -0.065 | capture | started at dc2-core1:eth1 |
| -0.065 | capture | started at dc2-core2:eth1 |
| -0.065 | capture | started at dc2-dist1:eth1 |
| -0.065 | capture | started at dc2-dist2:eth1 |
| -0.065 | capture | started at dc2-service:bond0 |
| -0.065 | capture | started at dc2-traffic:bond0 |
| -0.065 | capture | started at dc2-traffic:vlan390 |
| -0.012 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.009 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.328 | quiet window | clean |
| 4.328 | step | DCI member down |
| 4.348 | cable | dc1-core1:eth3 set down |
| 4.348 | cable | dc1-core1:eth3 down at both ends |
| 4.349 | dc2-core1 log | interface,info dci link down |
| 4.421 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, request absent at destination |
| 4.425 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 4.431 | dc1-core1 log | interface,info dci link down |
| 4.474 | dc1-core1 log | interface,info ether4 link down |
| 4.614 | dc2-core1 log | interface,info ether4 link down |
| 9.348 | step | DCI member back |
| 9.369 | cable | dc1-core1:eth3 set up |
| 9.369 | cable | dc1-core1:eth3 up at both ends |
| 9.381 | dc1-core1 log | interface,info dci link up |
| 9.409 | dc2-core1 log | interface,info dci link up |
| 9.461 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.202 s, request absent at destination |
| 9.463 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 9.476 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 9.613 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 11.771 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.308 s, request absent at destination |
| 11.806 | dc2-to-dc1-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.101 to 0.307 s, request absent at destination |
| 16.431 | state | DCI member back pass |
| 16.431 | steps | last step ended |
| 17.334 | state | check after the steps: pass |
| 17.334 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 17.334 | state | Every switch runs with spanning tree off. pass |
| 17.334 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 17.334 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 17.334 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 17.334 | state | Both cables of every host are eligible in its LACP bond. pass |
| 17.334 | streams | measurement ended; captures wait for final replies |
| 17.848 | stopped | captures and streams stopped |
| 17.882 | dc1-core1 log | script,info networka dci-member-loss end |
| 17.913 | dc1-core2 log | script,info networka dci-member-loss end |
| 17.967 | dc1-dist1 log | script,info networka dci-member-loss end |
| 17.998 | dc1-dist2 log | script,info networka dci-member-loss end |
| 18.021 | dc1-firewall log | script,info networka dci-member-loss end |
| 18.061 | dc2-core1 log | script,info networka dci-member-loss end |
| 18.091 | dc2-core2 log | script,info networka dci-member-loss end |
| 18.129 | dc2-dist1 log | script,info networka dci-member-loss end |
| 18.170 | dc2-dist2 log | script,info networka dci-member-loss end |
| 18.205 | dc2-firewall log | script,info networka dci-member-loss end |
| 18.206 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
