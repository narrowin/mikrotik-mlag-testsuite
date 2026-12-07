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

- Uptime before dispatch was 211 s. The switch reported 10 s at +13.3888 s.
- Full lab state was pass at +21.1958 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.371 | test | reboot-b-secondary started in lab two-pair-strict |
| -1.772 | state | lab state before the test, try 1: pass |
| -1.740 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.715 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.679 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.634 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.626 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.112 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.876 | quiet window | clean |
| 3.876 | step | Baseline |
| 7.876 | step | Reboot switch-b2 |
| 7.970 | reboot | dispatching the reboot to switch-b2 |
| 7.997 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 7.998 | reboot | switch-b2 command returned: accepted |
| 7.998 | switch-b1 log | bridge,warning "bridge" peer link down |
| 7.998 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.000 | switch-b2 log | bridge,warning "bridge" peer link down |
| 19.878 | switch-b2 log | bridge,warning "bridge" peer link down |
| 22.729 | recovery | full lab state after reboot of switch-b2: fail |
| 23.010 | switch-b2 log | interface,info inter-pair link down |
| 23.010 | switch-b2 log | interface,info inter-pair link up |
| 23.016 | switch-b2 log | interface,info host1 link down |
| 23.017 | switch-b2 log | interface,info host1 link up |
| 29.165 | recovery | full lab state after reboot of switch-b2: pass |
| 45.166 | step | Reboot recovery |
| 48.166 | steps | last step ended |
| 50.196 | state | check after the steps: pass |
| 50.196 | state | All four switches run RouterOS 7.26rc1. pass |
| 50.196 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 50.196 | state | All four switches run with spanning tree off. pass |
| 50.196 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 50.196 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 50.196 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 50.196 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.196 | streams | measurement ended; captures wait for final replies |
| 50.709 | stopped | captures and streams stopped |
| 50.733 | switch-a1 log | script,info networka reboot-b-secondary end |
| 50.772 | switch-a2 log | script,info networka reboot-b-secondary end |
| 50.803 | switch-b1 log | script,info networka reboot-b-secondary end |
| 50.832 | switch-b2 log | script,info networka reboot-b-secondary end |
| 50.833 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
