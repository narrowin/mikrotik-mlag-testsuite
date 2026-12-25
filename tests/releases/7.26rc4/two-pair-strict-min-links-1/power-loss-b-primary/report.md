# PASS — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208038 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.039 s.
- The new boot was detected at +15.937 s, with all lab checks passing at +17.953 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.032 | test | power-loss-b-primary started in lab two-pair-strict-min-links-1 |
| -0.499 | state | lab state before the test, try 1: pass |
| -0.479 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.454 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.418 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.385 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.375 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.109 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.820 | quiet window | clean |
| 3.820 | step | Baseline |
| 7.821 | step | switch-b1 power lost |
| 8.107 | power | cutting power to switch-b1 |
| 8.111 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.204 | switch-a1 log | interface,info inter-pair link down |
| 8.218 | switch-a1 log | interface,info ether3 link down |
| 8.458 | power | switch-b1 off and all data cables down |
| 8.471 | switch-b2 log | interface,info ether2 link down |
| 8.473 | switch-b2 log | bridge,warning "bridge" peer link down |
| 28.458 | step | switch-b1 power restored |
| 28.497 | power | restoring power to switch-b1 |
| 29.219 | power | switch-b1 running and all data cables up |
| 29.224 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.479 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.486 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.445 | switch-a1 log | interface,info inter-pair link up |
| 40.724 | switch-b1 log | system,error,critical router was rebooted without proper shutdown |
| 40.724 | switch-b1 log | interface,info lo link up |
| 40.724 | switch-b1 log | interface,info mgmt link up |
| 40.724 | switch-b1 log | interface,info host1 link up |
| 40.724 | switch-b1 log | interface,info host1 link down |
| 40.724 | switch-b1 log | interface,info host1 link up |
| 40.724 | switch-b1 log | interface,info inter-pair link up |
| 40.724 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feb4:3700 via rest-api |
| 46.451 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.451 | step | Power recovery |
| 65.451 | steps | last step ended |
| 66.339 | state | check after the steps: pass |
| 66.339 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.339 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.339 | state | All four switches run with spanning tree off. pass |
| 66.339 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.339 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 66.339 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.339 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.340 | streams | measurement ended; captures wait for final replies |
| 66.848 | stopped | captures and streams stopped |
| 66.881 | switch-a1 log | script,info networka power-loss-b-primary end |
| 66.914 | switch-a2 log | script,info networka power-loss-b-primary end |
| 66.943 | switch-b1 log | script,info networka power-loss-b-primary end |
| 66.986 | switch-b2 log | script,info networka power-loss-b-primary end |
| 66.993 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
