# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.207186 to 0.411645 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.208005 to 0.418806 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 89 at one ping every 100 ms | 9.15586 to 9.36002 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 89 at one ping every 100 ms | 9.15368 to 9.3579 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.054 s.
- The new boot was detected at +10.850 s, with all lab checks passing at +12.900 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.386 | test | power-loss-b-primary started in lab two-pair-strict |
| -1.770 | state | lab state before the test, try 1: pass |
| -1.747 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.717 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.679 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.628 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.626 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.111 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.111 | state | All four switches run with spanning tree off. pass |
| -0.111 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.111 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.111 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.872 | quiet window | clean |
| 3.872 | step | Baseline |
| 7.872 | step | switch-b1 power lost |
| 8.114 | power | cutting power to switch-b1 |
| 8.210 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.215 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.218 | switch-a1 log | interface,info inter-pair link down |
| 8.271 | switch-b2 log | interface,info ether2 link down |
| 8.274 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.331 | switch-a1 log | interface,info ether3 link down |
| 8.519 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.412 s, request absent at destination |
| 8.519 | power | switch-b1 off and all data cables down |
| 8.526 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.419 s, request absent at destination |
| 28.519 | step | switch-b1 power restored |
| 28.573 | power | restoring power to switch-b1 |
| 28.788 | switch-a1 log | interface,info inter-pair link up |
| 28.844 | host2-to-host1 | 89 pings lost at one ping every 100 ms, traffic stopped for 9.154 to 9.358 s, request absent at destination |
| 28.874 | host1-to-host2 | 89 pings lost at one ping every 100 ms, traffic stopped for 9.156 to 9.36 s, reply absent at source |
| 29.280 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.347 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.378 | power | switch-b1 running and all data cables up |
| 34.278 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.404 | switch-b1 log | system,error,critical router was rebooted without proper shutdown |
| 39.404 | switch-b1 log | interface,info lo link up |
| 39.404 | switch-b1 log | interface,info mgmt link up |
| 39.404 | switch-b1 log | interface,info inter-pair link up |
| 39.404 | switch-b1 log | interface,info host1 link up |
| 39.404 | switch-b1 log | interface,info inter-pair link down |
| 39.404 | switch-b1 log | interface,info inter-pair link up |
| 39.404 | switch-b1 log | interface,info host1 link down |
| 39.404 | switch-b1 log | interface,info host1 link up |
| 39.404 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe11:f200 via rest-api |
| 41.473 | recovery | full lab state after the power loss of switch-b1: pass |
| 57.474 | step | Power recovery |
| 60.474 | steps | last step ended |
| 62.472 | state | check after the steps: pass |
| 62.472 | state | All four switches run RouterOS 7.26rc1. pass |
| 62.472 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 62.472 | state | All four switches run with spanning tree off. pass |
| 62.472 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 62.472 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 62.472 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 62.472 | state | Both cables of every host are eligible in its LACP bond. pass |
| 62.472 | streams | measurement ended; captures wait for final replies |
| 62.983 | stopped | captures and streams stopped |
| 63.016 | switch-a1 log | script,info networka power-loss-b-primary end |
| 63.064 | switch-a2 log | script,info networka power-loss-b-primary end |
| 63.090 | switch-b1 log | script,info networka power-loss-b-primary end |
| 63.123 | switch-b2 log | script,info networka power-loss-b-primary end |
| 63.125 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
