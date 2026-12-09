# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20008 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208037 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.068 s.
- The new boot was detected at +16.129 s, with all lab checks passing at +18.193 s after power-on dispatch, against a 180 s recovery deadline.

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
| -7.824 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -7.104 | state | lab state before the test, try 1: fail |
| -1.843 | state | lab state before the test, try 2: pass |
| -1.803 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.763 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.724 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.686 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.681 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.215 | state | check before the steps: pass |
| -0.215 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.215 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.215 | state | All four switches run with spanning tree off. pass |
| -0.215 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.215 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.215 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.215 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.112 | capture | started at host1:bond0 |
| -0.112 | capture | started at host2:bond0 |
| -0.056 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.050 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.887 | quiet window | clean |
| 3.887 | step | Baseline |
| 7.888 | step | switch-a1 power lost |
| 8.160 | power | cutting power to switch-a1 |
| 8.206 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.2 s, request absent at destination |
| 8.207 | switch-b1 log | interface,info inter-pair link down |
| 8.220 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.292 | switch-b1 log | interface,info ether3 link down |
| 8.608 | power | switch-a1 off and all data cables down |
| 8.892 | switch-a2 log | interface,info ether2 link down |
| 8.895 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.609 | step | switch-a1 power restored |
| 28.676 | power | restoring power to switch-a1 |
| 29.297 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.568 | power | switch-a1 running and all data cables up |
| 29.885 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.884 | switch-a2 log | bridge,warning "bridge" peer link down |
| 39.447 | switch-b1 log | interface,info inter-pair link up |
| 40.739 | switch-a1 log | system,error,critical router was rebooted without proper shutdown |
| 40.739 | switch-a1 log | interface,info lo link up |
| 40.739 | switch-a1 log | interface,info mgmt link up |
| 40.739 | switch-a1 log | interface,info host2 link up |
| 40.739 | switch-a1 log | interface,info host2 link down |
| 40.739 | switch-a1 log | interface,info host2 link up |
| 40.739 | switch-a1 log | interface,info inter-pair link up |
| 40.739 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fedf:3e00 via rest-api |
| 46.869 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.869 | step | Power recovery |
| 65.869 | steps | last step ended |
| 67.864 | state | check after the steps: pass |
| 67.864 | state | All four switches run RouterOS 7.26rc2. pass |
| 67.864 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.864 | state | All four switches run with spanning tree off. pass |
| 67.864 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.864 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.864 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.864 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.864 | streams | measurement ended; captures wait for final replies |
| 68.376 | stopped | captures and streams stopped |
| 68.397 | switch-a1 log | script,info networka power-loss-a-primary end |
| 68.423 | switch-a2 log | script,info networka power-loss-a-primary end |
| 68.460 | switch-b1 log | script,info networka power-loss-a-primary end |
| 68.500 | switch-b2 log | script,info networka power-loss-a-primary end |
| 68.502 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
