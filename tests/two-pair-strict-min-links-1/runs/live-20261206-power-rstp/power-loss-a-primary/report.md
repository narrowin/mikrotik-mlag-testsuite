# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208759 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207856 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.209344 to 0.413046 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.304355 to 0.515352 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.004 s.
- The new boot was detected at +24.360 s, with all lab checks passing at +26.104 s after power-on dispatch, against a 180 s recovery deadline.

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
| -4.811 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -4.181 | switch-a1 log | script,info networka power-loss-a-primary start |
| -3.556 | switch-a2 log | script,info networka power-loss-a-primary start |
| -2.971 | switch-b1 log | script,info networka power-loss-a-primary start |
| -2.371 | switch-b2 log | script,info networka power-loss-a-primary start |
| -2.367 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.116 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.744 | quiet window | clean |
| 3.744 | step | Baseline |
| 7.744 | step | switch-a1 power lost |
| 7.954 | power | taking down the data cables of switch-a1 and stopping its guest |
| 8.017 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.032 | switch-b1 log | interface,info inter-pair link down |
| 8.046 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.060 | switch-b1 log | interface,info ether3 link down |
| 8.161 | switch-a2 log | interface,info ether2 link down |
| 8.194 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.212 | power | switch-a1 guest paused and all data cables down |
| 28.213 | step | switch-a1 power restored |
| 28.216 | power | resetting and resuming the guest of switch-a1 |
| 28.569 | power | switch-a1 guest running and all data cables up |
| 29.143 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.244 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.283 | switch-a2 log | bridge,warning "bridge" peer link down |
| 39.310 | switch-a2 log | bridge,warning "bridge" peer link down |
| 44.322 | switch-a2 log | bridge,warning "bridge" peer link down |
| 45.509 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.304 to 0.515 s, request absent at destination |
| 45.519 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.413 s, request absent at destination |
| 47.347 | switch-a1 log | interface,info inter-pair link up |
| 47.458 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.204 s, reply absent at source |
| 47.518 | switch-b1 log | interface,info inter-pair link up |
| 54.320 | recovery | full lab state after the power loss of switch-a1: pass |
| 70.322 | step | Power recovery |
| 73.325 | steps | last step ended |
| 75.629 | state | check after the steps: pass |
| 75.629 | state | All four switches run RouterOS 7.26beta7. pass |
| 75.629 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 75.629 | state | All four switches run with spanning tree off. pass |
| 75.629 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 75.629 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 75.629 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 75.629 | state | Both cables of every host are eligible in its LACP bond. pass |
| 75.629 | streams | measurement ended; captures wait for final replies |
| 76.132 | stopped | captures and streams stopped |
| 76.166 | switch-a1 log | script,info networka power-loss-a-primary end |
| 76.216 | switch-a2 log | script,info networka power-loss-a-primary end |
| 76.246 | switch-b1 log | script,info networka power-loss-a-primary end |
| 76.285 | switch-b2 log | script,info networka power-loss-a-primary end |
| 76.289 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
