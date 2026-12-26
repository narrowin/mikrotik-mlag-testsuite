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
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 118 at one ping every 100 ms | 6.24101 to 6.44529 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 119 at one ping every 100 ms | 6.34021 to 6.54541 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 20 at one ping every 100 ms | 1.97701 to 2.18401 s | pass |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 19 at one ping every 100 ms | 1.87202 to 2.08002 s | fail |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 25 at one ping every 100 ms | 2.39199 to 2.60004 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 142 at one ping every 100 ms | 13.624 to 13.832 s | fail |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 9 at one ping every 100 ms | 0.832022 to 1.04102 s | fail |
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

- Uptime before dispatch was 190 s. The switch reported 5 s at +7.31317 s.
- Full lab state was pass at +24.3792 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 278 s. The switch reported 5 s at +7.29217 s.
- Full lab state was pass at +24.3706 s, against a 60 s limit.

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 478 frames (239 from 52:54:00:39:71:01, 239 from 52:54:00:53:c3:01), most in 10 s: 74, from 12.0133 s (Reboot dc1-dist1), most in 1 s: 30 · pass.
- dc1-core2:eth1 · 478 frames (239 from 52:54:00:39:71:01, 239 from 52:54:00:53:c3:01), most in 10 s: 74, from 12.0133 s (Reboot dc1-dist1), most in 1 s: 30 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 426 frames (213 from 52:54:00:68:37:01, 213 from 52:54:00:d1:f2:01), most in 10 s: 91, from 23.4571 s (Reboot dc1-dist1), most in 1 s: 53 · pass.
- dc1-dist2:eth1 · 426 frames (213 from 52:54:00:68:37:01, 213 from 52:54:00:d1:f2:01), most in 10 s: 91, from 23.4571 s (Reboot dc1-dist1), most in 1 s: 53 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 450 frames (225 from 52:54:00:4c:a6:01, 225 from 52:54:00:f1:2c:01), most in 10 s: 61, from 7.57307 s (Baseline), most in 1 s: 14 · pass.
- dc2-core2:eth1 · 450 frames (225 from 52:54:00:4c:a6:01, 225 from 52:54:00:f1:2c:01), most in 10 s: 61, from 7.57308 s (Baseline), most in 1 s: 14 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 450 frames (225 from 52:54:00:15:4d:01, 225 from 52:54:00:99:ba:01), most in 10 s: 54, from 7.21217 s (Baseline), most in 1 s: 16 · pass.
- dc2-dist2:eth1 · 450 frames (225 from 52:54:00:15:4d:01, 225 from 52:54:00:99:ba:01), most in 10 s: 54, from 7.21216 s (Baseline), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.77436 to 96.6957 s, dc1-core2 -0.730201 to 96.7239 s, dc1-dist1 -0.687291 to 96.7614 s, dc1-dist2 -0.643149 to 96.7989 s, dc1-firewall -0.603994 to 96.8239 s, dc2-core1 -0.558235 to 96.8654 s, dc2-core2 -0.514646 to 96.9092 s, dc2-dist1 -0.48029 to 96.9498 s, dc2-dist2 -0.440366 to 96.9878 s, dc2-firewall -0.412246 to 97.0232 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.517 | test | distribution-reboot started in lab large-mlag |
| -0.810 | state | lab state before the test, try 1: pass |
| -0.774 | dc1-core1 log | script,info networka distribution-reboot start |
| -0.730 | dc1-core2 log | script,info networka distribution-reboot start |
| -0.687 | dc1-dist1 log | script,info networka distribution-reboot start |
| -0.643 | dc1-dist2 log | script,info networka distribution-reboot start |
| -0.604 | dc1-firewall log | script,info networka distribution-reboot start |
| -0.558 | dc2-core1 log | script,info networka distribution-reboot start |
| -0.515 | dc2-core2 log | script,info networka distribution-reboot start |
| -0.480 | dc2-dist1 log | script,info networka distribution-reboot start |
| -0.440 | dc2-dist2 log | script,info networka distribution-reboot start |
| -0.412 | dc2-firewall log | script,info networka distribution-reboot start |
| -0.410 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.135 | state | check before the steps: pass |
| -0.135 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.135 | state | Every switch runs with spanning tree off. pass |
| -0.135 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.135 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.135 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.135 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.118 | capture | started at dc1-core1:eth1 |
| -0.118 | capture | started at dc1-core2:eth1 |
| -0.118 | capture | started at dc1-dist1:eth1 |
| -0.118 | capture | started at dc1-dist2:eth1 |
| -0.118 | capture | started at dc1-service:bond0 |
| -0.068 | capture | started at dc1-traffic:bond0 |
| -0.067 | capture | started at dc1-traffic:vlan390 |
| -0.067 | capture | started at dc2-core1:eth1 |
| -0.067 | capture | started at dc2-core2:eth1 |
| -0.067 | capture | started at dc2-dist1:eth1 |
| -0.067 | capture | started at dc2-dist2:eth1 |
| -0.067 | capture | started at dc2-service:bond0 |
| -0.067 | capture | started at dc2-traffic:bond0 |
| -0.067 | capture | started at dc2-traffic:vlan390 |
| -0.013 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.010 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.323 | quiet window | clean |
| 4.323 | step | Baseline |
| 8.323 | step | Reboot dc1-dist1 |
| 8.417 | reboot | dispatching the reboot to dc1-dist1 |
| 8.451 | reboot | dc1-dist1 command returned: accepted |
| 8.453 | dc1-dist2 log | bridge,warning "bridge" peer rebooted |
| 8.453 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 8.455 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 8.455 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 8.575 | dc2-to-dc1-over-dci | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.033 s, request absent at destination |
| 8.647 | dc1-to-dc2-over-dci | 57 pings lost at one ping every 100 ms, traffic stopped for 5.825 to 6.032 s, reply absent at source, request absent at destination |
| 15.183 | dc1-traffic-to-vrrp | 20 pings lost at one ping every 100 ms, traffic stopped for 1.977 to 2.184 s, reply absent at source |
| 15.239 | dc2-traffic-to-vrrp | 19 pings lost at one ping every 100 ms, traffic stopped for 1.872 to 2.08 s, reply absent at source |
| 16.811 | dc2-to-dc1-over-dci | 62 pings lost at one ping every 100 ms, traffic stopped for 6.34 to 6.545 s, reply absent at source, request absent at destination |
| 16.886 | dc1-to-dc2-over-dci | 61 pings lost at one ping every 100 ms, traffic stopped for 6.241 to 6.445 s, reply absent at source, request absent at destination |
| 18.109 | recovery | full lab state after reboot of dc1-dist1: fail |
| 19.454 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 23.462 | dc1-dist1 log | interface,info core link down |
| 23.464 | dc1-dist1 log | interface,info core link up |
| 23.467 | dc1-dist1 log | interface,info traffic link down |
| 23.468 | dc1-dist1 log | interface,info traffic link up |
| 23.476 | dc1-dist1 log | interface,info service link down |
| 23.477 | dc1-dist1 log | interface,info service link up |
| 25.491 | recovery | full lab state after reboot of dc1-dist1: error |
| 32.796 | recovery | full lab state after reboot of dc1-dist1: pass |
| 48.796 | step | dc1-dist1 reboot recovery |
| 51.797 | step | Reboot dc1-dist2 |
| 51.891 | reboot | dispatching the reboot to dc1-dist2 |
| 51.934 | dc1-dist1 log | bridge,warning "bridge" peer rebooted |
| 51.934 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 51.934 | reboot | dc1-dist2 command returned: accepted |
| 51.938 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 51.938 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 52.095 | dc1-traffic-to-dc1-service | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 52.103 | dc1-traffic-to-vrrp | 132 pings lost at one ping every 100 ms, traffic stopped for 13.624 to 13.832 s, reply absent at source |
| 58.074 | dc1-dist2 log | interface,info lo link up |
| 58.074 | dc1-dist2 log | interface,info mgmt link up |
| 58.074 | dc1-dist2 log | interface,info core link up |
| 58.074 | dc1-dist2 log | interface,info traffic link up |
| 58.074 | dc1-dist2 log | interface,info service link up |
| 61.547 | recovery | full lab state after reboot of dc1-dist2: fail |
| 62.719 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 66.247 | dc1-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.145 s, reply absent at source |
| 66.311 | dc2-traffic-to-vrrp | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.041 s, reply absent at source |
| 66.943 | dc1-dist2 log | interface,info core link down |
| 66.944 | dc1-dist2 log | interface,info core link up |
| 66.948 | dc1-dist2 log | interface,info traffic link down |
| 66.950 | dc1-dist2 log | interface,info traffic link up |
| 66.957 | dc1-dist2 log | interface,info service link down |
| 66.959 | dc1-dist2 log | interface,info service link up |
| 67.175 | dc1-traffic-to-dc1-service | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 68.905 | recovery | full lab state after reboot of dc1-dist2: error |
| 76.262 | recovery | full lab state after reboot of dc1-dist2: pass |
| 92.262 | step | dc1-dist2 reboot recovery |
| 95.263 | steps | last step ended |
| 96.148 | state | check after the steps: pass |
| 96.148 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 96.148 | state | Every switch runs with spanning tree off. pass |
| 96.148 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 96.148 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 96.148 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 96.148 | state | Both cables of every host are eligible in its LACP bond. pass |
| 96.148 | streams | measurement ended; captures wait for final replies |
| 96.664 | stopped | captures and streams stopped |
| 96.696 | dc1-core1 log | script,info networka distribution-reboot end |
| 96.724 | dc1-core2 log | script,info networka distribution-reboot end |
| 96.761 | dc1-dist1 log | script,info networka distribution-reboot end |
| 96.799 | dc1-dist2 log | script,info networka distribution-reboot end |
| 96.824 | dc1-firewall log | script,info networka distribution-reboot end |
| 96.865 | dc2-core1 log | script,info networka distribution-reboot end |
| 96.909 | dc2-core2 log | script,info networka distribution-reboot end |
| 96.950 | dc2-dist1 log | script,info networka distribution-reboot end |
| 96.988 | dc2-dist2 log | script,info networka distribution-reboot end |
| 97.023 | dc2-firewall log | script,info networka distribution-reboot end |
| 97.031 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
