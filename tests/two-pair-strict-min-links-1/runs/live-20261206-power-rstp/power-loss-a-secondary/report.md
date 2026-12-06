# PASS — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208447 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.206346 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.006 s.
- The new boot was detected at +24.426 s, with all lab checks passing at +26.163 s after power-on dispatch, against a 180 s recovery deadline.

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
| -4.769 | test | power-loss-a-secondary started in lab two-pair-strict-min-links-1 |
| -4.154 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -3.578 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -2.967 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -2.360 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -2.356 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.115 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.756 | quiet window | clean |
| 3.756 | step | Baseline |
| 7.761 | step | switch-a2 power lost |
| 8.091 | power | taking down the data cables of switch-a2 and stopping its guest |
| 8.148 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.175 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.206 s, reply absent at source |
| 8.209 | switch-b2 log | interface,info inter-pair link down |
| 8.369 | power | switch-a2 guest paused and all data cables down |
| 8.429 | switch-a1 log | interface,info ether2 link down |
| 8.455 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.835 | switch-b2 log | interface,info ether3 link down |
| 28.370 | step | switch-a2 power restored |
| 28.375 | power | resetting and resuming the guest of switch-a2 |
| 28.490 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 28.701 | power | switch-a2 guest running and all data cables up |
| 28.911 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 33.541 | switch-a1 log | bridge,warning "bridge" peer link down |
| 38.570 | switch-a1 log | bridge,warning "bridge" peer link down |
| 43.587 | switch-a1 log | bridge,warning "bridge" peer link down |
| 47.757 | switch-a2 log | interface,info inter-pair link up |
| 47.926 | switch-b2 log | interface,info inter-pair link up |
| 54.538 | recovery | full lab state after the power loss of switch-a2: pass |
| 70.540 | step | Power recovery |
| 73.543 | steps | last step ended |
| 76.180 | state | check after the steps: pass |
| 76.180 | state | All four switches run RouterOS 7.26beta7. pass |
| 76.180 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 76.180 | state | All four switches run with spanning tree off. pass |
| 76.180 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 76.180 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 76.180 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 76.180 | state | Both cables of every host are eligible in its LACP bond. pass |
| 76.180 | streams | measurement ended; captures wait for final replies |
| 76.691 | stopped | captures and streams stopped |
| 76.724 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 76.771 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 76.824 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 76.855 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 76.859 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
