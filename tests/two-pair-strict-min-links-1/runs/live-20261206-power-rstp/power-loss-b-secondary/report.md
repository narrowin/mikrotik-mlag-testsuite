# PASS — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208129 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.210972 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208963 s | pass |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208214 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.005 s.
- The new boot was detected at +23.287 s, with all lab checks passing at +25.110 s after power-on dispatch, against a 180 s recovery deadline.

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
| -5.293 | test | power-loss-b-secondary started in lab two-pair-strict-min-links-1 |
| -4.656 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -4.210 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -3.638 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -3.256 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -3.250 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.119 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.119 | state | All four switches run with spanning tree off. pass |
| -0.119 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.119 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.119 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.752 | quiet window | clean |
| 3.752 | step | Baseline |
| 7.755 | step | switch-b2 power lost |
| 8.010 | power | taking down the data cables of switch-b2 and stopping its guest |
| 8.026 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, request absent at destination |
| 8.076 | switch-a2 log | interface,info inter-pair link down |
| 8.107 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.132 | switch-b1 log | interface,info ether2 link down |
| 8.170 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.298 | power | switch-b2 guest paused and all data cables down |
| 8.865 | switch-a2 log | interface,info ether3 link down |
| 28.299 | step | switch-b2 power restored |
| 28.303 | power | resetting and resuming the guest of switch-b2 |
| 28.646 | power | switch-b2 guest running and all data cables up |
| 28.958 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.217 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.253 | switch-b1 log | bridge,warning "bridge" peer link down |
| 39.276 | switch-b1 log | bridge,warning "bridge" peer link down |
| 44.293 | switch-b1 log | bridge,warning "bridge" peer link down |
| 46.691 | switch-b2 log | interface,info inter-pair link up |
| 46.844 | switch-a2 log | interface,info inter-pair link up |
| 46.892 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 46.906 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 53.413 | recovery | full lab state after the power loss of switch-b2: pass |
| 69.414 | step | Power recovery |
| 72.416 | steps | last step ended |
| 74.684 | state | check after the steps: pass |
| 74.684 | state | All four switches run RouterOS 7.26beta7. pass |
| 74.684 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.684 | state | All four switches run with spanning tree off. pass |
| 74.684 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 74.684 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 74.684 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.684 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.684 | streams | measurement ended; captures wait for final replies |
| 75.188 | stopped | captures and streams stopped |
| 75.232 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 75.290 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 75.329 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 75.382 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 75.387 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
