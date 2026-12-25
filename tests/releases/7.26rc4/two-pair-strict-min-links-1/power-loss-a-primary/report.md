# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208012 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.210306 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208029 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207022 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.043 s.
- The new boot was detected at +15.947 s, with all lab checks passing at +18.000 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.184 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -0.514 | state | lab state before the test, try 1: pass |
| -0.486 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.442 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.406 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.377 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.372 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.109 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.813 | quiet window | clean |
| 3.814 | step | Baseline |
| 7.814 | step | switch-a1 power lost |
| 8.094 | power | cutting power to switch-a1 |
| 8.113 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, request absent at destination |
| 8.114 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.213 | switch-b1 log | interface,info inter-pair link down |
| 8.460 | power | switch-a1 off and all data cables down |
| 8.591 | switch-b1 log | interface,info ether3 link down |
| 8.686 | switch-a2 log | interface,info ether2 link down |
| 8.687 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.461 | step | switch-a1 power restored |
| 28.503 | power | restoring power to switch-a1 |
| 28.711 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.236 | power | switch-a1 running and all data cables up |
| 29.607 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 33.721 | switch-a2 log | bridge,warning "bridge" peer link down |
| 39.921 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 39.937 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 40.004 | switch-b1 log | interface,info inter-pair link up |
| 41.268 | switch-a1 log | system,error,critical router was rebooted without proper shutdown |
| 41.268 | switch-a1 log | interface,info lo link up |
| 41.268 | switch-a1 log | interface,info mgmt link up |
| 41.268 | switch-a1 log | interface,info host2 link up |
| 41.268 | switch-a1 log | interface,info host2 link down |
| 41.268 | switch-a1 log | interface,info host2 link up |
| 41.268 | switch-a1 log | interface,info inter-pair link up |
| 41.268 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe4a:a600 via rest-api |
| 46.504 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.504 | step | Power recovery |
| 65.505 | steps | last step ended |
| 66.381 | state | check after the steps: pass |
| 66.381 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.381 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.381 | state | All four switches run with spanning tree off. pass |
| 66.381 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.381 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 66.381 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.381 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.381 | streams | measurement ended; captures wait for final replies |
| 66.892 | stopped | captures and streams stopped |
| 66.913 | switch-a1 log | script,info networka power-loss-a-primary end |
| 66.951 | switch-a2 log | script,info networka power-loss-a-primary end |
| 66.990 | switch-b1 log | script,info networka power-loss-a-primary end |
| 67.013 | switch-b2 log | script,info networka power-loss-a-primary end |
| 67.015 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
