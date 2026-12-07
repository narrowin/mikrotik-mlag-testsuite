# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209626 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208826 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208017 to 0.416052 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.312044 to 0.523651 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.065 s.
- The new boot was detected at +16.086 s, with all lab checks passing at +18.155 s after power-on dispatch, against a 180 s recovery deadline.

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
| -7.827 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -7.106 | state | lab state before the test, try 1: fail |
| -1.863 | state | lab state before the test, try 2: pass |
| -1.826 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.783 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.752 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.728 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.724 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.283 | state | check before the steps: pass |
| -0.283 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.283 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.283 | state | All four switches run with spanning tree off. pass |
| -0.283 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.283 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.283 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.283 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.080 | capture | started at host1:bond0 |
| -0.080 | capture | started at host2:bond0 |
| -0.026 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.023 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.867 | quiet window | clean |
| 3.867 | step | Baseline |
| 7.867 | step | switch-a1 power lost |
| 8.119 | power | cutting power to switch-a1 |
| 8.192 | switch-b1 log | interface,info inter-pair link down |
| 8.216 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, reply absent at source |
| 8.217 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.509 | switch-b1 log | interface,info ether3 link down |
| 8.568 | power | switch-a1 off and all data cables down |
| 9.069 | switch-a2 log | interface,info ether2 link down |
| 9.072 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.568 | step | switch-a1 power restored |
| 28.632 | power | restoring power to switch-a1 |
| 29.080 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.494 | power | switch-a1 running and all data cables up |
| 29.544 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.087 | switch-a2 log | bridge,warning "bridge" peer link down |
| 37.577 | switch-a2 log | interface,info inter-pair link down |
| 37.584 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.524 s, request absent at destination |
| 37.640 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 37.907 | switch-a2 log | interface,info inter-pair link up |
| 39.200 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 39.212 | switch-b1 log | interface,info inter-pair link up |
| 46.788 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.788 | step | Power recovery |
| 65.788 | steps | last step ended |
| 67.780 | state | check after the steps: pass |
| 67.780 | state | All four switches run RouterOS 7.26rc1. pass |
| 67.780 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.780 | state | All four switches run with spanning tree off. pass |
| 67.780 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.780 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.780 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.780 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.780 | streams | measurement ended; captures wait for final replies |
| 68.288 | stopped | captures and streams stopped |
| 68.321 | switch-a1 log | script,info networka power-loss-a-primary end |
| 68.346 | switch-a2 log | script,info networka power-loss-a-primary end |
| 68.381 | switch-b1 log | script,info networka power-loss-a-primary end |
| 68.415 | switch-b2 log | script,info networka power-loss-a-primary end |
| 68.425 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
