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

- Uptime before dispatch was 283 s. The switch reported 18 s at +21.3163 s.
- Full lab state was pass at +22.692 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.318 | test | reboot-a-secondary started in lab two-pair-strict |
| -1.736 | state | lab state before the test, try 1: pass |
| -1.706 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.669 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.623 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.581 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.574 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| 3.869 | quiet window | clean |
| 3.869 | step | Baseline |
| 7.869 | step | Reboot switch-a2 |
| 7.961 | reboot | dispatching the reboot to switch-a2 |
| 8.002 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.003 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.003 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.004 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.005 | reboot | switch-a2 command returned: accepted |
| 30.653 | recovery | full lab state after reboot of switch-a2: pass |
| 46.653 | step | Reboot recovery |
| 49.654 | steps | last step ended |
| 51.612 | state | check after the steps: pass |
| 51.612 | state | All four switches run RouterOS 7.26rc1. pass |
| 51.612 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.612 | state | All four switches run with spanning tree off. pass |
| 51.612 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 51.612 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 51.612 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.612 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.612 | streams | measurement ended; captures wait for final replies |
| 52.120 | stopped | captures and streams stopped |
| 52.145 | switch-a1 log | script,info networka reboot-a-secondary end |
| 52.174 | switch-a2 log | script,info networka reboot-a-secondary end |
| 52.201 | switch-b1 log | script,info networka reboot-a-secondary end |
| 52.235 | switch-b2 log | script,info networka reboot-a-secondary end |
| 52.241 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
