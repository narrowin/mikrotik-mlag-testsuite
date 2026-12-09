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
| Reboot dc1-dist1 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 49 at one ping every 100 ms | 4.87648 to 5.08067 s | error |
| Reboot dc1-dist1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 127 at one ping every 100 ms | 6.55428 to 6.75866 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 127 at one ping every 100 ms | 6.55373 to 6.75814 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 68 at one ping every 100 ms | 4.87887 to 5.08312 s | error |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 19 at one ping every 100 ms | 1.87303 to 2.08379 s | fail |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 19 at one ping every 100 ms | 1.76803 to 1.97605 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 147 at one ping every 100 ms | 14.248 to 14.4607 s | fail |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 9 at one ping every 100 ms | 0.83202 to 1.04295 s | fail |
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

- Uptime before dispatch was 296 s. The switch reported 9 s at +12.3301 s.
- Full lab state was pass at +21.6752 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 291 s. The switch reported 9 s at +12.3315 s.
- Full lab state was pass at +21.6694 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.468 | test | distribution-reboot started in lab large-mlag |
| -2.713 | state | lab state before the test, try 1: pass |
| -2.676 | dc1-core1 log | script,info networka distribution-reboot start |
| -2.635 | dc1-core2 log | script,info networka distribution-reboot start |
| -2.595 | dc1-dist1 log | script,info networka distribution-reboot start |
| -2.554 | dc1-dist2 log | script,info networka distribution-reboot start |
| -2.527 | dc1-firewall log | script,info networka distribution-reboot start |
| -2.487 | dc2-core1 log | script,info networka distribution-reboot start |
| -2.442 | dc2-core2 log | script,info networka distribution-reboot start |
| -2.400 | dc2-dist1 log | script,info networka distribution-reboot start |
| -2.358 | dc2-dist2 log | script,info networka distribution-reboot start |
| -2.317 | dc2-firewall log | script,info networka distribution-reboot start |
| -2.309 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.125 | state | Every switch runs with spanning tree off. pass |
| -0.125 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.125 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.125 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.068 | capture | started at dc1-service:bond0 |
| -0.068 | capture | started at dc1-traffic:bond0 |
| -0.068 | capture | started at dc1-traffic:vlan390 |
| -0.068 | capture | started at dc2-service:bond0 |
| -0.068 | capture | started at dc2-traffic:bond0 |
| -0.068 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.010 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.450 | quiet window | clean |
| 4.450 | step | Baseline |
| 8.450 | step | Reboot dc1-dist1 |
| 8.540 | reboot | dispatching the reboot to dc1-dist1 |
| 8.577 | dc1-dist2 log | bridge,warning "bridge" peer rebooted |
| 8.580 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 8.580 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 8.583 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 8.583 | reboot | dc1-dist1 command returned: accepted |
| 8.724 | dc1-traffic-to-dc1-service | 49 pings lost at one ping every 100 ms, traffic stopped for 4.876 to 5.081 s, request absent at destination |
| 8.725 | dc2-to-dc1-over-dci | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.659 s, request absent at destination |
| 8.732 | dc1-traffic-to-vrrp | 49 pings lost at one ping every 100 ms, traffic stopped for 4.879 to 5.083 s, reply absent at source |
| 8.783 | dc1-to-dc2-over-dci | 63 pings lost at one ping every 100 ms, traffic stopped for 6.326 to 6.53 s, reply absent at source, request absent at destination |
| 16.060 | dc2-traffic-to-vrrp | 19 pings lost at one ping every 100 ms, traffic stopped for 1.873 to 2.084 s, reply absent at source |
| 16.100 | dc1-traffic-to-vrrp | 19 pings lost at one ping every 100 ms, traffic stopped for 1.872 to 2.081 s, reply absent at source |
| 17.522 | dc1-to-dc2-over-dci | 64 pings lost at one ping every 100 ms, traffic stopped for 6.554 to 6.759 s, reply absent at source, request absent at destination |
| 17.587 | dc2-to-dc1-over-dci | 64 pings lost at one ping every 100 ms, traffic stopped for 6.554 to 6.758 s, request absent at destination |
| 20.168 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 23.031 | recovery | full lab state after reboot of dc1-dist1: fail |
| 23.591 | dc1-dist1 log | interface,info core link down |
| 23.593 | dc1-dist1 log | interface,info core link up |
| 23.599 | dc1-dist1 log | interface,info traffic link down |
| 23.599 | dc1-dist1 log | interface,info traffic link up |
| 23.603 | dc1-dist1 log | interface,info service link down |
| 23.608 | dc1-dist1 log | interface,info service link up |
| 30.215 | recovery | full lab state after reboot of dc1-dist1: pass |
| 46.215 | step | dc1-dist1 reboot recovery |
| 49.216 | step | Reboot dc1-dist2 |
| 49.320 | reboot | dispatching the reboot to dc1-dist2 |
| 49.348 | dc1-dist1 log | bridge,warning "bridge" peer rebooted |
| 49.349 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 49.350 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 49.352 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 49.363 | reboot | dc1-dist2 command returned: accepted |
| 49.476 | dc1-traffic-to-dc1-service | 18 pings lost at one ping every 100 ms, traffic stopped for 1.768 to 1.976 s, request absent at destination |
| 49.484 | dc1-traffic-to-vrrp | 138 pings lost at one ping every 100 ms, traffic stopped for 14.248 to 14.461 s, reply absent at source |
| 56.091 | dc1-dist2 log | interface,info lo link up |
| 56.091 | dc1-dist2 log | interface,info mgmt link up |
| 56.091 | dc1-dist2 log | interface,info core link up |
| 56.091 | dc1-dist2 log | interface,info traffic link up |
| 56.091 | dc1-dist2 log | interface,info service link up |
| 60.775 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 63.835 | recovery | full lab state after reboot of dc1-dist2: fail |
| 64.140 | dc2-traffic-to-vrrp | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.043 s, reply absent at source |
| 64.148 | dc1-traffic-to-vrrp | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, reply absent at source |
| 64.355 | dc1-dist2 log | interface,info core link down |
| 64.356 | dc1-dist2 log | interface,info core link up |
| 64.361 | dc1-dist2 log | interface,info traffic link down |
| 64.362 | dc1-dist2 log | interface,info traffic link up |
| 64.371 | dc1-dist2 log | interface,info service link down |
| 64.372 | dc1-dist2 log | interface,info service link up |
| 64.556 | dc1-traffic-to-dc1-service | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 70.990 | recovery | full lab state after reboot of dc1-dist2: pass |
| 86.990 | step | dc1-dist2 reboot recovery |
| 89.991 | steps | last step ended |
| 92.741 | state | check after the steps: pass |
| 92.741 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 92.741 | state | Every switch runs with spanning tree off. pass |
| 92.741 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 92.741 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 92.741 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 92.741 | state | Both cables of every host are eligible in its LACP bond. pass |
| 92.741 | streams | measurement ended; captures wait for final replies |
| 93.252 | stopped | captures and streams stopped |
| 93.275 | dc1-core1 log | script,info networka distribution-reboot end |
| 93.298 | dc1-core2 log | script,info networka distribution-reboot end |
| 93.321 | dc1-dist1 log | script,info networka distribution-reboot end |
| 93.347 | dc1-dist2 log | script,info networka distribution-reboot end |
| 93.382 | dc1-firewall log | script,info networka distribution-reboot end |
| 93.416 | dc2-core1 log | script,info networka distribution-reboot end |
| 93.437 | dc2-core2 log | script,info networka distribution-reboot end |
| 93.460 | dc2-dist1 log | script,info networka distribution-reboot end |
| 93.482 | dc2-dist2 log | script,info networka distribution-reboot end |
| 93.517 | dc2-firewall log | script,info networka distribution-reboot end |
| 93.526 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
