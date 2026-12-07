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

- Uptime before dispatch was 251 s. The switch reported 11 s at +14.4108 s.
- Full lab state was pass at +22.1986 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.294 | test | reboot-a-secondary started in lab two-pair-strict-min-links-1 |
| -1.693 | state | lab state before the test, try 1: pass |
| -1.654 | switch-a1 log | script,info networka reboot-a-secondary start |
| -1.627 | switch-a2 log | script,info networka reboot-a-secondary start |
| -1.590 | switch-b1 log | script,info networka reboot-a-secondary start |
| -1.553 | switch-b2 log | script,info networka reboot-a-secondary start |
| -1.549 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| 3.886 | quiet window | clean |
| 3.886 | step | Baseline |
| 7.886 | step | Reboot switch-a2 |
| 7.972 | reboot | dispatching the reboot to switch-a2 |
| 8.014 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.014 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.015 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.016 | reboot | switch-a2 command returned: accepted |
| 8.017 | switch-a2 log | bridge,warning "bridge" peer link down |
| 10.062 | switch-b2 log | interface,info inter-pair link down |
| 17.762 | switch-b2 log | interface,info inter-pair link up |
| 20.952 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.021 | switch-a2 log | interface,info inter-pair link up |
| 23.028 | switch-a2 log | interface,info host2 link down |
| 23.028 | switch-a2 log | interface,info host2 link up |
| 23.791 | recovery | full lab state after reboot of switch-a2: fail |
| 30.171 | recovery | full lab state after reboot of switch-a2: pass |
| 46.171 | step | Reboot recovery |
| 49.171 | steps | last step ended |
| 51.188 | state | check after the steps: pass |
| 51.188 | state | All four switches run RouterOS 7.26rc1. pass |
| 51.188 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.188 | state | All four switches run with spanning tree off. pass |
| 51.188 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 51.188 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 51.188 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.188 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.188 | streams | measurement ended; captures wait for final replies |
| 51.700 | stopped | captures and streams stopped |
| 51.721 | switch-a1 log | script,info networka reboot-a-secondary end |
| 51.743 | switch-a2 log | script,info networka reboot-a-secondary end |
| 51.777 | switch-b1 log | script,info networka reboot-a-secondary end |
| 51.824 | switch-b2 log | script,info networka reboot-a-secondary end |
| 51.831 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
