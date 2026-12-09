# PASS — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.30701 to 0.512069 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.207998 to 0.415986 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208009 to 0.416053 s | pass |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.31202 to 0.520042 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.063 s.
- The new boot was detected at +16.095 s, with all lab checks passing at +18.137 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.346 | test | power-loss-b-primary started in lab two-pair-strict-min-links-1 |
| -1.700 | state | lab state before the test, try 1: pass |
| -1.658 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.634 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.600 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.574 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.567 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.118 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.118 | state | All four switches run with spanning tree off. pass |
| -0.118 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.118 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.118 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.118 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host2:bond0 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.900 | quiet window | clean |
| 3.900 | step | Baseline |
| 7.900 | step | switch-b1 power lost |
| 8.175 | power | cutting power to switch-b1 |
| 8.201 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, request absent at destination |
| 8.214 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.217 | switch-a1 log | interface,info inter-pair link down |
| 8.227 | switch-b2 log | interface,info ether2 link down |
| 8.232 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.406 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.307 to 0.512 s, request absent at destination |
| 8.425 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 8.487 | switch-a1 log | interface,info ether3 link down |
| 8.628 | power | switch-b1 off and all data cables down |
| 28.628 | step | switch-b1 power restored |
| 28.691 | power | restoring power to switch-b1 |
| 29.237 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.508 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.557 | power | switch-b1 running and all data cables up |
| 34.246 | switch-b2 log | bridge,warning "bridge" peer link down |
| 37.985 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 38.025 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 40.337 | switch-a1 log | interface,info inter-pair link up |
| 46.828 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.828 | step | Power recovery |
| 65.829 | steps | last step ended |
| 67.808 | state | check after the steps: pass |
| 67.808 | state | All four switches run RouterOS 7.26rc2. pass |
| 67.808 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.808 | state | All four switches run with spanning tree off. pass |
| 67.808 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.808 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.808 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.808 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.808 | streams | measurement ended; captures wait for final replies |
| 68.322 | stopped | captures and streams stopped |
| 68.356 | switch-a1 log | script,info networka power-loss-b-primary end |
| 68.395 | switch-a2 log | script,info networka power-loss-b-primary end |
| 68.419 | switch-b1 log | script,info networka power-loss-b-primary end |
| 68.453 | switch-b2 log | script,info networka power-loss-b-primary end |
| 68.463 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
