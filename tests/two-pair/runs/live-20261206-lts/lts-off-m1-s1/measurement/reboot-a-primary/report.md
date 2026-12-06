# ERROR — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure both directions between the hosts.

- The run stopped: Switch recovery exceeded 60 s.
- Reboot of switch-a1: The full lab state did not recover within the deadline.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | unmeasured | unmeasured | error |

## Reboot of switch-a1

Reboot switch-a1 · error

- Uptime before dispatch was 78 s. The switch reported 24 s at +31.2687 s.
- Full lab state was fail at +59.2218 s, against a 60 s limit.
- The full lab state did not recover within the deadline.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.433 | test | reboot-a-primary started in lab lts-off-m1-s1 |
| -5.373 | switch-a1 log | script,info networka reboot-a-primary start |
| -4.427 | switch-a2 log | script,info networka reboot-a-primary start |
| -3.488 | switch-b1 log | script,info networka reboot-a-primary start |
| -2.493 | switch-b2 log | script,info networka reboot-a-primary start |
| -2.482 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.24.7. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.875 | quiet window | clean |
| 3.876 | step | Baseline |
| 7.877 | step | Reboot switch-a1 |
| 8.010 | reboot | dispatching the reboot to switch-a1 |
| 8.072 | reboot | switch-a1 command returned: accepted |
| 20.126 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.122 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 30.132 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 30.947 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 30.960 | switch-a2 log | bridge,warning "bridge" peer link down |
| 40.965 | recovery | full lab state after reboot of switch-a1: fail |
| 47.610 | recovery | full lab state after reboot of switch-a1: fail |
| 54.148 | recovery | full lab state after reboot of switch-a1: fail |
| 60.705 | recovery | full lab state after reboot of switch-a1: fail |
| 67.232 | recovery | full lab state after reboot of switch-a1: fail |
| 68.013 | streams | measurement ended; captures wait for final replies |
| 68.519 | stopped | captures and streams stopped |
| 68.519 | run error | Switch recovery exceeded 60 s. |
| 68.552 | switch-a1 log | script,info networka reboot-a-primary end |
| 68.591 | switch-a2 log | script,info networka reboot-a-primary end |
| 68.625 | switch-b1 log | script,info networka reboot-a-primary end |
| 68.668 | switch-b2 log | script,info networka reboot-a-primary end |
| 68.674 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
