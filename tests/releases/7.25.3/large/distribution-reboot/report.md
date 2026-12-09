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
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 94 at one ping every 100 ms | 9.67338 to 9.87671 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 95 at one ping every 100 ms | 9.77812 to 9.98237 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 24 at one ping every 100 ms | 2.18499 to 2.39464 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 95 at one ping every 100 ms | 9.77599 to 9.98706 s | fail |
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

- Uptime before dispatch was 233 s. The switch reported 10 s at +13.3704 s.
- Full lab state was pass at +15.5411 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 268 s. The switch reported 10 s at +13.3369 s.
- Full lab state was pass at +15.4889 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.391 | test | distribution-reboot started in lab large-mlag |
| -2.618 | state | lab state before the test, try 1: pass |
| -2.587 | dc1-core1 log | script,info networka distribution-reboot start |
| -2.562 | dc1-core2 log | script,info networka distribution-reboot start |
| -2.526 | dc1-dist1 log | script,info networka distribution-reboot start |
| -2.497 | dc1-dist2 log | script,info networka distribution-reboot start |
| -2.457 | dc1-firewall log | script,info networka distribution-reboot start |
| -2.421 | dc2-core1 log | script,info networka distribution-reboot start |
| -2.391 | dc2-core2 log | script,info networka distribution-reboot start |
| -2.359 | dc2-dist1 log | script,info networka distribution-reboot start |
| -2.317 | dc2-dist2 log | script,info networka distribution-reboot start |
| -2.282 | dc2-firewall log | script,info networka distribution-reboot start |
| -2.277 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.125 | state | Every switch runs with spanning tree off. pass |
| -0.125 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.125 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.125 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.068 | capture | started at dc1-service:bond0 |
| -0.067 | capture | started at dc1-traffic:bond0 |
| -0.067 | capture | started at dc1-traffic:vlan390 |
| -0.067 | capture | started at dc2-service:bond0 |
| -0.067 | capture | started at dc2-traffic:bond0 |
| -0.067 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.333 | quiet window | clean |
| 4.333 | step | Baseline |
| 8.333 | step | Reboot dc1-dist1 |
| 8.428 | reboot | dispatching the reboot to dc1-dist1 |
| 8.471 | reboot | dc1-dist1 command returned: accepted |
| 8.588 | dc2-to-dc1-over-dci | 95 pings lost at one ping every 100 ms, traffic stopped for 9.778 to 9.982 s, request absent at destination |
| 8.646 | dc1-to-dc2-over-dci | 94 pings lost at one ping every 100 ms, traffic stopped for 9.673 to 9.877 s, reply absent at source, request absent at destination |
| 15.778 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 15.781 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 23.969 | recovery | full lab state after reboot of dc1-dist1: pass |
| 39.970 | step | dc1-dist1 reboot recovery |
| 42.970 | step | Reboot dc1-dist2 |
| 43.087 | reboot | dispatching the reboot to dc1-dist2 |
| 43.114 | reboot | dc1-dist2 command returned: accepted |
| 43.254 | dc1-traffic-to-dc1-service | 22 pings lost at one ping every 100 ms, traffic stopped for 2.185 to 2.395 s, request absent at destination |
| 43.254 | dc1-traffic-to-vrrp | 95 pings lost at one ping every 100 ms, traffic stopped for 9.776 to 9.987 s, reply absent at source |
| 50.647 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 50.648 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 53.134 | dc1-traffic-to-dc1-service | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination |
| 58.576 | recovery | full lab state after reboot of dc1-dist2: pass |
| 74.576 | step | dc1-dist2 reboot recovery |
| 77.576 | steps | last step ended |
| 80.326 | state | check after the steps: pass |
| 80.326 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 80.326 | state | Every switch runs with spanning tree off. pass |
| 80.326 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 80.326 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 80.326 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 80.326 | state | Both cables of every host are eligible in its LACP bond. pass |
| 80.326 | streams | measurement ended; captures wait for final replies |
| 80.838 | stopped | captures and streams stopped |
| 80.864 | dc1-core1 log | script,info networka distribution-reboot end |
| 80.889 | dc1-core2 log | script,info networka distribution-reboot end |
| 80.924 | dc1-dist1 log | script,info networka distribution-reboot end |
| 80.946 | dc1-dist2 log | script,info networka distribution-reboot end |
| 80.988 | dc1-firewall log | script,info networka distribution-reboot end |
| 81.013 | dc2-core1 log | script,info networka distribution-reboot end |
| 81.033 | dc2-core2 log | script,info networka distribution-reboot end |
| 81.066 | dc2-dist1 log | script,info networka distribution-reboot end |
| 81.091 | dc2-dist2 log | script,info networka distribution-reboot end |
| 81.115 | dc2-firewall log | script,info networka distribution-reboot end |
| 81.116 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
