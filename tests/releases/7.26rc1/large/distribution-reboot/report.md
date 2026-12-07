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
| Reboot dc1-dist1 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 56 at one ping every 100 ms | 5.60289 to 5.80609 s | fail |
| Reboot dc1-dist1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 144 at one ping every 100 ms | 14.3344 to 14.5386 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 144 at one ping every 100 ms | 14.3554 to 14.5596 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 60 at one ping every 100 ms | 5.7068 to 5.9145 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 10 at one ping every 100 ms | 0.936 to 1.14765 s | fail |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 24 at one ping every 100 ms | 2.28808 to 2.49599 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 142 at one ping every 100 ms | 7.90407 to 8.11202 s | fail |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 20 at one ping every 100 ms | 1.97599 to 2.18401 s | fail |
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

- Uptime before dispatch was 297 s. The switch reported 9 s at +12.3568 s.
- Full lab state was pass at +21.7128 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 293 s. The switch reported 9 s at +12.3054 s.
- Full lab state was pass at +21.5992 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.368 | test | distribution-reboot started in lab large-mlag |
| -2.654 | state | lab state before the test, try 1: pass |
| -2.622 | dc1-core1 log | script,info networka distribution-reboot start |
| -2.580 | dc1-core2 log | script,info networka distribution-reboot start |
| -2.541 | dc1-dist1 log | script,info networka distribution-reboot start |
| -2.501 | dc1-dist2 log | script,info networka distribution-reboot start |
| -2.452 | dc1-firewall log | script,info networka distribution-reboot start |
| -2.423 | dc2-core1 log | script,info networka distribution-reboot start |
| -2.394 | dc2-core2 log | script,info networka distribution-reboot start |
| -2.364 | dc2-dist1 log | script,info networka distribution-reboot start |
| -2.338 | dc2-dist2 log | script,info networka distribution-reboot start |
| -2.307 | dc2-firewall log | script,info networka distribution-reboot start |
| -2.303 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.127 | state | Every switch runs with spanning tree off. pass |
| -0.127 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.127 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.127 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.015 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.403 | quiet window | clean |
| 4.403 | step | Baseline |
| 8.403 | step | Reboot dc1-dist1 |
| 8.503 | reboot | dispatching the reboot to dc1-dist1 |
| 8.540 | dc1-dist2 log | bridge,warning "bridge" peer rebooted |
| 8.540 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 8.543 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 8.545 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 8.546 | reboot | dc1-dist1 command returned: accepted |
| 8.627 | dc1-traffic-to-vrrp | 57 pings lost at one ping every 100 ms, traffic stopped for 5.707 to 5.915 s, reply absent at source |
| 8.635 | dc2-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.148 s, reply absent at source |
| 8.696 | dc2-to-dc1-over-dci | 139 pings lost at one ping every 100 ms, traffic stopped for 14.355 to 14.56 s, request absent at destination |
| 8.723 | dc1-traffic-to-dc1-service | 56 pings lost at one ping every 100 ms, traffic stopped for 5.603 to 5.806 s, request absent at destination |
| 8.757 | dc1-to-dc2-over-dci | 140 pings lost at one ping every 100 ms, traffic stopped for 14.334 to 14.539 s, reply absent at source, request absent at destination |
| 15.426 | dc1-dist1 log | interface,info lo link up |
| 15.426 | dc1-dist1 log | interface,info mgmt link up |
| 15.426 | dc1-dist1 log | interface,info core link up |
| 15.426 | dc1-dist1 log | interface,info traffic link up |
| 15.426 | dc1-dist1 log | interface,info service link up |
| 20.178 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 23.054 | recovery | full lab state after reboot of dc1-dist1: fail |
| 23.543 | dc1-dist1 log | interface,info core link down |
| 23.545 | dc1-dist1 log | interface,info core link up |
| 23.550 | dc1-dist1 log | interface,info traffic link down |
| 23.551 | dc1-dist1 log | interface,info traffic link up |
| 23.557 | dc2-to-dc1-over-dci | 5 pings lost at one ping every 100 ms, traffic stopped for 0.414 to 0.619 s, request absent at destination |
| 23.558 | dc1-dist1 log | interface,info service link down |
| 23.559 | dc1-dist1 log | interface,info service link up |
| 23.597 | dc1-to-dc2-over-dci | 4 pings lost at one ping every 100 ms, traffic stopped for 0.31 to 0.515 s, reply absent at source, request absent at destination |
| 23.691 | dc1-traffic-to-vrrp | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 30.215 | recovery | full lab state after reboot of dc1-dist1: pass |
| 46.216 | step | dc1-dist1 reboot recovery |
| 49.216 | step | Reboot dc1-dist2 |
| 49.314 | reboot | dispatching the reboot to dc1-dist2 |
| 49.354 | dc1-dist1 log | bridge,warning "bridge" peer rebooted |
| 49.355 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 49.357 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 49.358 | reboot | dc1-dist2 command returned: accepted |
| 49.359 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 49.483 | dc1-traffic-to-vrrp | 65 pings lost at one ping every 100 ms, traffic stopped for 6.656 to 6.869 s, reply absent at source |
| 49.579 | dc1-traffic-to-dc1-service | 23 pings lost at one ping every 100 ms, traffic stopped for 2.288 to 2.496 s, reply absent at source |
| 56.675 | dc2-traffic-to-vrrp | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.184 s, reply absent at source |
| 56.763 | dc1-traffic-to-vrrp | 77 pings lost at one ping every 100 ms, traffic stopped for 7.904 to 8.112 s, reply absent at source |
| 61.168 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 63.784 | recovery | full lab state after reboot of dc1-dist2: fail |
| 64.368 | dc1-dist2 log | interface,info core link down |
| 64.370 | dc1-dist2 log | interface,info core link up |
| 64.375 | dc1-dist2 log | interface,info traffic link down |
| 64.377 | dc1-dist2 log | interface,info traffic link up |
| 64.384 | dc1-dist2 log | interface,info service link down |
| 64.385 | dc1-dist2 log | interface,info service link up |
| 64.659 | dc1-traffic-to-dc1-service | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 70.913 | recovery | full lab state after reboot of dc1-dist2: pass |
| 86.914 | step | dc1-dist2 reboot recovery |
| 89.914 | steps | last step ended |
| 92.712 | state | check after the steps: pass |
| 92.712 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 92.712 | state | Every switch runs with spanning tree off. pass |
| 92.712 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 92.712 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 92.712 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 92.712 | state | Both cables of every host are eligible in its LACP bond. pass |
| 92.713 | streams | measurement ended; captures wait for final replies |
| 93.227 | stopped | captures and streams stopped |
| 93.264 | dc1-core1 log | script,info networka distribution-reboot end |
| 93.291 | dc1-core2 log | script,info networka distribution-reboot end |
| 93.314 | dc1-dist1 log | script,info networka distribution-reboot end |
| 93.356 | dc1-dist2 log | script,info networka distribution-reboot end |
| 93.380 | dc1-firewall log | script,info networka distribution-reboot end |
| 93.408 | dc2-core1 log | script,info networka distribution-reboot end |
| 93.435 | dc2-core2 log | script,info networka distribution-reboot end |
| 93.476 | dc2-dist1 log | script,info networka distribution-reboot end |
| 93.501 | dc2-dist2 log | script,info networka distribution-reboot end |
| 93.541 | dc2-firewall log | script,info networka distribution-reboot end |
| 93.545 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
