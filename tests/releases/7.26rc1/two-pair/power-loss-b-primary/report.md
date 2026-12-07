# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20769 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207754 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 118 at one ping every 100 ms | 12.168 to 12.3778 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 118 at one ping every 100 ms | 12.1719 to 12.3762 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.048 s.
- The new boot was detected at +15.955 s, with all lab checks passing at +17.670 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.944 | test | power-loss-b-primary started in lab two-pair |
| -1.405 | state | lab state before the test, try 1: pass |
| -1.381 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.339 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.296 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.271 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.267 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| 3.816 | quiet window | clean |
| 3.816 | step | Baseline |
| 7.817 | step | switch-b1 power lost |
| 8.039 | power | cutting power to switch-b1 |
| 8.093 | switch-a1 log | interface,info ether3 link down |
| 8.110 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.110 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.140 | switch-a1 log | interface,info inter-pair link down |
| 8.397 | power | switch-b1 off and all data cables down |
| 8.916 | switch-b2 log | interface,info ether2 link down |
| 8.919 | switch-b2 log | bridge,warning "bridge" peer link down |
| 28.397 | step | switch-b1 power restored |
| 28.446 | power | restoring power to switch-b1 |
| 28.601 | switch-a1 log | interface,info inter-pair link up |
| 28.641 | host2-to-host1 | 118 pings lost at one ping every 100 ms, traffic stopped for 12.172 to 12.376 s, request absent at destination |
| 28.677 | host1-to-host2 | 118 pings lost at one ping every 100 ms, traffic stopped for 12.168 to 12.378 s, reply absent at source, request absent at destination |
| 28.932 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.105 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.185 | power | switch-b1 running and all data cables up |
| 33.930 | switch-b2 log | bridge,warning "bridge" peer link down |
| 42.874 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe3f:9700 via rest-api |
| 46.116 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.116 | step | Power recovery |
| 65.117 | steps | last step ended |
| 66.843 | state | check after the steps: pass |
| 66.843 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.843 | state | All four switches run with spanning tree off. pass |
| 66.843 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 66.843 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.843 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.843 | streams | measurement ended; captures wait for final replies |
| 67.355 | stopped | captures and streams stopped |
| 67.381 | switch-a1 log | script,info networka power-loss-b-primary end |
| 67.418 | switch-a2 log | script,info networka power-loss-b-primary end |
| 67.452 | switch-b1 log | script,info networka power-loss-b-primary end |
| 67.475 | switch-b2 log | script,info networka power-loss-b-primary end |
| 67.479 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
