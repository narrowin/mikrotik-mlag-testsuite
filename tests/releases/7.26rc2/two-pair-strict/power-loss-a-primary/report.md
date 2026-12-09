# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209019 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208003 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 109 at one ping every 100 ms | 11.2311 to 11.4391 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 108 at one ping every 100 ms | 11.1305 to 11.335 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.041 s.
- The new boot was detected at +15.936 s, with all lab checks passing at +17.932 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.231 | test | power-loss-a-primary started in lab two-pair-strict |
| -1.695 | state | lab state before the test, try 1: pass |
| -1.661 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.617 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.586 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.560 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.558 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.110 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.824 | quiet window | clean |
| 3.824 | step | Baseline |
| 7.824 | step | switch-a1 power lost |
| 8.053 | power | cutting power to switch-a1 |
| 8.076 | switch-b1 log | interface,info inter-pair link down |
| 8.110 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 8.111 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.404 | power | switch-a1 off and all data cables down |
| 8.544 | switch-a2 log | interface,info ether2 link down |
| 8.547 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.867 | switch-b1 log | interface,info ether3 link down |
| 28.405 | step | switch-a1 power restored |
| 28.445 | power | restoring power to switch-a1 |
| 28.646 | switch-b1 log | interface,info inter-pair link up |
| 28.671 | host1-to-host2 | 109 pings lost at one ping every 100 ms, traffic stopped for 11.231 to 11.439 s, request absent at destination |
| 28.715 | host2-to-host1 | 108 pings lost at one ping every 100 ms, traffic stopped for 11.131 to 11.335 s, reply absent at source |
| 28.880 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.166 | power | switch-a1 running and all data cables up |
| 29.570 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.569 | switch-a2 log | bridge,warning "bridge" peer link down |
| 46.378 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.378 | step | Power recovery |
| 65.378 | steps | last step ended |
| 67.397 | state | check after the steps: pass |
| 67.397 | state | All four switches run RouterOS 7.26rc2. pass |
| 67.397 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.397 | state | All four switches run with spanning tree off. pass |
| 67.397 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.397 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 67.397 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.397 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.397 | streams | measurement ended; captures wait for final replies |
| 67.915 | stopped | captures and streams stopped |
| 67.938 | switch-a1 log | script,info networka power-loss-a-primary end |
| 67.973 | switch-a2 log | script,info networka power-loss-a-primary end |
| 67.996 | switch-b1 log | script,info networka power-loss-a-primary end |
| 68.025 | switch-b2 log | script,info networka power-loss-a-primary end |
| 68.026 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
