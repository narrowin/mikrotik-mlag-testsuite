# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209009 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 106 at one ping every 100 ms | 10.9188 to 11.1234 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 107 at one ping every 100 ms | 11.023 to 11.232 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.061 s.
- The new boot was detected at +16.083 s, with all lab checks passing at +17.810 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.022 | test | power-loss-a-primary started in lab two-pair |
| -1.416 | state | lab state before the test, try 1: pass |
| -1.382 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.344 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.310 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.266 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.265 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.856 | quiet window | clean |
| 3.856 | step | Baseline |
| 7.856 | step | switch-a1 power lost |
| 8.105 | power | cutting power to switch-a1 |
| 8.115 | switch-b1 log | interface,info inter-pair link down |
| 8.116 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.531 | power | switch-a1 off and all data cables down |
| 8.900 | switch-b1 log | interface,info ether3 link down |
| 9.113 | switch-a2 log | interface,info ether2 link down |
| 9.116 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.531 | step | switch-a1 power restored |
| 28.592 | power | restoring power to switch-a1 |
| 28.905 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 28.905 | switch-b1 log | interface,info inter-pair link up |
| 28.916 | host2-to-host1 | 107 pings lost at one ping every 100 ms, traffic stopped for 11.023 to 11.232 s, reply absent at source |
| 29.004 | host1-to-host2 | 106 pings lost at one ping every 100 ms, traffic stopped for 10.919 to 11.123 s, request absent at destination |
| 29.140 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.447 | power | switch-a1 running and all data cables up |
| 34.140 | switch-a2 log | bridge,warning "bridge" peer link down |
| 41.027 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe03:dd00 via rest-api |
| 46.403 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.403 | step | Power recovery |
| 65.403 | steps | last step ended |
| 67.113 | state | check after the steps: pass |
| 67.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.113 | state | All four switches run with spanning tree off. pass |
| 67.113 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 67.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.113 | streams | measurement ended; captures wait for final replies |
| 67.623 | stopped | captures and streams stopped |
| 67.645 | switch-a1 log | script,info networka power-loss-a-primary end |
| 67.666 | switch-a2 log | script,info networka power-loss-a-primary end |
| 67.689 | switch-b1 log | script,info networka power-loss-a-primary end |
| 67.727 | switch-b2 log | script,info networka power-loss-a-primary end |
| 67.733 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
