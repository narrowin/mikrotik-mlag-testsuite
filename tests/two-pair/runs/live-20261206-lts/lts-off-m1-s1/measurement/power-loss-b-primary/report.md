# ERROR — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- The run stopped: Switch recovery exceeded 180 s.
- switch-b1 power lost: The recorded new boot and lab state did not recover within the deadline
- Step switch-b1 power lost is error.
- Step switch-b1 power restored is error.

Traffic is shown through the sender cutoff after the run stopped. The final lab state and closing window are error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 6 at one ping every 100 ms | 0.31153 to 0.519533 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.210669 to 0.413399 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | Diagnostic only: 271 pings recorded lost, 1764 sent in this step (configured interval 100 ms) | 28.0731 to 28.2756 s (diagnostic) | error. The step stopped before it completed. |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | Diagnostic only: 271 pings recorded lost, 1764 sent in this step (configured interval 100 ms) | 28.1173 to 28.3244 s (diagnostic) | error. The step stopped before it completed. |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.967 | test | power-loss-b-primary started in lab lts-off-m1-s1 |
| -5.108 | switch-a1 log | script,info networka power-loss-b-primary start |
| -4.245 | switch-a2 log | script,info networka power-loss-b-primary start |
| -3.329 | switch-b1 log | script,info networka power-loss-b-primary start |
| -2.366 | switch-b2 log | script,info networka power-loss-b-primary start |
| -2.361 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.24.7. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.745 | quiet window | clean |
| 3.746 | step | Baseline |
| 7.746 | step | switch-b1 power lost |
| 8.059 | power | cutting power to switch-b1 |
| 8.067 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.109 to 0.315 s, request absent at destination |
| 8.113 | switch-a1 log | interface,info inter-pair link down |
| 8.143 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 8.366 | switch-a1 log | interface,info ether3 link down |
| 8.724 | switch-b2 log | interface,info ether2 link down |
| 8.784 | switch-b2 log | bridge,warning "bridge" peer link down |
| 9.095 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 9.165 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.211 to 0.413 s, request absent at destination |
| 9.206 | power | switch-b1 off and all data cables down |
| 29.208 | step | switch-b1 power restored |
| 29.293 | power | restoring power to switch-b1 |
| 29.770 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.810 | switch-a1 log | interface,info inter-pair link up |
| 29.929 | host2-to-host1 | Diagnostic only: 271 pings recorded lost (configured interval 100 ms), observed outage bounds 28.1173 to 28.3244 s, request absent at destination |
| 29.967 | host1-to-host2 | Diagnostic only: 271 pings recorded lost (configured interval 100 ms), observed outage bounds 28.0731 to 28.2756 s, reply absent at source, request absent at destination |
| 30.444 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 31.619 | power | switch-b1 running and all data cables up |
| 55.100 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe85:700 via rest-api |
| 60.349 | recovery | full lab state after the power loss of switch-b1: fail |
| 66.877 | recovery | full lab state after the power loss of switch-b1: fail |
| 73.665 | recovery | full lab state after the power loss of switch-b1: fail |
| 80.117 | recovery | full lab state after the power loss of switch-b1: fail |
| 86.605 | recovery | full lab state after the power loss of switch-b1: fail |
| 93.024 | recovery | full lab state after the power loss of switch-b1: fail |
| 99.502 | recovery | full lab state after the power loss of switch-b1: fail |
| 105.971 | recovery | full lab state after the power loss of switch-b1: fail |
| 113.057 | recovery | full lab state after the power loss of switch-b1: fail |
| 119.565 | recovery | full lab state after the power loss of switch-b1: fail |
| 125.992 | recovery | full lab state after the power loss of switch-b1: fail |
| 132.701 | recovery | full lab state after the power loss of switch-b1: fail |
| 139.183 | recovery | full lab state after the power loss of switch-b1: fail |
| 145.688 | recovery | full lab state after the power loss of switch-b1: fail |
| 152.193 | recovery | full lab state after the power loss of switch-b1: fail |
| 158.676 | recovery | full lab state after the power loss of switch-b1: fail |
| 165.207 | recovery | full lab state after the power loss of switch-b1: fail |
| 171.667 | recovery | full lab state after the power loss of switch-b1: fail |
| 178.137 | recovery | full lab state after the power loss of switch-b1: fail |
| 184.612 | recovery | full lab state after the power loss of switch-b1: fail |
| 191.038 | recovery | full lab state after the power loss of switch-b1: fail |
| 197.503 | recovery | full lab state after the power loss of switch-b1: fail |
| 203.973 | recovery | full lab state after the power loss of switch-b1: fail |
| 211.017 | recovery | restored power and cables after an interrupted action on switch-b1 |
| 211.018 | streams | measurement ended; captures wait for final replies |
| 211.525 | stopped | captures and streams stopped |
| 211.525 | run error | Switch recovery exceeded 180 s. |
| 211.557 | switch-a1 log | script,info networka power-loss-b-primary end |
| 212.268 | switch-a2 log | script,info networka power-loss-b-primary end |
| 212.984 | switch-b1 log | script,info networka power-loss-b-primary end |
| 213.018 | switch-b2 log | script,info networka power-loss-b-primary end |
| 213.023 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
