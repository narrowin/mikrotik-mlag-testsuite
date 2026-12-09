# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.312004 to 0.520008 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 3 at one ping every 100 ms | 0.208012 to 0.415973 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 98 at one ping every 100 ms | 8.32343 to 8.52901 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 100 at one ping every 100 ms | 10.296 to 10.5064 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.061 s.
- The new boot was detected at +16.064 s, with all lab checks passing at +17.810 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.010 | test | power-loss-b-primary started in lab two-pair |
| -1.412 | state | lab state before the test, try 1: pass |
| -1.381 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.357 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.320 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.276 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.270 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.873 | quiet window | clean |
| 3.873 | step | Baseline |
| 7.873 | step | switch-b1 power lost |
| 8.121 | power | cutting power to switch-b1 |
| 8.154 | switch-a1 log | interface,info inter-pair link down |
| 8.535 | power | switch-b1 off and all data cables down |
| 8.965 | switch-a1 log | interface,info ether3 link down |
| 9.003 | switch-b2 log | interface,info ether2 link down |
| 9.006 | switch-b2 log | bridge,warning "bridge" peer link down |
| 9.256 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination |
| 9.352 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 28.535 | step | switch-b1 power restored |
| 28.596 | power | restoring power to switch-b1 |
| 28.833 | switch-a1 log | interface,info inter-pair link up |
| 28.904 | host2-to-host1 | 100 pings lost at one ping every 100 ms, traffic stopped for 10.296 to 10.506 s, request absent at destination |
| 28.909 | host1-to-host2 | 81 pings lost at one ping every 100 ms, traffic stopped for 8.323 to 8.529 s, reply absent at source |
| 28.963 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.005 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.435 | power | switch-b1 running and all data cables up |
| 34.009 | switch-b2 log | bridge,warning "bridge" peer link down |
| 37.440 | host1-to-host2 | 17 pings lost at one ping every 100 ms, traffic stopped for 1.664 to 1.871 s, reply absent at source |
| 40.453 | switch-b1 log | system,error,critical router was rebooted without proper shutdown |
| 40.453 | switch-b1 log | interface,info lo link up |
| 40.453 | switch-b1 log | interface,info mgmt link up |
| 40.453 | switch-b1 log | interface,info inter-pair link up |
| 40.453 | switch-b1 log | interface,info host1 link up |
| 40.453 | switch-b1 log | interface,info inter-pair link down |
| 40.453 | switch-b1 log | interface,info inter-pair link up |
| 40.453 | switch-b1 log | interface,info host1 link down |
| 40.453 | switch-b1 log | interface,info host1 link up |
| 40.453 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fec4:400 via rest-api |
| 46.407 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.407 | step | Power recovery |
| 65.407 | steps | last step ended |
| 67.154 | state | check after the steps: pass |
| 67.154 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.154 | state | All four switches run with spanning tree off. pass |
| 67.154 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 67.154 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.154 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.154 | streams | measurement ended; captures wait for final replies |
| 67.669 | stopped | captures and streams stopped |
| 67.690 | switch-a1 log | script,info networka power-loss-b-primary end |
| 67.731 | switch-a2 log | script,info networka power-loss-b-primary end |
| 67.768 | switch-b1 log | script,info networka power-loss-b-primary end |
| 67.810 | switch-b2 log | script,info networka power-loss-b-primary end |
| 67.820 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
