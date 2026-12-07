# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208022 to 0.416018 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.208007 to 0.416007 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 8.52702 to 8.7399 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 83 at one ping every 100 ms | 8.52801 to 8.74048 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.053 s.
- The new boot was detected at +10.104 s, with all lab checks passing at +11.882 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.947 | test | power-loss-b-primary started in lab two-pair |
| -1.391 | state | lab state before the test, try 1: pass |
| -1.362 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.330 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.289 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.245 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.240 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| 3.838 | quiet window | clean |
| 3.838 | step | Baseline |
| 7.838 | step | switch-b1 power lost |
| 8.073 | power | cutting power to switch-b1 |
| 8.089 | switch-a1 log | interface,info ether3 link down |
| 8.106 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.113 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.132 | switch-a1 log | interface,info inter-pair link down |
| 8.503 | power | switch-b1 off and all data cables down |
| 9.011 | switch-b2 log | interface,info ether2 link down |
| 9.013 | switch-b2 log | bridge,warning "bridge" peer link down |
| 9.249 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 9.257 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 28.503 | step | switch-b1 power restored |
| 28.556 | power | restoring power to switch-b1 |
| 29.032 | switch-a1 log | interface,info inter-pair link up |
| 29.102 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.106 | host1-to-host2 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.527 to 8.74 s, reply absent at source, request absent at destination |
| 29.113 | host2-to-host1 | 83 pings lost at one ping every 100 ms, traffic stopped for 8.528 to 8.74 s, request absent at destination |
| 29.642 | power | switch-b1 running and all data cables up |
| 30.031 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 35.029 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.111 | switch-b1 log | system,error,critical router was rebooted without proper shutdown |
| 39.111 | switch-b1 log | interface,info lo link up |
| 39.111 | switch-b1 log | interface,info mgmt link up |
| 39.111 | switch-b1 log | interface,info inter-pair link up |
| 39.111 | switch-b1 log | interface,info host1 link up |
| 39.111 | switch-b1 log | interface,info inter-pair link down |
| 39.111 | switch-b1 log | interface,info inter-pair link up |
| 39.111 | switch-b1 log | interface,info host1 link down |
| 39.111 | switch-b1 log | interface,info host1 link up |
| 39.111 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe99:af00 via rest-api |
| 40.439 | recovery | full lab state after the power loss of switch-b1: pass |
| 56.439 | step | Power recovery |
| 59.439 | steps | last step ended |
| 61.169 | state | check after the steps: pass |
| 61.169 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 61.169 | state | All four switches run with spanning tree off. pass |
| 61.169 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 61.169 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 61.169 | state | Both cables of every host are eligible in its LACP bond. pass |
| 61.169 | streams | measurement ended; captures wait for final replies |
| 61.680 | stopped | captures and streams stopped |
| 61.716 | switch-a1 log | script,info networka power-loss-b-primary end |
| 61.743 | switch-a2 log | script,info networka power-loss-b-primary end |
| 61.784 | switch-b1 log | script,info networka power-loss-b-primary end |
| 61.810 | switch-b2 log | script,info networka power-loss-b-primary end |
| 61.811 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
