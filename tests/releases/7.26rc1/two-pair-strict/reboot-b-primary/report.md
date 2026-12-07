# FAIL — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- Step Reboot switch-b1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | 133 at one ping every 100 ms | 13.527 to 13.737 s | fail |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | 131 at one ping every 100 ms | 13.519 to 13.729 s | fail |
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

- Uptime before dispatch was 229 s. The switch reported 10 s at +12.3387 s.
- Full lab state was pass at +20.046 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.202 | test | reboot-b-primary started in lab two-pair-strict |
| -1.676 | state | lab state before the test, try 1: pass |
| -1.655 | switch-a1 log | script,info networka reboot-b-primary start |
| -1.628 | switch-a2 log | script,info networka reboot-b-primary start |
| -1.601 | switch-b1 log | script,info networka reboot-b-primary start |
| -1.556 | switch-b2 log | script,info networka reboot-b-primary start |
| -1.552 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.109 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.800 | quiet window | clean |
| 3.800 | step | Baseline |
| 7.800 | step | Reboot switch-b1 |
| 7.868 | reboot | dispatching the reboot to switch-b1 |
| 7.911 | switch-b2 log | bridge,warning "bridge" peer rebooted |
| 7.912 | switch-b2 log | bridge,warning "bridge" peer link down |
| 7.912 | reboot | switch-b1 command returned: accepted |
| 7.913 | switch-b1 log | bridge,warning "bridge" peer disconnected |
| 7.914 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.111 | host1-to-host2 | 133 pings lost at one ping every 100 ms, traffic stopped for 13.527 to 13.737 s, request absent at destination |
| 8.111 | host2-to-host1 | 131 pings lost at one ping every 100 ms, traffic stopped for 13.519 to 13.729 s, request absent at destination |
| 13.998 | switch-b1 log | interface,info lo link up |
| 13.998 | switch-b1 log | interface,info mgmt link up |
| 13.998 | switch-b1 log | interface,info inter-pair link up |
| 13.998 | switch-b1 log | interface,info host1 link up |
| 18.781 | switch-b1 log | bridge,warning "bridge" peer link down |
| 21.568 | recovery | full lab state after reboot of switch-b1: fail |
| 22.920 | switch-b1 log | interface,info inter-pair link down |
| 22.921 | switch-b1 log | interface,info inter-pair link up |
| 22.925 | switch-b1 log | interface,info host1 link down |
| 22.927 | switch-b1 log | interface,info host1 link up |
| 27.914 | recovery | full lab state after reboot of switch-b1: pass |
| 43.914 | step | Reboot recovery |
| 46.914 | steps | last step ended |
| 48.914 | state | check after the steps: pass |
| 48.914 | state | All four switches run RouterOS 7.26rc1. pass |
| 48.914 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.914 | state | All four switches run with spanning tree off. pass |
| 48.914 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 48.914 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 48.914 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.914 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.914 | streams | measurement ended; captures wait for final replies |
| 49.425 | stopped | captures and streams stopped |
| 49.449 | switch-a1 log | script,info networka reboot-b-primary end |
| 49.485 | switch-a2 log | script,info networka reboot-b-primary end |
| 49.532 | switch-b1 log | script,info networka reboot-b-primary end |
| 49.572 | switch-b2 log | script,info networka reboot-b-primary end |
| 49.580 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
