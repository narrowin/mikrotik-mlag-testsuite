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
| Reboot dc1-dist1 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 56 at one ping every 100 ms | 5.60649 to 5.81072 s | fail |
| Reboot dc1-dist1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 134 at one ping every 100 ms | 7.99304 to 8.1976 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 133 at one ping every 100 ms | 8.00879 to 8.21341 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 156 at one ping every 100 ms | 10.1944 to 10.3992 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 10 at one ping every 100 ms | 0.932552 to 1.13685 s | fail |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 26 at one ping every 100 ms | 2.49602 to 2.70504 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 140 at one ping every 100 ms | 8.32101 to 8.53084 s | fail |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 19 at one ping every 100 ms | 1.87104 to 2.07429 s | fail |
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

- Uptime before dispatch was 265 s. The switch reported 11 s at +14.3774 s.
- Full lab state was pass at +23.7218 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 302 s. The switch reported 11 s at +14.4175 s.
- Full lab state was pass at +23.7315 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.594 | test | distribution-reboot started in lab large-mlag |
| -2.659 | state | lab state before the test, try 1: pass |
| -2.636 | dc1-core1 log | script,info networka distribution-reboot start |
| -2.612 | dc1-core2 log | script,info networka distribution-reboot start |
| -2.585 | dc1-dist1 log | script,info networka distribution-reboot start |
| -2.554 | dc1-dist2 log | script,info networka distribution-reboot start |
| -2.519 | dc1-firewall log | script,info networka distribution-reboot start |
| -2.480 | dc2-core1 log | script,info networka distribution-reboot start |
| -2.443 | dc2-core2 log | script,info networka distribution-reboot start |
| -2.419 | dc2-dist1 log | script,info networka distribution-reboot start |
| -2.375 | dc2-dist2 log | script,info networka distribution-reboot start |
| -2.348 | dc2-firewall log | script,info networka distribution-reboot start |
| -2.347 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.144 | state | check before the steps: pass |
| -0.144 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.144 | state | Every switch runs with spanning tree off. pass |
| -0.144 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.144 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.144 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.144 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.084 | capture | started at dc1-service:bond0 |
| -0.084 | capture | started at dc1-traffic:bond0 |
| -0.084 | capture | started at dc1-traffic:vlan390 |
| -0.084 | capture | started at dc2-service:bond0 |
| -0.084 | capture | started at dc2-traffic:bond0 |
| -0.084 | capture | started at dc2-traffic:vlan390 |
| -0.028 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.023 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.018 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.010 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.009 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.005 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.576 | quiet window | clean |
| 4.576 | step | Baseline |
| 8.576 | step | Reboot dc1-dist1 |
| 8.724 | reboot | dispatching the reboot to dc1-dist1 |
| 8.752 | dc1-dist2 log | bridge,warning "bridge" peer rebooted |
| 8.752 | reboot | dc1-dist1 command returned: accepted |
| 8.753 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 8.757 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 8.760 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 8.942 | dc1-to-dc2-over-dci | 79 pings lost at one ping every 100 ms, traffic stopped for 7.993 to 8.198 s, reply absent at source, request absent at destination |
| 8.942 | dc2-to-dc1-over-dci | 78 pings lost at one ping every 100 ms, traffic stopped for 8.009 to 8.213 s, request absent at destination |
| 9.049 | dc1-traffic-to-vrrp | 57 pings lost at one ping every 100 ms, traffic stopped for 5.707 to 5.908 s, reply absent at source |
| 9.127 | dc1-traffic-to-dc1-service | 56 pings lost at one ping every 100 ms, traffic stopped for 5.606 to 5.811 s, request absent at destination |
| 14.957 | dc1-traffic-to-vrrp | 99 pings lost at one ping every 100 ms, traffic stopped for 10.194 to 10.399 s, reply absent at source |
| 17.786 | dc2-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.933 to 1.137 s, reply absent at source |
| 18.551 | dc1-to-dc2-over-dci | 55 pings lost at one ping every 100 ms, traffic stopped for 5.616 to 5.821 s, reply absent at source, request absent at destination |
| 18.567 | dc2-to-dc1-over-dci | 55 pings lost at one ping every 100 ms, traffic stopped for 5.616 to 5.821 s, request absent at destination |
| 22.017 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 23.762 | dc1-dist1 log | interface,info core link down |
| 23.764 | dc1-dist1 log | interface,info core link up |
| 23.772 | dc1-dist1 log | interface,info traffic link down |
| 23.772 | dc1-dist1 log | interface,info traffic link up |
| 23.777 | dc1-dist1 log | interface,info service link down |
| 23.783 | dc1-dist1 log | interface,info service link up |
| 25.267 | recovery | full lab state after reboot of dc1-dist1: fail |
| 32.446 | recovery | full lab state after reboot of dc1-dist1: pass |
| 48.446 | step | dc1-dist1 reboot recovery |
| 51.447 | step | Reboot dc1-dist2 |
| 51.560 | reboot | dispatching the reboot to dc1-dist2 |
| 51.599 | dc1-dist1 log | bridge,warning "bridge" peer rebooted |
| 51.600 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 51.601 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 51.604 | reboot | dc1-dist2 command returned: accepted |
| 51.605 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 51.735 | dc1-traffic-to-vrrp | 81 pings lost at one ping every 100 ms, traffic stopped for 8.321 to 8.531 s, reply absent at source |
| 51.751 | dc1-traffic-to-dc1-service | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.705 s, request absent at destination |
| 60.801 | dc2-traffic-to-vrrp | 19 pings lost at one ping every 100 ms, traffic stopped for 1.871 to 2.074 s, reply absent at source |
| 60.861 | dc1-traffic-to-vrrp | 59 pings lost at one ping every 100 ms, traffic stopped for 6.034 to 6.239 s, reply absent at source |
| 65.051 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 66.602 | dc1-dist2 log | interface,info core link down |
| 66.602 | dc1-dist2 log | interface,info core link up |
| 66.609 | dc1-dist2 log | interface,info traffic link down |
| 66.610 | dc1-dist2 log | interface,info traffic link up |
| 66.615 | dc1-dist2 log | interface,info service link down |
| 66.615 | dc1-dist2 log | interface,info service link up |
| 66.935 | dc1-traffic-to-dc1-service | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 68.130 | recovery | full lab state after reboot of dc1-dist2: fail |
| 75.292 | recovery | full lab state after reboot of dc1-dist2: pass |
| 91.292 | step | dc1-dist2 reboot recovery |
| 94.292 | steps | last step ended |
| 97.068 | state | check after the steps: pass |
| 97.068 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 97.068 | state | Every switch runs with spanning tree off. pass |
| 97.068 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 97.068 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 97.068 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 97.068 | state | Both cables of every host are eligible in its LACP bond. pass |
| 97.068 | streams | measurement ended; captures wait for final replies |
| 97.580 | stopped | captures and streams stopped |
| 97.603 | dc1-core1 log | script,info networka distribution-reboot end |
| 97.624 | dc1-core2 log | script,info networka distribution-reboot end |
| 97.648 | dc1-dist1 log | script,info networka distribution-reboot end |
| 97.671 | dc1-dist2 log | script,info networka distribution-reboot end |
| 97.706 | dc1-firewall log | script,info networka distribution-reboot end |
| 97.736 | dc2-core1 log | script,info networka distribution-reboot end |
| 97.764 | dc2-core2 log | script,info networka distribution-reboot end |
| 97.790 | dc2-dist1 log | script,info networka distribution-reboot end |
| 97.814 | dc2-dist2 log | script,info networka distribution-reboot end |
| 97.846 | dc2-firewall log | script,info networka distribution-reboot end |
| 97.848 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
