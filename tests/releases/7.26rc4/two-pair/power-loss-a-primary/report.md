# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208026 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 182 at one ping every 100 ms | 17.1639 to 17.368 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 182 at one ping every 100 ms | 17.1645 to 17.368 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.059 s.
- The new boot was detected at +24.223 s, with all lab checks passing at +25.974 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.099 | test | power-loss-a-primary started in lab two-pair |
| -0.498 | state | lab state before the test, try 1: pass |
| -0.475 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.440 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.405 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.370 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.368 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.888 | quiet window | clean |
| 3.888 | step | Baseline |
| 7.888 | step | switch-a1 power lost |
| 8.206 | power | cutting power to switch-a1 |
| 8.211 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.219 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.255 | switch-b1 log | interface,info inter-pair link down |
| 8.408 | switch-b1 log | interface,info ether3 link down |
| 8.640 | power | switch-a1 off and all data cables down |
| 9.033 | switch-a2 log | interface,info ether2 link down |
| 9.036 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.640 | step | switch-a1 power restored |
| 28.699 | power | restoring power to switch-a1 |
| 28.935 | switch-b1 log | interface,info inter-pair link up |
| 29.007 | host1-to-host2 | 166 pings lost at one ping every 100 ms, traffic stopped for 17.164 to 17.368 s, request absent at destination |
| 29.015 | host2-to-host1 | 166 pings lost at one ping every 100 ms, traffic stopped for 17.164 to 17.368 s, reply absent at source |
| 29.046 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.419 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.561 | power | switch-a1 running and all data cables up |
| 34.054 | switch-a2 log | bridge,warning "bridge" peer link down |
| 40.063 | switch-a2 log | bridge,warning "bridge" peer link down |
| 46.060 | switch-a2 log | bridge,warning "bridge" peer link down |
| 47.095 | host1-to-host2 | 16 pings lost at one ping every 100 ms, traffic stopped for 1.564 to 1.768 s, request absent at destination |
| 47.116 | host2-to-host1 | 16 pings lost at one ping every 100 ms, traffic stopped for 1.559 to 1.768 s, reply absent at source |
| 52.642 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe50:600 via rest-api |
| 54.672 | recovery | full lab state after the power loss of switch-a1: pass |
| 70.673 | step | Power recovery |
| 73.673 | steps | last step ended |
| 74.552 | state | check after the steps: pass |
| 74.552 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.552 | state | All four switches run with spanning tree off. pass |
| 74.552 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 74.552 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.552 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.552 | streams | measurement ended; captures wait for final replies |
| 75.066 | stopped | captures and streams stopped |
| 75.098 | switch-a1 log | script,info networka power-loss-a-primary end |
| 75.133 | switch-a2 log | script,info networka power-loss-a-primary end |
| 75.169 | switch-b1 log | script,info networka power-loss-a-primary end |
| 75.211 | switch-b2 log | script,info networka power-loss-a-primary end |
| 75.217 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
