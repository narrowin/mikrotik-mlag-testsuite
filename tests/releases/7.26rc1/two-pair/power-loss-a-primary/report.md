# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20901 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20901 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 83 at one ping every 100 ms | 6.86402 to 7.07301 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 83 at one ping every 100 ms | 6.86402 to 7.07302 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.051 s.
- The new boot was detected at +10.071 s, with all lab checks passing at +11.802 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.958 | test | power-loss-a-primary started in lab two-pair |
| -1.407 | state | lab state before the test, try 1: pass |
| -1.370 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.323 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.284 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.249 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.246 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.834 | quiet window | clean |
| 3.834 | step | Baseline |
| 7.835 | step | switch-a1 power lost |
| 8.070 | power | cutting power to switch-a1 |
| 8.078 | switch-b1 log | interface,info inter-pair link down |
| 8.113 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.114 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 8.425 | switch-a2 log | interface,info ether2 link down |
| 8.429 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.583 | power | switch-a1 off and all data cables down |
| 8.734 | switch-b1 log | interface,info ether3 link down |
| 28.583 | step | switch-a1 power restored |
| 28.634 | power | restoring power to switch-a1 |
| 29.086 | switch-b1 log | interface,info inter-pair link up |
| 29.121 | host1-to-host2 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.864 to 7.073 s, request absent at destination |
| 29.121 | host2-to-host1 | 67 pings lost at one ping every 100 ms, traffic stopped for 6.864 to 7.073 s, reply absent at source |
| 29.429 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.670 | power | switch-a1 running and all data cables up |
| 29.736 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.437 | switch-a2 log | bridge,warning "bridge" peer link down |
| 36.193 | host2-to-host1 | 16 pings lost at one ping every 100 ms, traffic stopped for 1.56 to 1.767 s, reply absent at source, request absent at destination |
| 36.193 | host1-to-host2 | 16 pings lost at one ping every 100 ms, traffic stopped for 1.56 to 1.767 s, request absent at destination |
| 39.193 | switch-a1 log | system,error,critical router was rebooted without proper shutdown |
| 39.193 | switch-a1 log | interface,info lo link up |
| 39.193 | switch-a1 log | interface,info mgmt link up |
| 39.193 | switch-a1 log | interface,info inter-pair link up |
| 39.193 | switch-a1 log | interface,info host2 link up |
| 39.193 | switch-a1 log | interface,info inter-pair link down |
| 39.193 | switch-a1 log | interface,info inter-pair link up |
| 39.193 | switch-a1 log | interface,info host2 link down |
| 39.193 | switch-a1 log | interface,info host2 link up |
| 39.193 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fee7:6500 via rest-api |
| 40.436 | recovery | full lab state after the power loss of switch-a1: pass |
| 56.437 | step | Power recovery |
| 59.437 | steps | last step ended |
| 61.180 | state | check after the steps: pass |
| 61.180 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 61.180 | state | All four switches run with spanning tree off. pass |
| 61.180 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 61.180 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 61.180 | state | Both cables of every host are eligible in its LACP bond. pass |
| 61.180 | streams | measurement ended; captures wait for final replies |
| 61.691 | stopped | captures and streams stopped |
| 61.718 | switch-a1 log | script,info networka power-loss-a-primary end |
| 61.755 | switch-a2 log | script,info networka power-loss-a-primary end |
| 61.785 | switch-b1 log | script,info networka power-loss-a-primary end |
| 61.813 | switch-b2 log | script,info networka power-loss-a-primary end |
| 61.816 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
