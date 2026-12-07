# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 119 at one ping every 100 ms | 6.2227 to 6.43205 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 118 at one ping every 100 ms | 6.13601 to 6.34406 s | fail |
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

- Uptime before dispatch was 234 s. The switch reported 11 s at +14.3698 s.
- Full lab state was pass at +22.1608 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.323 | test | reboot-b-primary started in lab two-pair-strict-min-links-1 |
| -1.717 | state | lab state before the test, try 1: pass |
| -1.684 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.636 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.599 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.574 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.571 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.907 | quiet window | clean |
| 3.907 | step | Baseline |
| 7.907 | step | Reboot switch-b1 |
| 7.995 | reboot | dispatching the reboot to switch-b1 |
| 8.037 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 8.038 | reboot | switch-b1 command returned: accepted |
| 8.039 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.040 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 8.040 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.212 | host2-to-host1 | 60 pings lost at one ping every 100 ms, traffic stopped for 6.136 to 6.344 s, request absent at destination |
| 8.213 | host1-to-host2 | 62 pings lost at one ping every 100 ms, traffic stopped for 6.223 to 6.432 s, request absent at destination |
| 11.398 | switch-a1 log | interface,info inter-pair link down |
| 16.137 | switch-b1 log | interface,info lo link up |
| 16.137 | switch-b1 log | interface,info mgmt link up |
| 16.137 | switch-b1 log | interface,info host1 link up |
| 17.667 | switch-a1 log | interface,info inter-pair link up |
| 17.676 | host2-to-host1 | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination |
| 17.749 | host1-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.823 to 6.032 s, reply absent at source, request absent at destination |
| 20.833 | switch-b1 log | bridge,warning "bridge" peer link down |
| 23.055 | switch-b1 log | interface,info inter-pair link up |
| 23.061 | switch-b1 log | interface,info host1 link down |
| 23.063 | switch-b1 log | interface,info host1 link up |
| 23.235 | switch-b2 log | interface,info inter-pair link down |
| 23.565 | switch-b2 log | interface,info inter-pair link up |
| 23.768 | recovery | full lab state after reboot of switch-b1: fail |
| 30.156 | recovery | full lab state after reboot of switch-b1: pass |
| 46.156 | step | Reboot recovery |
| 49.156 | steps | last step ended |
| 51.162 | state | check after the steps: pass |
| 51.162 | state | All four switches run RouterOS 7.26rc1. pass |
| 51.162 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.162 | state | All four switches run with spanning tree off. pass |
| 51.162 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 51.162 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 51.162 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.162 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.162 | streams | measurement ended; captures wait for final replies |
| 51.675 | stopped | captures and streams stopped |
| 51.704 | switch-a1 log | script,info networka reboot-b-primary end |
| 51.747 | switch-a2 log | script,info networka reboot-b-primary end |
| 51.787 | switch-b1 log | script,info networka reboot-b-primary end |
| 51.834 | switch-b2 log | script,info networka reboot-b-primary end |
| 51.836 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
