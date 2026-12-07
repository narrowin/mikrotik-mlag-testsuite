# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 91 at one ping every 100 ms | 9.36406 to 9.56751 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 91 at one ping every 100 ms | 9.36138 to 9.56576 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.058 s.
- The new boot was detected at +16.044 s, with all lab checks passing at +18.093 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.266 | test | power-loss-a-primary started in lab two-pair-strict |
| -1.684 | state | lab state before the test, try 1: pass |
| -1.660 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.622 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.580 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.533 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.528 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.112 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.883 | quiet window | clean |
| 3.884 | step | Baseline |
| 7.884 | step | switch-a1 power lost |
| 8.123 | power | cutting power to switch-a1 |
| 8.156 | switch-b1 log | interface,info inter-pair link down |
| 8.393 | switch-b1 log | interface,info ether3 link down |
| 8.526 | power | switch-a1 off and all data cables down |
| 8.542 | switch-a2 log | interface,info ether2 link down |
| 8.544 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.527 | step | switch-a1 power restored |
| 28.584 | power | restoring power to switch-a1 |
| 28.836 | switch-b1 log | interface,info inter-pair link up |
| 28.926 | host1-to-host2 | 91 pings lost at one ping every 100 ms, traffic stopped for 9.364 to 9.568 s, request absent at destination |
| 28.935 | host2-to-host1 | 91 pings lost at one ping every 100 ms, traffic stopped for 9.361 to 9.566 s, reply absent at source, request absent at destination |
| 29.407 | power | switch-a1 running and all data cables up |
| 29.415 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.546 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.554 | switch-a2 log | bridge,warning "bridge" peer link down |
| 44.020 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fec7:c200 via rest-api |
| 46.677 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.677 | step | Power recovery |
| 65.678 | steps | last step ended |
| 67.673 | state | check after the steps: pass |
| 67.673 | state | All four switches run RouterOS 7.26rc1. pass |
| 67.673 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.673 | state | All four switches run with spanning tree off. pass |
| 67.673 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.673 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 67.673 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.673 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.673 | streams | measurement ended; captures wait for final replies |
| 68.188 | stopped | captures and streams stopped |
| 68.219 | switch-a1 log | script,info networka power-loss-a-primary end |
| 68.253 | switch-a2 log | script,info networka power-loss-a-primary end |
| 68.282 | switch-b1 log | script,info networka power-loss-a-primary end |
| 68.329 | switch-b2 log | script,info networka power-loss-a-primary end |
| 68.334 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
