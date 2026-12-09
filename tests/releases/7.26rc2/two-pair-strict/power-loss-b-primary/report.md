# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208999 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207015 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 200 at one ping every 100 ms | 20.696 to 20.904 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 200 at one ping every 100 ms | 20.6962 to 20.904 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.041 s.
- The new boot was detected at +24.028 s, with all lab checks passing at +26.070 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.208 | test | power-loss-b-primary started in lab two-pair-strict |
| -1.690 | state | lab state before the test, try 1: pass |
| -1.666 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.635 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.596 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.558 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.553 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.109 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.821 | quiet window | clean |
| 3.822 | step | Baseline |
| 7.822 | step | switch-b1 power lost |
| 8.046 | power | cutting power to switch-b1 |
| 8.106 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.114 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.134 | switch-a1 log | interface,info inter-pair link down |
| 8.412 | power | switch-b1 off and all data cables down |
| 8.908 | switch-b2 log | interface,info ether2 link down |
| 8.910 | switch-b2 log | bridge,warning "bridge" peer link down |
| 9.036 | switch-a1 log | interface,info ether3 link down |
| 28.413 | step | switch-b1 power restored |
| 28.454 | power | restoring power to switch-b1 |
| 28.704 | switch-a1 log | interface,info inter-pair link up |
| 28.714 | host1-to-host2 | 200 pings lost at one ping every 100 ms, traffic stopped for 20.696 to 20.904 s, reply absent at source |
| 28.762 | host2-to-host1 | 200 pings lost at one ping every 100 ms, traffic stopped for 20.696 to 20.904 s, request absent at destination |
| 28.923 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.050 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.186 | power | switch-b1 running and all data cables up |
| 33.921 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.925 | switch-b2 log | bridge,warning "bridge" peer link down |
| 45.924 | switch-b2 log | bridge,warning "bridge" peer link down |
| 54.523 | recovery | full lab state after the power loss of switch-b1: pass |
| 70.524 | step | Power recovery |
| 73.524 | steps | last step ended |
| 75.514 | state | check after the steps: pass |
| 75.514 | state | All four switches run RouterOS 7.26rc2. pass |
| 75.514 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 75.514 | state | All four switches run with spanning tree off. pass |
| 75.514 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 75.514 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 75.514 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 75.514 | state | Both cables of every host are eligible in its LACP bond. pass |
| 75.514 | streams | measurement ended; captures wait for final replies |
| 76.028 | stopped | captures and streams stopped |
| 76.069 | switch-a1 log | script,info networka power-loss-b-primary end |
| 76.092 | switch-a2 log | script,info networka power-loss-b-primary end |
| 76.132 | switch-b1 log | script,info networka power-loss-b-primary end |
| 76.158 | switch-b2 log | script,info networka power-loss-b-primary end |
| 76.160 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
