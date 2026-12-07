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

- Uptime before dispatch was 225 s. The switch reported 9 s at +12.3335 s.
- Full lab state was pass at +19.6093 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.928 | test | reboot-a-secondary started in lab two-pair |
| -1.374 | state | lab state before the test, try 1: pass |
| -1.340 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.311 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.286 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.249 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.241 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.837 | quiet window | clean |
| 3.837 | step | Baseline |
| 7.837 | step | Reboot switch-a2 |
| 7.916 | reboot | dispatching the reboot to switch-a2 |
| 7.957 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.958 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.958 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.959 | reboot | switch-a2 command returned: accepted |
| 7.960 | switch-a2 log | bridge,warning "bridge" peer link down |
| 14.493 | switch-a2 log | interface,info lo link up |
| 14.493 | switch-a2 log | interface,info mgmt link up |
| 14.493 | switch-a2 log | interface,info inter-pair link up |
| 14.493 | switch-a2 log | interface,info host2 link up |
| 19.246 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.365 | recovery | full lab state after reboot of switch-a2: fail |
| 22.972 | switch-a2 log | interface,info inter-pair link down |
| 22.973 | switch-a2 log | interface,info inter-pair link up |
| 22.979 | switch-a2 log | interface,info host2 link down |
| 22.979 | switch-a2 log | interface,info host2 link up |
| 27.526 | recovery | full lab state after reboot of switch-a2: pass |
| 43.526 | step | Reboot recovery |
| 46.526 | steps | last step ended |
| 48.273 | state | check after the steps: pass |
| 48.273 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 48.273 | state | All four switches run with spanning tree off. pass |
| 48.273 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 48.273 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 48.273 | state | Both cables of every host are eligible in its LACP bond. pass |
| 48.274 | streams | measurement ended; captures wait for final replies |
| 48.782 | stopped | captures and streams stopped |
| 48.809 | switch-a1 log | script,info networka reboot-a-secondary end |
| 48.832 | switch-a2 log | script,info networka reboot-a-secondary end |
| 48.858 | switch-b1 log | script,info networka reboot-a-secondary end |
| 48.898 | switch-b2 log | script,info networka reboot-a-secondary end |
| 48.907 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
