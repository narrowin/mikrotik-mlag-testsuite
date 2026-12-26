# PASS — baseline

Check forwarding inside each site, and across the DCI in both directions, with all four MLAG pairs connected and the dc1 firewall owning the VRRP address.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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
- dc1-core1:eth1 · 44 frames (22 from 52:54:00:c7:f5:01, 22 from 52:54:00:dd:4a:01), most in 10 s: 44, from 0.030573 s (quiet window), most in 1 s: 8 · pass.
- dc1-core2:eth1 · 44 frames (22 from 52:54:00:c7:f5:01, 22 from 52:54:00:dd:4a:01), most in 10 s: 44, from 0.030566 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 44 frames (22 from 52:54:00:94:ed:01, 22 from 52:54:00:fa:74:01), most in 10 s: 44, from 0.027942 s (quiet window), most in 1 s: 8 · pass.
- dc1-dist2:eth1 · 44 frames (22 from 52:54:00:94:ed:01, 22 from 52:54:00:fa:74:01), most in 10 s: 44, from 0.027952 s (quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 46 frames (23 from 52:54:00:59:f4:01, 23 from 52:54:00:9c:7e:01), most in 10 s: 46, from -0.011486 s (before the quiet window), most in 1 s: 8 · pass.
- dc2-core2:eth1 · 46 frames (23 from 52:54:00:59:f4:01, 23 from 52:54:00:9c:7e:01), most in 10 s: 46, from -0.011475 s (before the quiet window), most in 1 s: 8 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 52 frames (26 from 52:54:00:3c:c8:01, 26 from 52:54:00:d7:9d:01), most in 10 s: 52, from -0.076908 s (before the quiet window), most in 1 s: 12 · pass.
- dc2-dist2:eth1 · 52 frames (26 from 52:54:00:3c:c8:01, 26 from 52:54:00:d7:9d:01), most in 10 s: 52, from -0.076897 s (before the quiet window), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.713 | test | baseline started in lab large-mlag |
| -0.993 | state | lab state before the test, try 1: pass |
| -0.954 | dc1-core1 log | script,info networka baseline start |
| -0.909 | dc1-core2 log | script,info networka baseline start |
| -0.876 | dc1-dist1 log | script,info networka baseline start |
| -0.836 | dc1-dist2 log | script,info networka baseline start |
| -0.799 | dc1-firewall log | script,info networka baseline start |
| -0.758 | dc2-core1 log | script,info networka baseline start |
| -0.714 | dc2-core2 log | script,info networka baseline start |
| -0.675 | dc2-dist1 log | script,info networka baseline start |
| -0.636 | dc2-dist2 log | script,info networka baseline start |
| -0.602 | dc2-firewall log | script,info networka baseline start |
| -0.602 | switch log | marker 'networka baseline start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.336 | state | check before the steps: pass |
| -0.336 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.336 | state | Every switch runs with spanning tree off. pass |
| -0.336 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.336 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.336 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.336 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.070 | capture | started at dc1-core1:eth1 |
| -0.070 | capture | started at dc1-core2:eth1 |
| -0.070 | capture | started at dc1-dist1:eth1 |
| -0.070 | capture | started at dc1-dist2:eth1 |
| -0.070 | capture | started at dc1-service:bond0 |
| -0.070 | capture | started at dc1-traffic:bond0 |
| -0.070 | capture | started at dc1-traffic:vlan390 |
| -0.070 | capture | started at dc2-core1:eth1 |
| -0.070 | capture | started at dc2-core2:eth1 |
| -0.069 | capture | started at dc2-dist1:eth1 |
| -0.069 | capture | started at dc2-dist2:eth1 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.015 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.012 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.009 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.006 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.006 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.005 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.286 | quiet window | clean |
| 4.286 | step | Steady traffic |
| 8.287 | steps | last step ended |
| 9.188 | state | check after the steps: pass |
| 9.188 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 9.188 | state | Every switch runs with spanning tree off. pass |
| 9.188 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 9.188 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 9.188 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 9.188 | state | Both cables of every host are eligible in its LACP bond. pass |
| 9.188 | streams | measurement ended; captures wait for final replies |
| 9.702 | stopped | captures and streams stopped |
| 9.729 | dc1-core1 log | script,info networka baseline end |
| 9.761 | dc1-core2 log | script,info networka baseline end |
| 9.790 | dc1-dist1 log | script,info networka baseline end |
| 9.825 | dc1-dist2 log | script,info networka baseline end |
| 9.855 | dc1-firewall log | script,info networka baseline end |
| 9.887 | dc2-core1 log | script,info networka baseline end |
| 9.923 | dc2-core2 log | script,info networka baseline end |
| 9.958 | dc2-dist1 log | script,info networka baseline end |
| 9.994 | dc2-dist2 log | script,info networka baseline end |
| 10.029 | dc2-firewall log | script,info networka baseline end |
| 10.031 | switch log | marker 'networka baseline end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
