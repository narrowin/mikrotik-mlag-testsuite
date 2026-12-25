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
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 121 at one ping every 100 ms | 6.34401 to 6.55779 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 6.45253 to 6.65596 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 10 at one ping every 100 ms | 0.936011 to 1.14503 s | pass |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 9 at one ping every 100 ms | 0.832018 to 1.04002 s | fail |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 24 at one ping every 100 ms | 2.393 to 2.60001 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 144 at one ping every 100 ms | 14.873 to 15.08 s | fail |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 29 at one ping every 100 ms | 2.91202 to 3.12002 s | fail |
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

- Uptime before dispatch was 243 s. The switch reported 4 s at +7.33549 s.
- Full lab state was pass at +24.4067 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 286 s. The switch reported 4 s at +7.33695 s.
- Full lab state was pass at +24.3488 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.564 | test | distribution-reboot started in lab large-mlag |
| -0.759 | state | lab state before the test, try 1: pass |
| -0.736 | dc1-core1 log | script,info networka distribution-reboot start |
| -0.707 | dc1-core2 log | script,info networka distribution-reboot start |
| -0.665 | dc1-dist1 log | script,info networka distribution-reboot start |
| -0.620 | dc1-dist2 log | script,info networka distribution-reboot start |
| -0.591 | dc1-firewall log | script,info networka distribution-reboot start |
| -0.547 | dc2-core1 log | script,info networka distribution-reboot start |
| -0.512 | dc2-core2 log | script,info networka distribution-reboot start |
| -0.472 | dc2-dist1 log | script,info networka distribution-reboot start |
| -0.442 | dc2-dist2 log | script,info networka distribution-reboot start |
| -0.409 | dc2-firewall log | script,info networka distribution-reboot start |
| -0.406 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.128 | state | Every switch runs with spanning tree off. pass |
| -0.128 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.128 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.128 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.128 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.015 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.370 | quiet window | clean |
| 4.370 | step | Baseline |
| 8.370 | step | Reboot dc1-dist1 |
| 8.487 | reboot | dispatching the reboot to dc1-dist1 |
| 8.525 | dc1-dist2 log | bridge,warning "bridge" peer rebooted |
| 8.525 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 8.527 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 8.527 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 8.531 | reboot | dc1-dist1 command returned: accepted |
| 8.649 | dc2-to-dc1-over-dci | 63 pings lost at one ping every 100 ms, traffic stopped for 6.453 to 6.656 s, request absent at destination |
| 8.733 | dc1-to-dc2-over-dci | 62 pings lost at one ping every 100 ms, traffic stopped for 6.344 to 6.558 s, reply absent at source, request absent at destination |
| 15.797 | dc1-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.145 s, reply absent at source |
| 15.829 | dc2-traffic-to-vrrp | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, reply absent at source |
| 17.419 | dc2-to-dc1-over-dci | 59 pings lost at one ping every 100 ms, traffic stopped for 6.034 to 6.239 s, request absent at destination |
| 17.489 | dc1-to-dc2-over-dci | 59 pings lost at one ping every 100 ms, traffic stopped for 6.028 to 6.233 s, request absent at destination |
| 18.193 | recovery | full lab state after reboot of dc1-dist1: fail |
| 20.079 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 23.538 | dc1-dist1 log | interface,info core link down |
| 23.538 | dc1-dist1 log | interface,info core link up |
| 23.543 | dc1-dist1 log | interface,info traffic link down |
| 23.543 | dc1-dist1 log | interface,info traffic link up |
| 23.547 | dc1-dist1 log | interface,info service link down |
| 23.549 | dc1-dist1 log | interface,info service link up |
| 25.545 | recovery | full lab state after reboot of dc1-dist1: error |
| 32.894 | recovery | full lab state after reboot of dc1-dist1: pass |
| 48.894 | step | dc1-dist1 reboot recovery |
| 51.895 | step | Reboot dc1-dist2 |
| 52.005 | reboot | dispatching the reboot to dc1-dist2 |
| 52.044 | dc1-dist1 log | bridge,warning "bridge" peer rebooted |
| 52.044 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 52.047 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 52.047 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 52.048 | reboot | dc1-dist2 command returned: accepted |
| 52.189 | dc1-traffic-to-vrrp | 144 pings lost at one ping every 100 ms, traffic stopped for 14.873 to 15.08 s, reply absent at source |
| 52.197 | dc1-traffic-to-dc1-service | 24 pings lost at one ping every 100 ms, traffic stopped for 2.393 to 2.6 s, request absent at destination |
| 58.861 | dc2-traffic-to-vrrp | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source |
| 61.673 | recovery | full lab state after reboot of dc1-dist2: fail |
| 63.650 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 67.049 | dc1-dist2 log | interface,info core link down |
| 67.051 | dc1-dist2 log | interface,info core link up |
| 67.055 | dc1-dist2 log | interface,info traffic link down |
| 67.057 | dc1-dist2 log | interface,info traffic link up |
| 67.065 | dc1-dist2 log | interface,info service link down |
| 67.067 | dc1-dist2 log | interface,info service link up |
| 69.000 | recovery | full lab state after reboot of dc1-dist2: error |
| 76.354 | recovery | full lab state after reboot of dc1-dist2: pass |
| 92.354 | step | dc1-dist2 reboot recovery |
| 95.354 | steps | last step ended |
| 96.246 | state | check after the steps: pass |
| 96.246 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 96.246 | state | Every switch runs with spanning tree off. pass |
| 96.246 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 96.246 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 96.246 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 96.246 | state | Both cables of every host are eligible in its LACP bond. pass |
| 96.246 | streams | measurement ended; captures wait for final replies |
| 96.758 | stopped | captures and streams stopped |
| 96.786 | dc1-core1 log | script,info networka distribution-reboot end |
| 96.823 | dc1-core2 log | script,info networka distribution-reboot end |
| 96.853 | dc1-dist1 log | script,info networka distribution-reboot end |
| 96.881 | dc1-dist2 log | script,info networka distribution-reboot end |
| 96.910 | dc1-firewall log | script,info networka distribution-reboot end |
| 96.938 | dc2-core1 log | script,info networka distribution-reboot end |
| 96.966 | dc2-core2 log | script,info networka distribution-reboot end |
| 97.011 | dc2-dist1 log | script,info networka distribution-reboot end |
| 97.038 | dc2-dist2 log | script,info networka distribution-reboot end |
| 97.073 | dc2-firewall log | script,info networka distribution-reboot end |
| 97.078 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
