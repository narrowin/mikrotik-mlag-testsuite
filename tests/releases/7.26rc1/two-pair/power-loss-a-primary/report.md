# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208014 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20804 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 197 at one ping every 100 ms | 18.2034 to 18.4079 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 196 at one ping every 100 ms | 18.2001 to 18.4081 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.039 s.
- The new boot was detected at +24.002 s, with all lab checks passing at +25.757 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.937 | test | power-loss-a-primary started in lab two-pair |
| -1.399 | state | lab state before the test, try 1: pass |
| -1.367 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.328 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.282 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.251 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.248 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.808 | quiet window | clean |
| 3.809 | step | Baseline |
| 7.809 | step | switch-a1 power lost |
| 8.026 | power | cutting power to switch-a1 |
| 8.106 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.107 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.129 | switch-b1 log | interface,info inter-pair link down |
| 8.266 | switch-a2 log | interface,info ether2 link down |
| 8.269 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.390 | power | switch-a1 off and all data cables down |
| 8.713 | switch-b1 log | interface,info ether3 link down |
| 28.390 | step | switch-a1 power restored |
| 28.429 | power | restoring power to switch-a1 |
| 28.590 | switch-b1 log | interface,info inter-pair link up |
| 28.654 | host2-to-host1 | 176 pings lost at one ping every 100 ms, traffic stopped for 18.2 to 18.408 s, reply absent at source |
| 28.690 | host1-to-host2 | 176 pings lost at one ping every 100 ms, traffic stopped for 18.203 to 18.408 s, request absent at destination |
| 28.732 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.150 | power | switch-a1 running and all data cables up |
| 29.279 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.277 | switch-a2 log | bridge,warning "bridge" peer link down |
| 40.276 | switch-a2 log | bridge,warning "bridge" peer link down |
| 46.275 | switch-a2 log | bridge,warning "bridge" peer link down |
| 47.306 | host1-to-host2 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.084 to 2.288 s, request absent at destination |
| 47.374 | host2-to-host1 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.185 s, reply absent at source, request absent at destination |
| 51.974 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe5d:3e00 via rest-api |
| 54.186 | recovery | full lab state after the power loss of switch-a1: pass |
| 70.186 | step | Power recovery |
| 73.186 | steps | last step ended |
| 74.903 | state | check after the steps: pass |
| 74.903 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.903 | state | All four switches run with spanning tree off. pass |
| 74.903 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 74.903 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.903 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.903 | streams | measurement ended; captures wait for final replies |
| 75.414 | stopped | captures and streams stopped |
| 75.445 | switch-a1 log | script,info networka power-loss-a-primary end |
| 75.471 | switch-a2 log | script,info networka power-loss-a-primary end |
| 75.513 | switch-b1 log | script,info networka power-loss-a-primary end |
| 75.552 | switch-b2 log | script,info networka power-loss-a-primary end |
| 75.561 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
