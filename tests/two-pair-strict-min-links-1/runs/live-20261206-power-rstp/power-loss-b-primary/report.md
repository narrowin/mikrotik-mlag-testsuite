# PASS — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207178 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.2089 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.302084 to 0.507394 s | pass |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 5 at one ping every 100 ms | 0.312281 to 0.516434 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.003 s.
- The new boot was detected at +24.156 s, with all lab checks passing at +25.872 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.639 | test | power-loss-b-primary started in lab two-pair-strict-min-links-1 |
| -3.309 | switch-a1 log | script,info networka power-loss-b-primary start |
| -2.993 | switch-a2 log | script,info networka power-loss-b-primary start |
| -2.686 | switch-b1 log | script,info networka power-loss-b-primary start |
| -2.379 | switch-b2 log | script,info networka power-loss-b-primary start |
| -2.372 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.128 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.128 | state | All four switches run with spanning tree off. pass |
| -0.128 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.128 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.128 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.128 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.073 | capture | started at host1:bond0 |
| -0.073 | capture | started at host2:bond0 |
| -0.018 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.747 | quiet window | clean |
| 3.747 | step | Baseline |
| 7.748 | step | switch-b1 power lost |
| 7.987 | power | taking down the data cables of switch-b1 and stopping its guest |
| 8.029 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.050 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.093 | switch-b2 log | interface,info ether2 link down |
| 8.094 | switch-a1 log | interface,info inter-pair link down |
| 8.125 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.150 | switch-a1 log | interface,info ether3 link down |
| 8.285 | power | switch-b1 guest paused and all data cables down |
| 28.286 | step | switch-b1 power restored |
| 28.288 | power | resetting and resuming the guest of switch-b1 |
| 28.588 | power | switch-b1 guest running and all data cables up |
| 29.164 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.186 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.210 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.239 | switch-b2 log | bridge,warning "bridge" peer link down |
| 44.263 | switch-b2 log | bridge,warning "bridge" peer link down |
| 45.387 | switch-b2 log | interface,info inter-pair link down |
| 45.426 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.302 to 0.507 s, request absent at destination |
| 45.429 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.516 s, request absent at destination |
| 45.718 | switch-b2 log | interface,info inter-pair link up |
| 47.305 | switch-b1 log | interface,info inter-pair link up |
| 47.474 | switch-a1 log | interface,info inter-pair link up |
| 47.565 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 47.579 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 54.160 | recovery | full lab state after the power loss of switch-b1: pass |
| 70.161 | step | Power recovery |
| 73.162 | steps | last step ended |
| 75.439 | state | check after the steps: pass |
| 75.439 | state | All four switches run RouterOS 7.26beta7. pass |
| 75.439 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 75.439 | state | All four switches run with spanning tree off. pass |
| 75.439 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 75.439 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 75.439 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 75.439 | state | Both cables of every host are eligible in its LACP bond. pass |
| 75.439 | streams | measurement ended; captures wait for final replies |
| 75.945 | stopped | captures and streams stopped |
| 75.972 | switch-a1 log | script,info networka power-loss-b-primary end |
| 76.003 | switch-a2 log | script,info networka power-loss-b-primary end |
| 76.049 | switch-b1 log | script,info networka power-loss-b-primary end |
| 76.095 | switch-b2 log | script,info networka power-loss-b-primary end |
| 76.099 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
