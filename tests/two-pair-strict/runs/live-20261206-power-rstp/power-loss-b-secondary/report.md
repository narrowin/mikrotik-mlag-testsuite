# FAIL — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208522 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.202555 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 161 at one ping every 100 ms | 16.6647 to 16.8706 s | fail |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 162 at one ping every 100 ms | 16.7622 to 16.9691 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.005 s.
- The new boot was detected at +23.048 s, with all lab checks passing at +24.726 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.704 | test | power-loss-b-secondary started in lab two-pair-strict |
| -3.317 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -2.974 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -2.638 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -2.325 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -2.320 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.914 | quiet window | clean |
| 3.915 | step | Baseline |
| 7.916 | step | switch-b2 power lost |
| 8.155 | power | taking down the data cables of switch-b2 and stopping its guest |
| 8.163 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.208 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, request absent at destination |
| 8.228 | switch-a2 log | interface,info inter-pair link down |
| 8.412 | power | switch-b2 guest paused and all data cables down |
| 8.919 | switch-b1 log | interface,info ether2 link down |
| 8.963 | switch-b1 log | bridge,warning "bridge" peer link down |
| 9.026 | switch-a2 log | interface,info ether3 link down |
| 28.414 | step | switch-b2 power restored |
| 28.417 | power | resetting and resuming the guest of switch-b2 |
| 28.586 | switch-a2 log | interface,info inter-pair link up |
| 28.610 | host2-to-host1 | 162 pings lost at one ping every 100 ms, traffic stopped for 16.762 to 16.969 s, request absent at destination |
| 28.685 | host1-to-host2 | 161 pings lost at one ping every 100 ms, traffic stopped for 16.665 to 16.871 s, reply absent at source |
| 28.740 | power | switch-b2 guest running and all data cables up |
| 29.025 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.042 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.055 | switch-b1 log | bridge,warning "bridge" peer link down |
| 39.072 | switch-b1 log | bridge,warning "bridge" peer link down |
| 44.084 | switch-b1 log | bridge,warning "bridge" peer link down |
| 53.143 | recovery | full lab state after the power loss of switch-b2: pass |
| 69.144 | step | Power recovery |
| 72.145 | steps | last step ended |
| 74.470 | state | check after the steps: pass |
| 74.470 | state | All four switches run RouterOS 7.26beta7. pass |
| 74.470 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.470 | state | All four switches run with spanning tree off. pass |
| 74.470 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 74.470 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 74.470 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.470 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.470 | streams | measurement ended; captures wait for final replies |
| 74.978 | stopped | captures and streams stopped |
| 75.038 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 75.078 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 75.143 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 75.205 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 75.209 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
