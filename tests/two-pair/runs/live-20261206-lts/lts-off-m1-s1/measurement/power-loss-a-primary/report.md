# ERROR — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- The run stopped: Switch recovery exceeded 180 s.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:bond0 | 0 s | unmeasured | unmeasured | error |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | unmeasured | unmeasured | error |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | unmeasured | unmeasured | error |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -4.817 | test | power-loss-a-primary started in lab lts-off-m1-s1 |
| -4.090 | switch-a1 log | script,info networka power-loss-a-primary start |
| -3.454 | switch-a2 log | script,info networka power-loss-a-primary start |
| -2.854 | switch-b1 log | script,info networka power-loss-a-primary start |
| -2.135 | switch-b2 log | script,info networka power-loss-a-primary start |
| -2.130 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.24.7. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.758 | quiet window | clean |
| 3.758 | step | Baseline |
| 7.761 | step | switch-a1 power lost |
| 8.095 | power | cutting power to switch-a1 |
| 8.152 | switch-b1 log | interface,info inter-pair link down |
| 8.315 | switch-b1 log | interface,info ether3 link down |
| 8.500 | switch-a2 log | interface,info ether2 link down |
| 8.546 | switch-a2 log | bridge,warning "bridge" peer link down |
| 10.043 | power | switch-a1 off and all data cables down |
| 30.045 | step | switch-a1 power restored |
| 31.423 | power | restoring power to switch-a1 |
| 32.267 | switch-b1 log | interface,info inter-pair link up |
| 32.361 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 32.581 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.573 | power | switch-a1 running and all data cables up |
| 57.873 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe85:500 via rest-api |
| 66.641 | recovery | full lab state after the power loss of switch-a1: fail |
| 73.386 | recovery | full lab state after the power loss of switch-a1: fail |
| 79.871 | recovery | full lab state after the power loss of switch-a1: fail |
| 86.560 | recovery | full lab state after the power loss of switch-a1: fail |
| 93.791 | recovery | full lab state after the power loss of switch-a1: fail |
| 100.291 | recovery | full lab state after the power loss of switch-a1: fail |
| 106.862 | recovery | full lab state after the power loss of switch-a1: fail |
| 113.454 | recovery | full lab state after the power loss of switch-a1: fail |
| 119.919 | recovery | full lab state after the power loss of switch-a1: fail |
| 126.459 | recovery | full lab state after the power loss of switch-a1: fail |
| 132.946 | recovery | full lab state after the power loss of switch-a1: fail |
| 139.623 | recovery | full lab state after the power loss of switch-a1: fail |
| 146.427 | recovery | full lab state after the power loss of switch-a1: fail |
| 153.221 | recovery | full lab state after the power loss of switch-a1: fail |
| 159.892 | recovery | full lab state after the power loss of switch-a1: fail |
| 166.413 | recovery | full lab state after the power loss of switch-a1: fail |
| 172.916 | recovery | full lab state after the power loss of switch-a1: fail |
| 179.437 | recovery | full lab state after the power loss of switch-a1: fail |
| 185.905 | recovery | full lab state after the power loss of switch-a1: fail |
| 192.447 | recovery | full lab state after the power loss of switch-a1: fail |
| 198.958 | recovery | full lab state after the power loss of switch-a1: fail |
| 205.534 | recovery | full lab state after the power loss of switch-a1: fail |
| 213.427 | recovery | restored power and cables after an interrupted action on switch-a1 |
| 213.428 | streams | measurement ended; captures wait for final replies |
| 213.933 | stopped | captures and streams stopped |
| 213.933 | run error | Switch recovery exceeded 180 s. |
| 214.671 | switch-a1 log | script,info networka power-loss-a-primary end |
| 214.705 | switch-a2 log | script,info networka power-loss-a-primary end |
| 214.753 | switch-b1 log | script,info networka power-loss-a-primary end |
| 215.502 | switch-b2 log | script,info networka power-loss-a-primary end |
| 215.516 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
