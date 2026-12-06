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

- Uptime before dispatch was 78 s. The switch reported 18 s at +25.4309 s.
- Full lab state was fail at +59.9598 s, against a 60 s limit.
- The full lab state did not recover within the deadline.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.648 | test | reboot-b-primary started in lab lts-off-m0-s1 |
| -4.805 | switch-a1 log | script,info networka reboot-b-primary start |
| -3.915 | switch-a2 log | script,info networka reboot-b-primary start |
| -3.063 | switch-b1 log | script,info networka reboot-b-primary start |
| -2.199 | switch-b2 log | script,info networka reboot-b-primary start |
| -2.191 | switch log | marker 'networka reboot-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | All four switches run RouterOS 7.24.7. pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.773 | quiet window | clean |
| 3.774 | step | Baseline |
| 7.775 | step | Reboot switch-b1 |
| 7.903 | reboot | dispatching the reboot to switch-b1 |
| 7.973 | reboot | switch-b1 command returned: accepted |
| 24.637 | switch-b2 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.699 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 25.712 | switch-b2 log | bridge,warning "bridge" peer link down |
| 35.192 | recovery | full lab state after reboot of switch-b1: fail |
| 41.765 | recovery | full lab state after reboot of switch-b1: fail |
| 48.309 | recovery | full lab state after reboot of switch-b1: fail |
| 54.951 | recovery | full lab state after reboot of switch-b1: fail |
| 61.393 | recovery | full lab state after reboot of switch-b1: fail |
| 67.863 | recovery | full lab state after reboot of switch-b1: fail |
| 67.905 | streams | measurement ended; captures wait for final replies |
| 68.861 | stopped | captures and streams stopped |
| 68.862 | run error | Switch recovery exceeded 60 s. |
| 68.896 | switch-a1 log | script,info networka reboot-b-primary end |
| 68.944 | switch-a2 log | script,info networka reboot-b-primary end |
| 69.009 | switch-b1 log | script,info networka reboot-b-primary end |
| 69.053 | switch-b2 log | script,info networka reboot-b-primary end |
| 69.066 | switch log | marker 'networka reboot-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
