# PASS — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 251 s. The switch reported 11 s at +14.3814 s.
- Full lab state was pass at +22.1267 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.287 | test | reboot-a-secondary started in lab two-pair-strict-min-links-1 |
| -1.700 | state | lab state before the test, try 1: pass |
| -1.664 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.618 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.579 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.538 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.528 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| 3.915 | quiet window | clean |
| 3.915 | step | Baseline |
| 7.915 | step | Reboot switch-a2 |
| 8.000 | reboot | dispatching the reboot to switch-a2 |
| 8.044 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.045 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.045 | reboot | switch-a2 command returned: accepted |
| 8.047 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.051 | switch-a2 log | bridge,warning "bridge" peer link down |
| 10.451 | switch-b2 log | interface,info inter-pair link down |
| 18.591 | switch-b2 log | interface,info inter-pair link up |
| 20.983 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.056 | switch-a2 log | interface,info inter-pair link up |
| 23.062 | switch-a2 log | interface,info host2 link down |
| 23.063 | switch-a2 log | interface,info host2 link up |
| 23.749 | recovery | full lab state after reboot of switch-a2: fail |
| 30.127 | recovery | full lab state after reboot of switch-a2: pass |
| 46.127 | step | Reboot recovery |
| 49.128 | steps | last step ended |
| 51.119 | state | check after the steps: pass |
| 51.119 | state | All four switches run RouterOS 7.26rc1. pass |
| 51.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.119 | state | All four switches run with spanning tree off. pass |
| 51.119 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 51.119 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 51.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.119 | streams | measurement ended; captures wait for final replies |
| 51.634 | stopped | captures and streams stopped |
| 51.667 | switch-a1 log | script,info networka reboot-a-secondary end |
| 51.702 | switch-a2 log | script,info networka reboot-a-secondary end |
| 51.748 | switch-b1 log | script,info networka reboot-a-secondary end |
| 51.779 | switch-b2 log | script,info networka reboot-a-secondary end |
| 51.781 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
