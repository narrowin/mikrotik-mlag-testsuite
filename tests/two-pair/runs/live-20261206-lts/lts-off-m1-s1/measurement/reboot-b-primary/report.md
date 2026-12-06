# ERROR — reboot-b-primary

Reboot switch-b1 in its checked MLAG primary role of pair B and measure both directions between the hosts.

- The run stopped: Switch recovery exceeded 60 s.
- Reboot of switch-b1: The full lab state did not recover within the deadline.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch-b1 | host1:bond0 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch-b1 | host2:bond0 → host1:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | unmeasured | unmeasured | error |

## Reboot of switch-b1

Reboot switch-b1 · error

- Uptime before dispatch was 78 s. The switch reported 18 s at +25.3313 s.
- Full lab state was fail at +59.7126 s, against a 60 s limit.
- The full lab state did not recover within the deadline.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.745 | test | reboot-b-primary started in lab lts-off-m1-s1 |
| -4.872 | switch-a1 log | script,info networka reboot-b-primary start |
| -3.971 | switch-a2 log | script,info networka reboot-b-primary start |
| -3.088 | switch-b1 log | script,info networka reboot-b-primary start |
| -2.192 | switch-b2 log | script,info networka reboot-b-primary start |
| -2.179 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | All four switches run RouterOS 7.24.7. pass |
| -0.121 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.121 | state | All four switches run with spanning tree off. pass |
| -0.121 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.121 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.067 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.784 | quiet window | clean |
| 3.785 | step | Baseline |
| 7.785 | step | Reboot switch-b1 |
| 7.924 | reboot | dispatching the reboot to switch-b1 |
| 7.986 | reboot | switch-b1 command returned: accepted |
| 20.690 | switch-b2 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.697 | switch-b2 log | bridge,warning MLAG: remote heartbeat timeout |
| 26.284 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 26.289 | switch-b2 log | bridge,warning "bridge" peer link down |
| 34.895 | recovery | full lab state after reboot of switch-b1: fail |
| 41.565 | recovery | full lab state after reboot of switch-b1: fail |
| 48.091 | recovery | full lab state after reboot of switch-b1: fail |
| 54.638 | recovery | full lab state after reboot of switch-b1: fail |
| 61.129 | recovery | full lab state after reboot of switch-b1: fail |
| 67.636 | recovery | full lab state after reboot of switch-b1: fail |
| 67.925 | streams | measurement ended; captures wait for final replies |
| 68.430 | stopped | captures and streams stopped |
| 68.430 | run error | Switch recovery exceeded 60 s. |
| 68.455 | switch-a1 log | script,info networka reboot-b-primary end |
| 68.498 | switch-a2 log | script,info networka reboot-b-primary end |
| 68.536 | switch-b1 log | script,info networka reboot-b-primary end |
| 68.580 | switch-b2 log | script,info networka reboot-b-primary end |
| 68.584 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
