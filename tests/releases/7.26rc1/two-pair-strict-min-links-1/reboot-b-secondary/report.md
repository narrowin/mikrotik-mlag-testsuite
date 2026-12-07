# PASS — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure both directions between the hosts.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 217 s. The switch reported 11 s at +14.3446 s.
- Full lab state was pass at +22.1288 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.305 | test | reboot-b-secondary started in lab two-pair-strict-min-links-1 |
| -1.690 | state | lab state before the test, try 1: pass |
| -1.661 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.619 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.579 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.541 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.539 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.112 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.893 | quiet window | clean |
| 3.893 | step | Baseline |
| 7.893 | step | Reboot switch-b2 |
| 7.993 | reboot | dispatching the reboot to switch-b2 |
| 8.021 | reboot | switch-b2 command returned: accepted |
| 8.022 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.023 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.024 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.024 | switch-b2 log | bridge,warning "bridge" peer link down |
| 11.403 | switch-a2 log | interface,info inter-pair link down |
| 18.553 | switch-a2 log | interface,info inter-pair link up |
| 20.978 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.033 | switch-b2 log | interface,info inter-pair link up |
| 23.039 | switch-b2 log | interface,info host1 link down |
| 23.040 | switch-b2 log | interface,info host1 link up |
| 23.740 | recovery | full lab state after reboot of switch-b2: fail |
| 30.122 | recovery | full lab state after reboot of switch-b2: pass |
| 46.122 | step | Reboot recovery |
| 49.122 | steps | last step ended |
| 51.113 | state | check after the steps: pass |
| 51.113 | state | All four switches run RouterOS 7.26rc1. pass |
| 51.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.113 | state | All four switches run with spanning tree off. pass |
| 51.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 51.113 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 51.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.113 | streams | measurement ended; captures wait for final replies |
| 51.626 | stopped | captures and streams stopped |
| 51.650 | switch-a1 log | script,info networka reboot-b-secondary end |
| 51.680 | switch-a2 log | script,info networka reboot-b-secondary end |
| 51.705 | switch-b1 log | script,info networka reboot-b-secondary end |
| 51.731 | switch-b2 log | script,info networka reboot-b-secondary end |
| 51.734 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
