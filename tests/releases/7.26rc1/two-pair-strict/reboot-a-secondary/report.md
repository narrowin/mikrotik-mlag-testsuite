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

- Uptime before dispatch was 256 s. The switch reported 10 s at +12.2861 s.
- Full lab state was pass at +20.1213 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.215 | test | reboot-a-secondary started in lab two-pair-strict |
| -1.674 | state | lab state before the test, try 1: pass |
| -1.647 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.616 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.575 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.541 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.540 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.109 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.813 | quiet window | clean |
| 3.813 | step | Baseline |
| 7.814 | step | Reboot switch-a2 |
| 7.876 | reboot | dispatching the reboot to switch-a2 |
| 7.914 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 7.914 | switch-a1 log | bridge,warning "bridge" peer link down |
| 7.915 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 7.916 | switch-a2 log | bridge,warning "bridge" peer link down |
| 7.919 | reboot | switch-a2 command returned: accepted |
| 14.200 | switch-a2 log | interface,info lo link up |
| 14.200 | switch-a2 log | interface,info mgmt link up |
| 14.200 | switch-a2 log | interface,info inter-pair link up |
| 14.200 | switch-a2 log | interface,info host2 link up |
| 18.984 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.604 | recovery | full lab state after reboot of switch-a2: fail |
| 22.921 | switch-a2 log | interface,info inter-pair link down |
| 22.922 | switch-a2 log | interface,info inter-pair link up |
| 22.925 | switch-a2 log | interface,info host2 link down |
| 22.927 | switch-a2 log | interface,info host2 link up |
| 27.997 | recovery | full lab state after reboot of switch-a2: pass |
| 43.997 | step | Reboot recovery |
| 46.998 | steps | last step ended |
| 49.003 | state | check after the steps: pass |
| 49.003 | state | All four switches run RouterOS 7.26rc1. pass |
| 49.003 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 49.003 | state | All four switches run with spanning tree off. pass |
| 49.003 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 49.003 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 49.003 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 49.003 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.003 | streams | measurement ended; captures wait for final replies |
| 49.515 | stopped | captures and streams stopped |
| 49.543 | switch-a1 log | script,info networka reboot-a-secondary end |
| 49.575 | switch-a2 log | script,info networka reboot-a-secondary end |
| 49.621 | switch-b1 log | script,info networka reboot-a-secondary end |
| 49.660 | switch-b2 log | script,info networka reboot-a-secondary end |
| 49.665 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
