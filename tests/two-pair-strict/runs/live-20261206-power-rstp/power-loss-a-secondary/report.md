# FAIL — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.215897 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20607 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 180 at one ping every 100 ms | 16.7284 to 16.9349 s | fail |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 182 at one ping every 100 ms | 18.8743 to 19.0778 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.010 s.
- The new boot was detected at +23.726 s, with all lab checks passing at +26.246 s after power-on dispatch, against a 180 s recovery deadline.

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
| -4.855 | test | power-loss-a-secondary started in lab two-pair-strict |
| -4.275 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -3.693 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -3.104 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -2.518 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -2.515 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.758 | quiet window | clean |
| 3.758 | step | Baseline |
| 7.761 | step | switch-a2 power lost |
| 8.028 | power | taking down the data cables of switch-a2 and stopping its guest |
| 8.056 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.216 s, request absent at destination |
| 8.070 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, request absent at destination |
| 8.092 | switch-a1 log | interface,info ether2 link down |
| 8.102 | switch-b2 log | interface,info inter-pair link down |
| 8.142 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.233 | switch-b2 log | interface,info ether3 link down |
| 8.398 | power | switch-a2 guest paused and all data cables down |
| 28.399 | step | switch-a2 power restored |
| 28.408 | power | resetting and resuming the guest of switch-a2 |
| 28.684 | switch-b2 log | interface,info inter-pair link up |
| 28.844 | host2-to-host1 | 182 pings lost at one ping every 100 ms, traffic stopped for 18.874 to 19.078 s, reply absent at source |
| 28.851 | host1-to-host2 | 161 pings lost at one ping every 100 ms, traffic stopped for 16.728 to 16.935 s, request absent at destination |
| 28.990 | power | switch-a2 guest running and all data cables up |
| 29.142 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.304 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.198 | switch-a1 log | bridge,warning "bridge" peer link down |
| 39.214 | switch-a1 log | bridge,warning "bridge" peer link down |
| 44.233 | switch-a1 log | bridge,warning "bridge" peer link down |
| 45.887 | host1-to-host2 | 19 pings lost at one ping every 100 ms, traffic stopped for 1.885 to 2.089 s, request absent at destination |
| 54.654 | recovery | full lab state after the power loss of switch-a2: pass |
| 70.657 | step | Power recovery |
| 73.659 | steps | last step ended |
| 75.944 | state | check after the steps: pass |
| 75.944 | state | All four switches run RouterOS 7.26beta7. pass |
| 75.944 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 75.944 | state | All four switches run with spanning tree off. pass |
| 75.944 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 75.944 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 75.944 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 75.944 | state | Both cables of every host are eligible in its LACP bond. pass |
| 75.944 | streams | measurement ended; captures wait for final replies |
| 76.449 | stopped | captures and streams stopped |
| 76.475 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 76.514 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 76.563 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 76.608 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 76.613 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
