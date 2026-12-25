# PASS — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.206117 s | pass |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | 1 at one ping every 100 ms | 0 to 0.205659 s | pass |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | 4 at one ping every 100 ms | 0.106885 to 0.312022 s | pass |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | 4 at one ping every 100 ms | 0.207014 to 0.419728 s | pass |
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
| Whole test | dc1-core1 -0.67338 to 17.8801 s, dc1-core2 -0.633875 to 17.9137 s, dc1-dist1 -0.602281 to 17.9583 s, dc1-dist2 -0.569602 to 18.0005 s, dc1-firewall -0.545418 to 18.0279 s, dc2-core1 -0.50583 to 18.0517 s, dc2-core2 -0.476228 to 18.0927 s, dc2-dist1 -0.449425 to 18.134 s, dc2-dist2 -0.419789 to 18.1699 s, dc2-firewall -0.39385 to 18.2036 s | must\_not heartbeat timeout | pass | not logged |
| DCI member down | dc1-core1 4.33005 to 9.35691 s | must ether4 link down | pass | 2026-12-25T04:34:34.598393+00:00 dc1-core1 interface,info ether4 link down |
| DCI member down | dc2-core1 4.33005 to 9.35691 s | must ether4 link down | pass | 2026-12-25T04:34:34.915549+00:00 dc2-core1 interface,info ether4 link down |
| DCI member back | dc1-core1 9.35691 to 16.4244 s | must ether4 link up | pass | 2026-12-25T04:34:39.606190+00:00 dc1-core1 interface,info ether4 link up (speed 10G, full duplex) |
| DCI member back | dc2-core1 9.35691 to 16.4244 s | must ether4 link up | pass | 2026-12-25T04:34:39.921955+00:00 dc2-core1 interface,info ether4 link up (speed 10G, full duplex) |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.476 | test | dci-member-loss started in lab large-mlag |
| -0.698 | state | lab state before the test, try 1: pass |
| -0.673 | dc1-core1 log | script,info networka dci-member-loss start |
| -0.634 | dc1-core2 log | script,info networka dci-member-loss start |
| -0.602 | dc1-dist1 log | script,info networka dci-member-loss start |
| -0.570 | dc1-dist2 log | script,info networka dci-member-loss start |
| -0.545 | dc1-firewall log | script,info networka dci-member-loss start |
| -0.506 | dc2-core1 log | script,info networka dci-member-loss start |
| -0.476 | dc2-core2 log | script,info networka dci-member-loss start |
| -0.449 | dc2-dist1 log | script,info networka dci-member-loss start |
| -0.420 | dc2-dist2 log | script,info networka dci-member-loss start |
| -0.394 | dc2-firewall log | script,info networka dci-member-loss start |
| -0.391 | switch log | marker 'networka dci-member-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.129 | state | Every switch runs with spanning tree off. pass |
| -0.129 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.129 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.129 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.129 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.070 | capture | started at dc1-core1:eth3 |
| -0.070 | capture | started at dc1-service:bond0 |
| -0.070 | capture | started at dc1-traffic:bond0 |
| -0.070 | capture | started at dc1-traffic:vlan390 |
| -0.070 | capture | started at dc2-core1:eth3 |
| -0.070 | capture | started at dc2-service:bond0 |
| -0.070 | capture | started at dc2-traffic:bond0 |
| -0.070 | capture | started at dc2-traffic:vlan390 |
| -0.016 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.012 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.330 | quiet window | clean |
| 4.330 | step | DCI member down |
| 4.357 | cable | dc1-core1:eth3 set down |
| 4.357 | cable | dc1-core1:eth3 down at both ends |
| 4.383 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, request absent at destination |
| 4.391 | dc2-core1 log | interface,info dci link down |
| 4.424 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 4.444 | dc1-core1 log | interface,info dci link down |
| 4.879 | dc1-core1 log | interface,info ether4 link down |
| 5.196 | dc2-core1 log | interface,info ether4 link down |
| 9.357 | step | DCI member back |
| 9.378 | cable | dc1-core1:eth3 set up |
| 9.378 | cable | dc1-core1:eth3 up at both ends |
| 9.394 | dc1-core1 log | interface,info dci link up |
| 9.406 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.107 to 0.311 s, request absent at destination |
| 9.451 | dc2-core1 log | interface,info dci link up |
| 9.462 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 9.887 | dc1-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 10.203 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 11.746 | dc2-to-dc1-over-dci | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.42 s, request absent at destination |
| 11.785 | dc1-to-dc2-over-dci | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 16.424 | state | DCI member back pass |
| 16.424 | steps | last step ended |
| 17.331 | state | check after the steps: pass |
| 17.331 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 17.331 | state | Every switch runs with spanning tree off. pass |
| 17.331 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 17.331 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 17.331 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 17.331 | state | Both cables of every host are eligible in its LACP bond. pass |
| 17.331 | streams | measurement ended; captures wait for final replies |
| 17.842 | stopped | captures and streams stopped |
| 17.880 | dc1-core1 log | script,info networka dci-member-loss end |
| 17.914 | dc1-core2 log | script,info networka dci-member-loss end |
| 17.958 | dc1-dist1 log | script,info networka dci-member-loss end |
| 18.000 | dc1-dist2 log | script,info networka dci-member-loss end |
| 18.028 | dc1-firewall log | script,info networka dci-member-loss end |
| 18.052 | dc2-core1 log | script,info networka dci-member-loss end |
| 18.093 | dc2-core2 log | script,info networka dci-member-loss end |
| 18.134 | dc2-dist1 log | script,info networka dci-member-loss end |
| 18.170 | dc2-dist2 log | script,info networka dci-member-loss end |
| 18.204 | dc2-firewall log | script,info networka dci-member-loss end |
| 18.214 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
