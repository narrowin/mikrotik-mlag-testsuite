# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208997 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 98 at one ping every 100 ms | 10.0858 to 10.2904 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 98 at one ping every 100 ms | 10.0916 to 10.2965 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.075 s.
- The new boot was detected at +16.131 s, with all lab checks passing at +18.144 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.144 | test | power-loss-a-primary started in lab two-pair-strict |
| -0.548 | state | lab state before the test, try 1: pass |
| -0.519 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.476 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.430 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.391 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.386 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.116 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.882 | quiet window | clean |
| 3.882 | step | Baseline |
| 7.882 | step | switch-a1 power lost |
| 8.202 | power | cutting power to switch-a1 |
| 8.211 | switch-b1 log | interface,info inter-pair link down |
| 8.214 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.214 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.499 | switch-a2 log | interface,info ether2 link down |
| 8.502 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.651 | power | switch-a1 off and all data cables down |
| 9.199 | switch-b1 log | interface,info ether3 link down |
| 28.651 | step | switch-a1 power restored |
| 28.726 | power | restoring power to switch-a1 |
| 29.001 | switch-b1 log | interface,info inter-pair link up |
| 29.103 | host1-to-host2 | 98 pings lost at one ping every 100 ms, traffic stopped for 10.086 to 10.29 s, request absent at destination |
| 29.106 | host2-to-host1 | 98 pings lost at one ping every 100 ms, traffic stopped for 10.092 to 10.297 s, reply absent at source |
| 29.205 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.497 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.626 | power | switch-a1 running and all data cables up |
| 34.506 | switch-a2 log | bridge,warning "bridge" peer link down |
| 46.869 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.870 | step | Power recovery |
| 65.870 | steps | last step ended |
| 66.741 | state | check after the steps: pass |
| 66.741 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.741 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.741 | state | All four switches run with spanning tree off. pass |
| 66.741 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.741 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.741 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.741 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.741 | streams | measurement ended; captures wait for final replies |
| 67.256 | stopped | captures and streams stopped |
| 67.298 | switch-a1 log | script,info networka power-loss-a-primary end |
| 67.341 | switch-a2 log | script,info networka power-loss-a-primary end |
| 67.370 | switch-b1 log | script,info networka power-loss-a-primary end |
| 67.413 | switch-b2 log | script,info networka power-loss-a-primary end |
| 67.418 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
