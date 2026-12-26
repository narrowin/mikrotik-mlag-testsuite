# FAIL — distribution-reboot

Reboot dc1-dist1 in its MLAG primary role, then dc1-dist2 in its secondary role. The dc1 site stream and both DCI directions must recover through the surviving peer; dc2 must continue.

- Step Reboot dc1-dist1 is fail.
- Step Reboot dc1-dist2 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 84 at one ping every 100 ms | 8.62972 to 8.83475 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 83 at one ping every 100 ms | 6.86187 to 7.06652 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 27 at one ping every 100 ms | 2.70401 to 2.91202 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 95 at one ping every 100 ms | 9.777 to 9.98401 s | fail |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

## Reboot of dc1-dist1

Reboot dc1-dist1 · pass

- Uptime before dispatch was 229 s. The switch reported 5 s at +8.32716 s.
- Full lab state was pass at +18.0844 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 313 s. The switch reported 5 s at +8.33075 s.
- Full lab state was pass at +18.0044 s, against a 60 s limit.

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 386 frames (193 from 52:54:00:c7:f5:01, 193 from 52:54:00:dd:4a:01), most in 10 s: 54, from 14.6898 s (Reboot dc1-dist1), most in 1 s: 12 · pass.
- dc1-core2:eth1 · 386 frames (193 from 52:54:00:c7:f5:01, 193 from 52:54:00:dd:4a:01), most in 10 s: 54, from 14.6898 s (Reboot dc1-dist1), most in 1 s: 12 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 440 frames (221 from 52:54:00:94:ed:01, 219 from 52:54:00:fa:74:01), most in 10 s: 95, from 52.6166 s (Reboot dc1-dist2), most in 1 s: 59 · pass.
- dc1-dist2:eth1 · 440 frames (221 from 52:54:00:94:ed:01, 219 from 52:54:00:fa:74:01), most in 10 s: 95, from 52.6166 s (Reboot dc1-dist2), most in 1 s: 59 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 384 frames (192 from 52:54:00:59:f4:01, 192 from 52:54:00:9c:7e:01), most in 10 s: 54, from 11.7674 s (Reboot dc1-dist1), most in 1 s: 10 · pass.
- dc2-core2:eth1 · 384 frames (192 from 52:54:00:59:f4:01, 192 from 52:54:00:9c:7e:01), most in 10 s: 54, from 11.7674 s (Reboot dc1-dist1), most in 1 s: 10 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 388 frames (194 from 52:54:00:3c:c8:01, 194 from 52:54:00:d7:9d:01), most in 10 s: 56, from 30.5107 s (Reboot dc1-dist1), most in 1 s: 12 · pass.
- dc2-dist2:eth1 · 388 frames (194 from 52:54:00:3c:c8:01, 194 from 52:54:00:d7:9d:01), most in 10 s: 56, from 30.5107 s (Reboot dc1-dist1), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.709257 to 84.0959 s, dc1-core2 -0.661896 to 84.1341 s, dc1-dist1 -0.638485 to 84.1658 s, dc1-dist2 -0.61421 to 84.2041 s, dc1-firewall -0.57804 to 84.234 s, dc2-core1 -0.53413 to 84.2719 s, dc2-core2 -0.508155 to 84.3171 s, dc2-dist1 -0.470135 to 84.3547 s, dc2-dist2 -0.438036 to 84.3846 s, dc2-firewall -0.407024 to 84.4236 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.471 | test | distribution-reboot started in lab large-mlag |
| -0.747 | state | lab state before the test, try 1: pass |
| -0.709 | dc1-core1 log | script,info networka distribution-reboot start |
| -0.662 | dc1-core2 log | script,info networka distribution-reboot start |
| -0.638 | dc1-dist1 log | script,info networka distribution-reboot start |
| -0.614 | dc1-dist2 log | script,info networka distribution-reboot start |
| -0.578 | dc1-firewall log | script,info networka distribution-reboot start |
| -0.534 | dc2-core1 log | script,info networka distribution-reboot start |
| -0.508 | dc2-core2 log | script,info networka distribution-reboot start |
| -0.470 | dc2-dist1 log | script,info networka distribution-reboot start |
| -0.438 | dc2-dist2 log | script,info networka distribution-reboot start |
| -0.407 | dc2-firewall log | script,info networka distribution-reboot start |
| -0.402 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.136 | state | check before the steps: pass |
| -0.136 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.136 | state | Every switch runs with spanning tree off. pass |
| -0.136 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.136 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.136 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.136 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.118 | capture | started at dc1-core1:eth1 |
| -0.117 | capture | started at dc1-core2:eth1 |
| -0.117 | capture | started at dc1-dist1:eth1 |
| -0.117 | capture | started at dc1-dist2:eth1 |
| -0.117 | capture | started at dc1-service:bond0 |
| -0.117 | capture | started at dc1-traffic:bond0 |
| -0.117 | capture | started at dc1-traffic:vlan390 |
| -0.117 | capture | started at dc2-core1:eth1 |
| -0.067 | capture | started at dc2-core2:eth1 |
| -0.067 | capture | started at dc2-dist1:eth1 |
| -0.067 | capture | started at dc2-dist2:eth1 |
| -0.067 | capture | started at dc2-service:bond0 |
| -0.067 | capture | started at dc2-traffic:bond0 |
| -0.067 | capture | started at dc2-traffic:vlan390 |
| -0.012 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.009 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.337 | quiet window | clean |
| 4.337 | step | Baseline |
| 8.337 | step | Reboot dc1-dist1 |
| 8.443 | reboot | dispatching the reboot to dc1-dist1 |
| 8.489 | reboot | dc1-dist1 command returned: accepted |
| 8.642 | dc2-to-dc1-over-dci | 67 pings lost at one ping every 100 ms, traffic stopped for 6.862 to 7.067 s, request absent at destination |
| 8.642 | dc1-to-dc2-over-dci | 84 pings lost at one ping every 100 ms, traffic stopped for 8.63 to 8.835 s, reply absent at source, request absent at destination |
| 15.603 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 15.606 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 15.708 | dc2-to-dc1-over-dci | 16 pings lost at one ping every 100 ms, traffic stopped for 1.564 to 1.768 s, request absent at destination |
| 19.145 | recovery | full lab state after reboot of dc1-dist1: fail |
| 26.528 | recovery | full lab state after reboot of dc1-dist1: pass |
| 42.528 | step | dc1-dist1 reboot recovery |
| 45.528 | step | Reboot dc1-dist2 |
| 45.641 | reboot | dispatching the reboot to dc1-dist2 |
| 45.684 | reboot | dc1-dist2 command returned: accepted |
| 45.856 | dc1-traffic-to-dc1-service | 27 pings lost at one ping every 100 ms, traffic stopped for 2.704 to 2.912 s, request absent at destination |
| 45.872 | dc1-traffic-to-vrrp | 95 pings lost at one ping every 100 ms, traffic stopped for 9.777 to 9.984 s, reply absent at source |
| 53.157 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 53.157 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 56.282 | recovery | full lab state after reboot of dc1-dist2: fail |
| 63.645 | recovery | full lab state after reboot of dc1-dist2: pass |
| 79.645 | step | dc1-dist2 reboot recovery |
| 82.646 | steps | last step ended |
| 83.539 | state | check after the steps: pass |
| 83.539 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 83.539 | state | Every switch runs with spanning tree off. pass |
| 83.539 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 83.539 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 83.539 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 83.539 | state | Both cables of every host are eligible in its LACP bond. pass |
| 83.540 | streams | measurement ended; captures wait for final replies |
| 84.058 | stopped | captures and streams stopped |
| 84.096 | dc1-core1 log | script,info networka distribution-reboot end |
| 84.134 | dc1-core2 log | script,info networka distribution-reboot end |
| 84.166 | dc1-dist1 log | script,info networka distribution-reboot end |
| 84.204 | dc1-dist2 log | script,info networka distribution-reboot end |
| 84.234 | dc1-firewall log | script,info networka distribution-reboot end |
| 84.272 | dc2-core1 log | script,info networka distribution-reboot end |
| 84.317 | dc2-core2 log | script,info networka distribution-reboot end |
| 84.355 | dc2-dist1 log | script,info networka distribution-reboot end |
| 84.385 | dc2-dist2 log | script,info networka distribution-reboot end |
| 84.424 | dc2-firewall log | script,info networka distribution-reboot end |
| 84.431 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
