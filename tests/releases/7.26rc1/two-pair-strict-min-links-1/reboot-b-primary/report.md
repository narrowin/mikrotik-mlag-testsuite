# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 109 at one ping every 100 ms | 5.82501 to 6.03202 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 106 at one ping every 100 ms | 5.72002 to 5.92801 s | fail |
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

- Uptime before dispatch was 233 s. The switch reported 10 s at +13.3854 s.
- Full lab state was pass at +21.1643 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.295 | test | reboot-b-primary started in lab two-pair-strict-min-links-1 |
| -1.691 | state | lab state before the test, try 1: pass |
| -1.663 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.620 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.582 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.540 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.539 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.905 | quiet window | clean |
| 3.906 | step | Baseline |
| 7.906 | step | Reboot switch-b1 |
| 7.988 | reboot | dispatching the reboot to switch-b1 |
| 8.028 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.029 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.030 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.030 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.031 | reboot | switch-b1 command returned: accepted |
| 8.213 | host1-to-host2 | 52 pings lost at one ping every 100 ms, traffic stopped for 5.186 to 5.392 s, request absent at destination |
| 8.220 | host2-to-host1 | 50 pings lost at one ping every 100 ms, traffic stopped for 5.096 to 5.305 s, request absent at destination |
| 11.113 | switch-a1 log | interface,info inter-pair link down |
| 16.010 | switch-b1 log | interface,info lo link up |
| 16.010 | switch-b1 log | interface,info mgmt link up |
| 16.010 | switch-b1 log | interface,info host1 link up |
| 17.601 | switch-a1 log | interface,info inter-pair link up |
| 17.652 | host1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.825 to 6.032 s, reply absent at source, request absent at destination |
| 17.684 | host2-to-host1 | 56 pings lost at one ping every 100 ms, traffic stopped for 5.72 to 5.928 s, request absent at destination |
| 20.749 | switch-b1 log | bridge,warning "bridge" peer link down |
| 22.781 | recovery | full lab state after reboot of switch-b1: fail |
| 23.037 | switch-b1 log | interface,info inter-pair link up |
| 23.045 | switch-b1 log | interface,info host1 link down |
| 23.047 | switch-b1 log | interface,info host1 link up |
| 29.152 | recovery | full lab state after reboot of switch-b1: pass |
| 45.152 | step | Reboot recovery |
| 48.153 | steps | last step ended |
| 50.172 | state | check after the steps: pass |
| 50.172 | state | All four switches run RouterOS 7.26rc1. pass |
| 50.172 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.172 | state | All four switches run with spanning tree off. pass |
| 50.172 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.172 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 50.172 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.172 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.172 | streams | measurement ended; captures wait for final replies |
| 50.680 | stopped | captures and streams stopped |
| 50.721 | switch-a1 log | script,info networka reboot-b-primary end |
| 50.747 | switch-a2 log | script,info networka reboot-b-primary end |
| 50.771 | switch-b1 log | script,info networka reboot-b-primary end |
| 50.814 | switch-b2 log | script,info networka reboot-b-primary end |
| 50.816 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
