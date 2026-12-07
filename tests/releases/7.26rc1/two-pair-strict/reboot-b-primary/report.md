# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 123 at one ping every 100 ms | 6.744 to 6.95202 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 123 at one ping every 100 ms | 6.76001 to 6.96801 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b1

Reboot switch-b1 · pass

- Uptime before dispatch was 259 s. The switch reported 10 s at +13.3324 s.
- Full lab state was pass at +21.113 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.291 | test | reboot-b-primary started in lab two-pair-strict |
| -1.688 | state | lab state before the test, try 1: pass |
| -1.652 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.612 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.583 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.557 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.555 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.111 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.876 | quiet window | clean |
| 3.876 | step | Baseline |
| 7.876 | step | Reboot switch-b1 |
| 7.957 | reboot | dispatching the reboot to switch-b1 |
| 7.996 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.997 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.998 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.000 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.000 | reboot | switch-b1 command returned: accepted |
| 8.214 | host2-to-host1 | 66 pings lost at one ping every 100 ms, traffic stopped for 6.76 to 6.968 s, request absent at destination |
| 8.214 | host1-to-host2 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.744 to 6.952 s, reply absent at source, request absent at destination |
| 17.342 | host2-to-host1 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.824 to 6.032 s, request absent at destination |
| 17.410 | host1-to-host2 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.724 to 5.928 s, reply absent at source, request absent at destination |
| 20.012 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.692 | recovery | full lab state after reboot of switch-b1: fail |
| 23.001 | switch-b1 log | interface,info inter-pair link down |
| 23.003 | switch-b1 log | interface,info inter-pair link up |
| 23.008 | switch-b1 log | interface,info host1 link down |
| 23.010 | switch-b1 log | interface,info host1 link up |
| 29.070 | recovery | full lab state after reboot of switch-b1: pass |
| 45.070 | step | Reboot recovery |
| 48.071 | steps | last step ended |
| 50.055 | state | check after the steps: pass |
| 50.055 | state | All four switches run RouterOS 7.26rc1. pass |
| 50.055 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.055 | state | All four switches run with spanning tree off. pass |
| 50.055 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.055 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.055 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.055 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.056 | streams | measurement ended; captures wait for final replies |
| 50.568 | stopped | captures and streams stopped |
| 50.594 | switch-a1 log | script,info networka reboot-b-primary end |
| 50.625 | switch-a2 log | script,info networka reboot-b-primary end |
| 50.656 | switch-b1 log | script,info networka reboot-b-primary end |
| 50.684 | switch-b2 log | script,info networka reboot-b-primary end |
| 50.689 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
