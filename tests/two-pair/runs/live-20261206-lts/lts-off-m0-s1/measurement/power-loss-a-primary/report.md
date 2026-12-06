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
| -4.907 | test | power-loss-a-primary started in lab lts-off-m0-s1 |
| -4.172 | switch-a1 log | script,info networka power-loss-a-primary start |
| -3.570 | switch-a2 log | script,info networka power-loss-a-primary start |
| -2.858 | switch-b1 log | script,info networka power-loss-a-primary start |
| -2.146 | switch-b2 log | script,info networka power-loss-a-primary start |
| -2.142 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.24.7. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.749 | quiet window | clean |
| 3.749 | step | Baseline |
| 7.750 | step | switch-a1 power lost |
| 8.051 | power | cutting power to switch-a1 |
| 8.152 | switch-b1 log | interface,info inter-pair link down |
| 8.227 | switch-a2 log | interface,info ether2 link down |
| 8.278 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.290 | switch-b1 log | interface,info ether3 link down |
| 9.952 | power | switch-a1 off and all data cables down |
| 29.953 | step | switch-a1 power restored |
| 31.349 | power | restoring power to switch-a1 |
| 32.138 | switch-b1 log | interface,info inter-pair link up |
| 32.294 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 32.416 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.532 | power | switch-a1 running and all data cables up |
| 58.767 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe83:200 via rest-api |
| 65.561 | recovery | full lab state after the power loss of switch-a1: fail |
| 72.243 | recovery | full lab state after the power loss of switch-a1: fail |
| 78.773 | recovery | full lab state after the power loss of switch-a1: fail |
| 85.306 | recovery | full lab state after the power loss of switch-a1: fail |
| 91.830 | recovery | full lab state after the power loss of switch-a1: fail |
| 98.492 | recovery | full lab state after the power loss of switch-a1: fail |
| 105.092 | recovery | full lab state after the power loss of switch-a1: fail |
| 111.635 | recovery | full lab state after the power loss of switch-a1: fail |
| 118.157 | recovery | full lab state after the power loss of switch-a1: fail |
| 124.733 | recovery | full lab state after the power loss of switch-a1: fail |
| 131.362 | recovery | full lab state after the power loss of switch-a1: fail |
| 138.054 | recovery | full lab state after the power loss of switch-a1: fail |
| 145.175 | recovery | full lab state after the power loss of switch-a1: fail |
| 151.876 | recovery | full lab state after the power loss of switch-a1: fail |
| 158.451 | recovery | full lab state after the power loss of switch-a1: fail |
| 164.997 | recovery | full lab state after the power loss of switch-a1: fail |
| 171.486 | recovery | full lab state after the power loss of switch-a1: fail |
| 178.017 | recovery | full lab state after the power loss of switch-a1: fail |
| 184.529 | recovery | full lab state after the power loss of switch-a1: fail |
| 191.086 | recovery | full lab state after the power loss of switch-a1: fail |
| 197.519 | recovery | full lab state after the power loss of switch-a1: fail |
| 204.428 | recovery | full lab state after the power loss of switch-a1: fail |
| 210.944 | recovery | full lab state after the power loss of switch-a1: fail |
| 213.355 | recovery | restored power and cables after an interrupted action on switch-a1 |
| 213.355 | streams | measurement ended; captures wait for final replies |
| 213.859 | stopped | captures and streams stopped |
| 213.859 | run error | Switch recovery exceeded 180 s. |
| 214.577 | switch-a1 log | script,info networka power-loss-a-primary end |
| 214.611 | switch-a2 log | script,info networka power-loss-a-primary end |
| 214.644 | switch-b1 log | script,info networka power-loss-a-primary end |
| 215.357 | switch-b2 log | script,info networka power-loss-a-primary end |
| 215.367 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
