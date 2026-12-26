# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.202926 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.203373 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.102143 to 0.305331 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 3 at one ping every 100 ms | 0.107608 to 0.311713 s | pass |
| DCI member back | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**DCI member back state** · pass
- Both ends of the returned member are synchronized, collecting and distributing. · pass

**quiet window** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-dist1 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-dist1 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-core1 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-core1 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-dist1 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-dist1 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-core1 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-core1 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 82 frames (41 from 52:54:00:0a:cf:01, 41 from 52:54:00:2c:52:01), most in 10 s: 48, from 0.734463 s (quiet window), most in 1 s: 8 · pass.
- dc1-core2:eth1 · 82 frames (41 from 52:54:00:0a:cf:01, 41 from 52:54:00:2c:52:01), most in 10 s: 48, from 0.734473 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 86 frames (43 from 52:54:00:38:9d:01, 43 from 52:54:00:fb:ff:01), most in 10 s: 48, from 0.190579 s (quiet window), most in 1 s: 8 · pass.
- dc1-dist2:eth1 · 86 frames (43 from 52:54:00:38:9d:01, 43 from 52:54:00:fb:ff:01), most in 10 s: 48, from 0.190565 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 90 frames (45 from 52:54:00:f9:51:01, 45 from 52:54:00:fd:7e:01), most in 10 s: 52, from 2.02525 s (quiet window), most in 1 s: 8 · pass.
- dc2-core2:eth1 · 90 frames (45 from 52:54:00:f9:51:01, 45 from 52:54:00:fd:7e:01), most in 10 s: 52, from 2.02524 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 90 frames (45 from 52:54:00:68:b2:01, 45 from 52:54:00:6e:dc:01), most in 10 s: 52, from 6.87988 s (DCI member down), most in 1 s: 10 · pass.
- dc2-dist2:eth1 · 90 frames (45 from 52:54:00:68:b2:01, 45 from 52:54:00:6e:dc:01), most in 10 s: 52, from 6.87987 s (DCI member down), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.806304 to 18.6113 s, dc1-core2 -0.770872 to 18.6567 s, dc1-dist1 -0.729683 to 18.6873 s, dc1-dist2 -0.695886 to 18.723 s, dc1-firewall -0.664851 to 18.7493 s, dc2-core1 -0.625059 to 18.7985 s, dc2-core2 -0.576855 to 18.8205 s, dc2-dist1 -0.537099 to 18.8475 s, dc2-dist2 -0.504805 to 18.89 s, dc2-firewall -0.462386 to 18.9339 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 5.03185 to 10.0632 s | must ether4 link down | pass | 2026-12-26T12:57:35.635636+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 5.03185 to 10.0632 s | must ether4 link down | pass | 2026-12-26T12:57:36.009404+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 10.0632 to 17.1539 s | must ether4 link up | pass | 2026-12-26T12:57:40.630450+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 10.0632 to 17.1539 s | must ether4 link up | pass | 2026-12-26T12:57:41.005684+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.764 | test | dci-member-loss started in lab large-mlag |
| -0.833 | state | lab state before the test, try 1: pass |
| -0.806 | dc1-core1 log | script,info networka dci-member-loss start |
| -0.771 | dc1-core2 log | script,info networka dci-member-loss start |
| -0.730 | dc1-dist1 log | script,info networka dci-member-loss start |
| -0.696 | dc1-dist2 log | script,info networka dci-member-loss start |
| -0.665 | dc1-firewall log | script,info networka dci-member-loss start |
| -0.625 | dc2-core1 log | script,info networka dci-member-loss start |
| -0.577 | dc2-core2 log | script,info networka dci-member-loss start |
| -0.537 | dc2-dist1 log | script,info networka dci-member-loss start |
| -0.505 | dc2-dist2 log | script,info networka dci-member-loss start |
| -0.462 | dc2-firewall log | script,info networka dci-member-loss start |
| -0.455 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.173 | state | check before the steps: pass |
| -0.173 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.173 | state | Every switch runs with spanning tree off. pass |
| -0.173 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.173 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.173 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.173 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.134 | capture | started at dc1-core1:eth1 |
| -0.134 | capture | started at dc1-core1:eth3 |
| -0.134 | capture | started at dc1-core2:eth1 |
| -0.134 | capture | started at dc1-dist1:eth1 |
| -0.133 | capture | started at dc1-dist2:eth1 |
| -0.133 | capture | started at dc1-service:bond0 |
| -0.133 | capture | started at dc1-traffic:bond0 |
| -0.133 | capture | started at dc1-traffic:via-core1 |
| -0.133 | capture | started at dc1-traffic:via-dist1 |
| -0.133 | capture | started at dc1-traffic:vlan390 |
| -0.133 | capture | started at dc2-core1:eth1 |
| -0.133 | capture | started at dc2-core1:eth3 |
| -0.133 | capture | started at dc2-core2:eth1 |
| -0.132 | capture | started at dc2-dist1:eth1 |
| -0.132 | capture | started at dc2-dist2:eth1 |
| -0.132 | capture | started at dc2-service:bond0 |
| -0.082 | capture | started at dc2-traffic:bond0 |
| -0.082 | capture | started at dc2-traffic:via-core1 |
| -0.082 | capture | started at dc2-traffic:via-dist1 |
| -0.082 | capture | started at dc2-traffic:vlan390 |
| -0.028 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.024 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.020 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.016 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.015 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.014 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| -0.009 | dc1-traffic-via-dist1-to-dc1-service | started from dc1-traffic:via-dist1 to dc1-service:bond0 at 10.110.0.17 |
| -0.006 | dc2-traffic-via-dist1-to-dc2-service | started from dc2-traffic:via-dist1 to dc2-service:bond0 at 10.120.0.27 |
| -0.005 | dc1-traffic-via-core1-to-vrrp | started from dc1-traffic:via-core1 to 198.18.40.1 |
| -0.004 | dc2-traffic-to-dc2-firewall | started from dc2-traffic:vlan390 to 198.18.40.3 |
| -0.003 | dc2-traffic-via-core1-to-dc2-firewall | started from dc2-traffic:via-core1 to 198.18.40.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 5.032 | quiet window | clean |
| 5.032 | step | DCI member down |
| 5.063 | cable | dc1-core1:eth3 set down |
| 5.063 | cable | dc1-core1:eth3 down at both ends |
| 5.092 | dc1-core1 log | interface,info dci link down |
| 5.106 | dc1-core1 log | interface,info ether4 link down |
| 5.113 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, request absent at destination |
| 5.114 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, reply absent at source |
| 5.124 | dc2-core1 log | interface,info dci link down |
| 5.479 | dc2-core1 log | interface,info ether4 link down |
| 10.063 | step | DCI member back |
| 10.092 | cable | dc1-core1:eth3 set up |
| 10.092 | cable | dc1-core1:eth3 up at both ends |
| 10.100 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 10.152 | dc1-core1 log | interface,info dci link up |
| 10.184 | dc2-core1 log | interface,info dci link up |
| 10.252 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.201 s, request absent at destination |
| 10.253 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 10.476 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 12.659 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.102 to 0.305 s, request absent at destination |
| 12.669 | dc2-to-dc1-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, request absent at destination |
| 17.154 | state | DCI member back pass |
| 17.154 | steps | last step ended |
| 18.054 | state | check after the steps: pass |
| 18.054 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 18.054 | state | Every switch runs with spanning tree off. pass |
| 18.054 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 18.054 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 18.054 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 18.054 | state | Both cables of every host are eligible in its LACP bond. pass |
| 18.054 | streams | measurement ended; captures wait for final replies |
| 18.572 | stopped | captures and streams stopped |
| 18.611 | dc1-core1 log | script,info networka dci-member-loss end |
| 18.657 | dc1-core2 log | script,info networka dci-member-loss end |
| 18.687 | dc1-dist1 log | script,info networka dci-member-loss end |
| 18.723 | dc1-dist2 log | script,info networka dci-member-loss end |
| 18.749 | dc1-firewall log | script,info networka dci-member-loss end |
| 18.799 | dc2-core1 log | script,info networka dci-member-loss end |
| 18.821 | dc2-core2 log | script,info networka dci-member-loss end |
| 18.847 | dc2-dist1 log | script,info networka dci-member-loss end |
| 18.890 | dc2-dist2 log | script,info networka dci-member-loss end |
| 18.934 | dc2-firewall log | script,info networka dci-member-loss end |
| 18.937 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
