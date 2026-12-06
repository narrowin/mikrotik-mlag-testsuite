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

- Uptime before dispatch was 77 s. The switch reported 24 s at +31.1652 s.
- Full lab state was fail at +59.0777 s, against a 60 s limit.
- The full lab state did not recover within the deadline.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.114 | test | reboot-a-primary started in lab lts-off-m0-s1 |
| -5.214 | switch-a1 log | script,info networka reboot-a-primary start |
| -4.285 | switch-a2 log | script,info networka reboot-a-primary start |
| -3.320 | switch-b1 log | script,info networka reboot-a-primary start |
| -2.391 | switch-b2 log | script,info networka reboot-a-primary start |
| -2.382 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.24.7. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.791 | quiet window | clean |
| 3.791 | step | Baseline |
| 7.792 | step | Reboot switch-a1 |
| 7.935 | reboot | dispatching the reboot to switch-a1 |
| 7.994 | reboot | switch-a1 command returned: accepted |
| 24.224 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 29.222 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 29.468 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 29.481 | switch-a2 log | bridge,warning "bridge" peer link down |
| 40.832 | recovery | full lab state after reboot of switch-a1: fail |
| 47.406 | recovery | full lab state after reboot of switch-a1: fail |
| 53.983 | recovery | full lab state after reboot of switch-a1: fail |
| 60.517 | recovery | full lab state after reboot of switch-a1: fail |
| 67.012 | recovery | full lab state after reboot of switch-a1: fail |
| 67.935 | streams | measurement ended; captures wait for final replies |
| 68.442 | stopped | captures and streams stopped |
| 68.442 | run error | Switch recovery exceeded 60 s. |
| 68.481 | switch-a1 log | script,info networka reboot-a-primary end |
| 68.510 | switch-a2 log | script,info networka reboot-a-primary end |
| 68.570 | switch-b1 log | script,info networka reboot-a-primary end |
| 68.616 | switch-b2 log | script,info networka reboot-a-primary end |
| 68.622 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
