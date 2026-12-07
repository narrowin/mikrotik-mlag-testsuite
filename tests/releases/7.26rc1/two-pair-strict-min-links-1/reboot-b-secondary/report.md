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

- Uptime before dispatch was 216 s. The switch reported 11 s at +14.4039 s.
- Full lab state was pass at +22.2493 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.343 | test | reboot-b-secondary started in lab two-pair-strict-min-links-1 |
| -1.725 | state | lab state before the test, try 1: pass |
| -1.684 | switch-a1 log | script,info networka reboot-b-secondary start |
| -1.656 | switch-a2 log | script,info networka reboot-b-secondary start |
| -1.618 | switch-b1 log | script,info networka reboot-b-secondary start |
| -1.576 | switch-b2 log | script,info networka reboot-b-secondary start |
| -1.573 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.913 | quiet window | clean |
| 3.913 | step | Baseline |
| 7.913 | step | Reboot switch-b2 |
| 7.995 | reboot | dispatching the reboot to switch-b2 |
| 8.035 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.036 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.036 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.038 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.038 | reboot | switch-b2 command returned: accepted |
| 10.825 | switch-a2 log | interface,info inter-pair link down |
| 18.635 | switch-a2 log | interface,info inter-pair link up |
| 20.976 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.044 | switch-b2 log | interface,info inter-pair link up |
| 23.051 | switch-b2 log | interface,info host1 link down |
| 23.051 | switch-b2 log | interface,info host1 link up |
| 23.806 | recovery | full lab state after reboot of switch-b2: fail |
| 30.244 | recovery | full lab state after reboot of switch-b2: pass |
| 46.245 | step | Reboot recovery |
| 49.245 | steps | last step ended |
| 51.202 | state | check after the steps: pass |
| 51.202 | state | All four switches run RouterOS 7.26rc1. pass |
| 51.202 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.202 | state | All four switches run with spanning tree off. pass |
| 51.202 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 51.202 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 51.202 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.202 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.202 | streams | measurement ended; captures wait for final replies |
| 51.713 | stopped | captures and streams stopped |
| 51.740 | switch-a1 log | script,info networka reboot-b-secondary end |
| 51.767 | switch-a2 log | script,info networka reboot-b-secondary end |
| 51.808 | switch-b1 log | script,info networka reboot-b-secondary end |
| 51.851 | switch-b2 log | script,info networka reboot-b-secondary end |
| 51.854 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
