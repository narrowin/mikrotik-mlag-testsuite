# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.205034 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209597 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 209 at one ping every 100 ms | 19.732 to 19.9363 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 212 at one ping every 100 ms | 21.9667 to 22.1751 s | fail |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.086 s.
- The new boot was detected at +28.439 s, with all lab checks passing at +31.178 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -5.702 | test | power-loss-a-primary started in lab stable-off-m1 |
| -4.804 | switch-a1 log | script,info networka power-loss-a-primary start |
| -3.907 | switch-a2 log | script,info networka power-loss-a-primary start |
| -2.980 | switch-b1 log | script,info networka power-loss-a-primary start |
| -2.105 | switch-b2 log | script,info networka power-loss-a-primary start |
| -2.098 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | All four switches run RouterOS 7.25.2. pass |
| -0.117 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.117 | state | All four switches run with spanning tree off. pass |
| -0.117 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.117 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.743 | quiet window | clean |
| 3.743 | step | Baseline |
| 7.745 | step | switch-a1 power lost |
| 8.265 | power | cutting power to switch-a1 |
| 8.298 | switch-b1 log | interface,info inter-pair link down |
| 8.321 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, request absent at destination |
| 8.355 | switch-a2 log | interface,info ether2 link down |
| 8.361 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, reply absent at source |
| 8.430 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.562 | switch-b1 log | interface,info ether3 link down |
| 9.563 | power | switch-a1 off and all data cables down |
| 29.565 | step | switch-a1 power restored |
| 29.648 | power | restoring power to switch-a1 |
| 30.426 | switch-b1 log | interface,info inter-pair link up |
| 30.466 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 30.539 | host2-to-host1 | 212 pings lost at one ping every 100 ms, traffic stopped for 21.967 to 22.175 s, reply absent at source, request absent at destination |
| 30.559 | host1-to-host2 | 190 pings lost at one ping every 100 ms, traffic stopped for 19.732 to 19.936 s, request absent at destination |
| 30.627 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 32.073 | power | switch-a1 running and all data cables up |
| 35.530 | switch-a2 log | bridge,warning "bridge" peer link down |
| 40.547 | switch-a2 log | bridge,warning "bridge" peer link down |
| 45.577 | switch-a2 log | bridge,warning "bridge" peer link down |
| 50.599 | host1-to-host2 | 19 pings lost at one ping every 100 ms, traffic stopped for 1.876 to 2.082 s, request absent at destination |
| 56.129 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feac:600 via rest-api |
| 60.827 | recovery | full lab state after the power loss of switch-a1: pass |
| 79.830 | steps | last step ended |
| 81.913 | state | check after the steps: pass |
| 81.913 | state | All four switches run RouterOS 7.25.2. pass |
| 81.913 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 81.913 | state | All four switches run with spanning tree off. pass |
| 81.913 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 81.913 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 81.913 | state | Both cables of every host are eligible in its LACP bond. pass |
| 81.913 | streams | measurement ended; captures wait for final replies |
| 82.419 | stopped | captures and streams stopped |
| 82.464 | switch-a1 log | script,info networka power-loss-a-primary end |
| 82.503 | switch-a2 log | script,info networka power-loss-a-primary end |
| 82.538 | switch-b1 log | script,info networka power-loss-a-primary end |
| 82.583 | switch-b2 log | script,info networka power-loss-a-primary end |
| 82.592 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
