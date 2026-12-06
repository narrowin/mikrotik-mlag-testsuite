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
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.205788 to 0.410177 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.211309 to 0.415817 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | Diagnostic only: 265 pings recorded lost, 1767 sent in this step (configured interval 100 ms) | 27.4565 to 27.6604 s (diagnostic) | error. The step stopped before it completed. |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | Diagnostic only: 264 pings recorded lost, 1767 sent in this step (configured interval 100 ms) | 27.3958 to 27.6021 s (diagnostic) | error. The step stopped before it completed. |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.667 | test | power-loss-b-primary started in lab lts-off-m0-s1 |
| -4.687 | switch-a1 log | script,info networka power-loss-b-primary start |
| -3.819 | switch-a2 log | script,info networka power-loss-b-primary start |
| -2.940 | switch-b1 log | script,info networka power-loss-b-primary start |
| -2.078 | switch-b2 log | script,info networka power-loss-b-primary start |
| -2.074 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | All four switches run RouterOS 7.24.7. pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.840 | quiet window | clean |
| 3.840 | step | Baseline |
| 7.840 | step | switch-b1 power lost |
| 8.150 | power | cutting power to switch-b1 |
| 8.212 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, request absent at destination |
| 8.232 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.255 | switch-a1 log | interface,info inter-pair link down |
| 8.304 | switch-b2 log | interface,info ether2 link down |
| 8.348 | switch-a1 log | interface,info ether3 link down |
| 8.348 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.516 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.206 to 0.41 s, request absent at destination |
| 8.542 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.211 to 0.416 s, request absent at destination |
| 9.277 | power | switch-b1 off and all data cables down |
| 29.280 | step | switch-b1 power restored |
| 29.375 | power | restoring power to switch-b1 |
| 29.947 | switch-a1 log | interface,info inter-pair link up |
| 29.979 | host1-to-host2 | Diagnostic only: 265 pings recorded lost (configured interval 100 ms), observed outage bounds 27.4565 to 27.6604 s, reply absent at source, request absent at destination |
| 30.006 | host2-to-host1 | Diagnostic only: 264 pings recorded lost (configured interval 100 ms), observed outage bounds 27.3958 to 27.6021 s, request absent at destination |
| 30.338 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 30.441 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 31.584 | power | switch-b1 running and all data cables up |
| 55.590 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe83:500 via rest-api |
| 60.321 | recovery | full lab state after the power loss of switch-b1: fail |
| 68.038 | recovery | full lab state after the power loss of switch-b1: fail |
| 74.553 | recovery | full lab state after the power loss of switch-b1: fail |
| 81.147 | recovery | full lab state after the power loss of switch-b1: fail |
| 87.625 | recovery | full lab state after the power loss of switch-b1: fail |
| 94.125 | recovery | full lab state after the power loss of switch-b1: fail |
| 100.594 | recovery | full lab state after the power loss of switch-b1: fail |
| 107.314 | recovery | full lab state after the power loss of switch-b1: fail |
| 113.786 | recovery | full lab state after the power loss of switch-b1: fail |
| 120.226 | recovery | full lab state after the power loss of switch-b1: fail |
| 126.654 | recovery | full lab state after the power loss of switch-b1: fail |
| 133.110 | recovery | full lab state after the power loss of switch-b1: fail |
| 139.650 | recovery | full lab state after the power loss of switch-b1: fail |
| 146.245 | recovery | full lab state after the power loss of switch-b1: fail |
| 152.722 | recovery | full lab state after the power loss of switch-b1: fail |
| 159.149 | recovery | full lab state after the power loss of switch-b1: fail |
| 165.620 | recovery | full lab state after the power loss of switch-b1: fail |
| 172.063 | recovery | full lab state after the power loss of switch-b1: fail |
| 178.505 | recovery | full lab state after the power loss of switch-b1: fail |
| 184.937 | recovery | full lab state after the power loss of switch-b1: fail |
| 191.388 | recovery | full lab state after the power loss of switch-b1: fail |
| 197.799 | recovery | full lab state after the power loss of switch-b1: fail |
| 204.243 | recovery | full lab state after the power loss of switch-b1: fail |
| 211.224 | recovery | restored power and cables after an interrupted action on switch-b1 |
| 211.225 | streams | measurement ended; captures wait for final replies |
| 211.834 | stopped | captures and streams stopped |
| 211.835 | run error | Switch recovery exceeded 180 s. |
| 211.877 | switch-a1 log | script,info networka power-loss-b-primary end |
| 212.737 | switch-a2 log | script,info networka power-loss-b-primary end |
| 213.560 | switch-b1 log | script,info networka power-loss-b-primary end |
| 213.604 | switch-b2 log | script,info networka power-loss-b-primary end |
| 213.615 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
