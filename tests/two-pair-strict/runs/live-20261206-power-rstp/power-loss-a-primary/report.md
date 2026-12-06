# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.210406 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208394 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 167 at one ping every 100 ms | 16.4364 to 16.6425 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 167 at one ping every 100 ms | 16.4588 to 16.6647 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.004 s.
- The new boot was detected at +23.377 s, with all lab checks passing at +25.155 s after power-on dispatch, against a 180 s recovery deadline.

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
| -4.810 | test | power-loss-a-primary started in lab two-pair-strict |
| -4.203 | switch-a1 log | script,info networka power-loss-a-primary start |
| -3.568 | switch-a2 log | script,info networka power-loss-a-primary start |
| -2.999 | switch-b1 log | script,info networka power-loss-a-primary start |
| -2.370 | switch-b2 log | script,info networka power-loss-a-primary start |
| -2.364 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.116 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.743 | quiet window | clean |
| 3.743 | step | Baseline |
| 7.744 | step | switch-a1 power lost |
| 7.994 | power | taking down the data cables of switch-a1 and stopping its guest |
| 8.028 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.060 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, request absent at destination |
| 8.092 | switch-b1 log | interface,info inter-pair link down |
| 8.268 | power | switch-a1 guest paused and all data cables down |
| 8.372 | switch-a2 log | interface,info ether2 link down |
| 8.402 | switch-a2 log | bridge,warning "bridge" peer link down |
| 9.024 | switch-b1 log | interface,info ether3 link down |
| 28.270 | step | switch-a1 power restored |
| 28.272 | power | resetting and resuming the guest of switch-a1 |
| 28.414 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 28.442 | switch-b1 log | interface,info inter-pair link up |
| 28.540 | host2-to-host1 | 159 pings lost at one ping every 100 ms, traffic stopped for 16.459 to 16.665 s, reply absent at source |
| 28.547 | host1-to-host2 | 159 pings lost at one ping every 100 ms, traffic stopped for 16.436 to 16.642 s, request absent at destination |
| 28.646 | power | switch-a1 guest running and all data cables up |
| 29.109 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 33.477 | switch-a2 log | bridge,warning "bridge" peer link down |
| 38.502 | switch-a2 log | bridge,warning "bridge" peer link down |
| 43.522 | switch-a2 log | bridge,warning "bridge" peer link down |
| 45.190 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination |
| 45.206 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 45.501 | host1-to-host2 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.523 to 0.727 s, request absent at destination |
| 45.519 | host2-to-host1 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.523 to 0.727 s, reply absent at source |
| 53.426 | recovery | full lab state after the power loss of switch-a1: pass |
| 69.427 | step | Power recovery |
| 72.428 | steps | last step ended |
| 74.802 | state | check after the steps: pass |
| 74.802 | state | All four switches run RouterOS 7.26beta7. pass |
| 74.802 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.802 | state | All four switches run with spanning tree off. pass |
| 74.802 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 74.802 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 74.802 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.802 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.802 | streams | measurement ended; captures wait for final replies |
| 75.308 | stopped | captures and streams stopped |
| 75.350 | switch-a1 log | script,info networka power-loss-a-primary end |
| 75.394 | switch-a2 log | script,info networka power-loss-a-primary end |
| 75.428 | switch-b1 log | script,info networka power-loss-a-primary end |
| 75.471 | switch-b2 log | script,info networka power-loss-a-primary end |
| 75.473 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
