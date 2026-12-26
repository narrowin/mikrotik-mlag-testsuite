# FAIL — baseline

Check forwarding inside each site, and across the DCI in both directions, with all four MLAG pairs connected and the dc1 firewall owning the VRRP address.

- Not valid: dc2-traffic-to-vrrp delivered 39 pings or more in the quiet window at one ping every 100 ms, none lost or duplicated.
- Frame-rate check dc1-core-peer-link-sync: dc1-core1:eth1: 6626 frames in 10 s, above the limit of 300, dc1-core2:eth1: 6626 frames in 10 s, above the limit of 300.
- Frame-rate check dc2-core-peer-link-sync: dc2-core1:eth1: 5606 frames in 10 s, above the limit of 300, dc2-core2:eth1: 5606 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · error

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 2 pings lost in total at one ping every 100 ms, longest measured outage 0 to 0.209065 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · dc1-core-peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 6866 frames (3433 from 52:54:00:39:71:01, 3433 from 52:54:00:53:c3:01), most in 10 s: 6626, from -0.304212 s (before the quiet window), most in 1 s: 675 · fail: 6626 frames in 10 s, above the limit of 300.
- dc1-core2:eth1 · 6866 frames (3433 from 52:54:00:39:71:01, 3433 from 52:54:00:53:c3:01), most in 10 s: 6626, from -0.304206 s (before the quiet window), most in 1 s: 676 · fail: 6626 frames in 10 s, above the limit of 300.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 42 frames (21 from 52:54:00:68:37:01, 21 from 52:54:00:d1:f2:01), most in 10 s: 42, from 0.30019 s (quiet window), most in 1 s: 10 · pass.
- dc1-dist2:eth1 · 42 frames (21 from 52:54:00:68:37:01, 21 from 52:54:00:d1:f2:01), most in 10 s: 42, from 0.300183 s (quiet window), most in 1 s: 10 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 5820 frames (2910 from 52:54:00:4c:a6:01, 2910 from 52:54:00:f1:2c:01), most in 10 s: 5606, from -0.52839 s (before the quiet window), most in 1 s: 572 · fail: 5606 frames in 10 s, above the limit of 300.
- dc2-core2:eth1 · 5820 frames (2910 from 52:54:00:4c:a6:01, 2910 from 52:54:00:f1:2c:01), most in 10 s: 5606, from -0.528397 s (before the quiet window), most in 1 s: 572 · fail: 5606 frames in 10 s, above the limit of 300.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 44 frames (22 from 52:54:00:15:4d:01, 22 from 52:54:00:99:ba:01), most in 10 s: 44, from 0.21964 s (quiet window), most in 1 s: 8 · pass.
- dc2-dist2:eth1 · 44 frames (22 from 52:54:00:15:4d:01, 22 from 52:54:00:99:ba:01), most in 10 s: 44, from 0.219634 s (quiet window), most in 1 s: 8 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.369 | test | baseline started in lab large-mlag |
| -6.634 | state | lab state before the test, try 1: fail |
| -1.339 | state | lab state before the test, try 2: pass |
| -1.317 | dc1-core1 log | script,info networka baseline start |
| -1.294 | dc1-core2 log | script,info networka baseline start |
| -1.263 | dc1-dist1 log | script,info networka baseline start |
| -1.221 | dc1-dist2 log | script,info networka baseline start |
| -1.186 | dc1-firewall log | script,info networka baseline start |
| -1.158 | dc2-core1 log | script,info networka baseline start |
| -1.129 | dc2-core2 log | script,info networka baseline start |
| -1.090 | dc2-dist1 log | script,info networka baseline start |
| -1.043 | dc2-dist2 log | script,info networka baseline start |
| -1.002 | dc2-firewall log | script,info networka baseline start |
| -0.989 | switch log | marker 'networka baseline start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.701 | state | check before the steps: pass |
| -0.701 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.701 | state | Every switch runs with spanning tree off. pass |
| -0.701 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.701 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.701 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.701 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.490 | capture | started at dc1-core1:eth1 |
| -0.490 | capture | started at dc1-core2:eth1 |
| -0.490 | capture | started at dc1-dist1:eth1 |
| -0.490 | capture | started at dc1-dist2:eth1 |
| -0.490 | capture | started at dc1-service:bond0 |
| -0.490 | capture | started at dc1-traffic:bond0 |
| -0.490 | capture | started at dc1-traffic:vlan390 |
| -0.490 | capture | started at dc2-core1:eth1 |
| -0.490 | capture | started at dc2-core2:eth1 |
| -0.490 | capture | started at dc2-dist1:eth1 |
| -0.490 | capture | started at dc2-dist2:eth1 |
| -0.490 | capture | started at dc2-service:bond0 |
| -0.490 | capture | started at dc2-traffic:bond0 |
| -0.490 | capture | started at dc2-traffic:vlan390 |
| -0.435 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.432 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.428 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.425 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.423 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.421 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.908 | dc2-traffic-to-vrrp | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 4.214 | dc2-traffic-to-vrrp | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.202 s, reply absent at source |
| 4.444 | quiet window | clean |
| 4.444 | step | Steady traffic |
| 8.445 | steps | last step ended |
| 9.351 | state | check after the steps: pass |
| 9.351 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 9.351 | state | Every switch runs with spanning tree off. pass |
| 9.351 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 9.351 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 9.351 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 9.351 | state | Both cables of every host are eligible in its LACP bond. pass |
| 9.352 | streams | measurement ended; captures wait for final replies |
| 9.866 | stopped | captures and streams stopped |
| 9.890 | dc1-core1 log | script,info networka baseline end |
| 9.914 | dc1-core2 log | script,info networka baseline end |
| 9.950 | dc1-dist1 log | script,info networka baseline end |
| 9.989 | dc1-dist2 log | script,info networka baseline end |
| 10.028 | dc1-firewall log | script,info networka baseline end |
| 10.072 | dc2-core1 log | script,info networka baseline end |
| 10.119 | dc2-core2 log | script,info networka baseline end |
| 10.154 | dc2-dist1 log | script,info networka baseline end |
| 10.195 | dc2-dist2 log | script,info networka baseline end |
| 10.232 | dc2-firewall log | script,info networka baseline end |
| 10.235 | switch log | marker 'networka baseline end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
