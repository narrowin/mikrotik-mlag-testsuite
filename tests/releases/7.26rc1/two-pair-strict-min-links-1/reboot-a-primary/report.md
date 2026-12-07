# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 116 at one ping every 100 ms | 6.24101 to 6.44902 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 118 at one ping every 100 ms | 6.22405 to 6.43304 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 269 s. The switch reported 10 s at +13.3826 s.
- Full lab state was pass at +21.1419 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.299 | test | reboot-a-primary started in lab two-pair-strict-min-links-1 |
| -1.700 | state | lab state before the test, try 1: pass |
| -1.660 | switch-a1 log | script,info networka reboot-a-primary start |
| -1.627 | switch-a2 log | script,info networka reboot-a-primary start |
| -1.602 | switch-b1 log | script,info networka reboot-a-primary start |
| -1.571 | switch-b2 log | script,info networka reboot-a-primary start |
| -1.566 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.919 | quiet window | clean |
| 3.919 | step | Baseline |
| 7.920 | step | Reboot switch-a1 |
| 8.009 | reboot | dispatching the reboot to switch-a1 |
| 8.052 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.052 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.053 | reboot | switch-a1 command returned: accepted |
| 8.054 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.054 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.208 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.241 to 6.449 s, request absent at destination |
| 8.217 | host2-to-host1 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.224 to 6.433 s, request absent at destination |
| 11.420 | switch-b1 log | interface,info inter-pair link down |
| 15.893 | switch-a1 log | interface,info lo link up |
| 15.893 | switch-a1 log | interface,info mgmt link up |
| 15.893 | switch-a1 log | interface,info host2 link up |
| 17.470 | switch-b1 log | interface,info inter-pair link up |
| 17.545 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.719 to 5.927 s, reply absent at source |
| 17.568 | host1-to-host2 | 55 pings lost at one ping every 100 ms, traffic stopped for 5.616 to 5.824 s, request absent at destination |
| 20.528 | switch-a1 log | bridge,warning "bridge" peer link down |
| 22.804 | recovery | full lab state after reboot of switch-a1: fail |
| 23.065 | switch-a1 log | interface,info inter-pair link up |
| 23.074 | switch-a1 log | interface,info host2 link down |
| 23.074 | switch-a1 log | interface,info host2 link up |
| 29.151 | recovery | full lab state after reboot of switch-a1: pass |
| 45.151 | step | Reboot recovery |
| 48.152 | steps | last step ended |
| 50.141 | state | check after the steps: pass |
| 50.141 | state | All four switches run RouterOS 7.26rc1. pass |
| 50.141 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.141 | state | All four switches run with spanning tree off. pass |
| 50.141 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.141 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 50.141 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.141 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.141 | streams | measurement ended; captures wait for final replies |
| 50.649 | stopped | captures and streams stopped |
| 50.669 | switch-a1 log | script,info networka reboot-a-primary end |
| 50.694 | switch-a2 log | script,info networka reboot-a-primary end |
| 50.724 | switch-b1 log | script,info networka reboot-a-primary end |
| 50.751 | switch-b2 log | script,info networka reboot-a-primary end |
| 50.754 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
