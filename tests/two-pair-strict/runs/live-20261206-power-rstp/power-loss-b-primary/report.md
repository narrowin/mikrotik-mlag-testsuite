# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209987 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.21265 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 184 at one ping every 100 ms | 19.0774 to 19.2812 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 185 at one ping every 100 ms | 19.1429 to 19.3471 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.006 s.
- The new boot was detected at +24.223 s, with all lab checks passing at +25.888 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.569 | test | power-loss-b-primary started in lab two-pair-strict |
| -3.262 | switch-a1 log | script,info networka power-loss-b-primary start |
| -2.951 | switch-a2 log | script,info networka power-loss-b-primary start |
| -2.627 | switch-b1 log | script,info networka power-loss-b-primary start |
| -2.308 | switch-b2 log | script,info networka power-loss-b-primary start |
| -2.301 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.751 | quiet window | clean |
| 3.752 | step | Baseline |
| 7.754 | step | switch-b1 power lost |
| 7.995 | power | taking down the data cables of switch-b1 and stopping its guest |
| 8.077 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 8.091 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, request absent at destination |
| 8.092 | switch-b2 log | interface,info ether2 link down |
| 8.109 | switch-a1 log | interface,info inter-pair link down |
| 8.144 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.328 | switch-a1 log | interface,info ether3 link down |
| 8.403 | power | switch-b1 guest paused and all data cables down |
| 28.403 | step | switch-b1 power restored |
| 28.408 | power | resetting and resuming the guest of switch-b1 |
| 28.578 | switch-a1 log | interface,info inter-pair link up |
| 28.667 | host2-to-host1 | 185 pings lost at one ping every 100 ms, traffic stopped for 19.143 to 19.347 s, request absent at destination |
| 28.686 | host1-to-host2 | 184 pings lost at one ping every 100 ms, traffic stopped for 19.077 to 19.281 s, reply absent at source, request absent at destination |
| 28.753 | power | switch-b1 guest running and all data cables up |
| 29.129 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.352 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.157 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.174 | switch-b2 log | bridge,warning "bridge" peer link down |
| 44.189 | switch-b2 log | bridge,warning "bridge" peer link down |
| 54.297 | recovery | full lab state after the power loss of switch-b1: pass |
| 70.298 | step | Power recovery |
| 73.299 | steps | last step ended |
| 75.536 | state | check after the steps: pass |
| 75.536 | state | All four switches run RouterOS 7.26beta7. pass |
| 75.536 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 75.536 | state | All four switches run with spanning tree off. pass |
| 75.536 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 75.536 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 75.536 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 75.536 | state | Both cables of every host are eligible in its LACP bond. pass |
| 75.536 | streams | measurement ended; captures wait for final replies |
| 76.041 | stopped | captures and streams stopped |
| 76.067 | switch-a1 log | script,info networka power-loss-b-primary end |
| 76.115 | switch-a2 log | script,info networka power-loss-b-primary end |
| 76.151 | switch-b1 log | script,info networka power-loss-b-primary end |
| 76.200 | switch-b2 log | script,info networka power-loss-b-primary end |
| 76.211 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
