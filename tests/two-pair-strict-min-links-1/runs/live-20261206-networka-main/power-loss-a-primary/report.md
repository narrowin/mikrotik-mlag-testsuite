# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role and pause the guest before a cold reset. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.315365 to 0.523318 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 6 at one ping every 100 ms | 0.315273 to 0.520042 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.314612 to 0.520744 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 3 at one ping every 100 ms | 0.207872 to 0.411934 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.093 s.
- The new boot was detected at +27.440 s, with all lab checks passing at +32.215 s after power-on dispatch, against a 180 s recovery deadline.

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
| -4.820 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -4.250 | switch-a1 log | script,info networka power-loss-a-primary start |
| -3.682 | switch-a2 log | script,info networka power-loss-a-primary start |
| -3.105 | switch-b1 log | script,info networka power-loss-a-primary start |
| -2.540 | switch-b2 log | script,info networka power-loss-a-primary start |
| -2.536 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | All four switches run RouterOS 7.26beta7. pass |
| -0.116 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.116 | state | All four switches run with spanning tree off. pass |
| -0.116 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.116 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.116 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.806 | quiet window | clean |
| 3.807 | step | Baseline |
| 7.807 | step | switch-a1 power lost |
| 8.163 | power | cutting power to switch-a1 |
| 8.181 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination |
| 8.241 | switch-b1 log | interface,info inter-pair link down |
| 8.241 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.588 | switch-a2 log | interface,info ether2 link down |
| 8.651 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.897 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.315 to 0.52 s, request absent at destination |
| 8.901 | switch-a2 log | interface,info inter-pair link down |
| 8.960 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.315 to 0.523 s, request absent at destination |
| 9.014 | switch-b1 log | interface,info ether3 link down |
| 9.233 | switch-a2 log | interface,info inter-pair link up |
| 9.421 | power | switch-a1 off and all data cables down |
| 29.421 | step | switch-a1 power restored |
| 29.514 | power | restoring power to switch-a1 |
| 30.670 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 31.092 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 31.159 | power | switch-a1 running and all data cables up |
| 35.688 | switch-a2 log | bridge,warning "bridge" peer link down |
| 40.726 | switch-a2 log | bridge,warning "bridge" peer link down |
| 45.735 | switch-a2 log | bridge,warning "bridge" peer link down |
| 50.970 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.315 to 0.521 s, request absent at destination |
| 51.039 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.412 s, request absent at destination |
| 52.898 | switch-b1 log | interface,info inter-pair link up |
| 61.728 | recovery | full lab state after the power loss of switch-a1: pass |
| 77.733 | step | Power recovery |
| 80.737 | steps | last step ended |
| 83.133 | state | check after the steps: pass |
| 83.133 | state | All four switches run RouterOS 7.26beta7. pass |
| 83.133 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 83.133 | state | All four switches run with spanning tree off. pass |
| 83.133 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 83.133 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 83.133 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 83.133 | state | Both cables of every host are eligible in its LACP bond. pass |
| 83.133 | streams | measurement ended; captures wait for final replies |
| 83.640 | stopped | captures and streams stopped |
| 83.674 | switch-a1 log | script,info networka power-loss-a-primary end |
| 83.709 | switch-a2 log | script,info networka power-loss-a-primary end |
| 83.742 | switch-b1 log | script,info networka power-loss-a-primary end |
| 83.794 | switch-b2 log | script,info networka power-loss-a-primary end |
| 83.799 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
