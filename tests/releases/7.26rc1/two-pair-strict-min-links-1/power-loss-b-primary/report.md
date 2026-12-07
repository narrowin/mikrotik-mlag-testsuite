# PASS — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 4 at one ping every 100 ms | 0.208014 to 0.414185 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 4 at one ping every 100 ms | 0.208445 to 0.4116 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.065 s.
- The new boot was detected at +16.131 s, with all lab checks passing at +18.153 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.347 | test | power-loss-b-primary started in lab two-pair-strict-min-links-1 |
| -1.725 | state | lab state before the test, try 1: pass |
| -1.691 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.660 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.621 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.583 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.583 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.898 | quiet window | clean |
| 3.899 | step | Baseline |
| 7.899 | step | switch-b1 power lost |
| 8.153 | power | cutting power to switch-b1 |
| 8.216 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.217 s, request absent at destination |
| 8.217 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.268 | switch-a1 log | interface,info inter-pair link down |
| 8.478 | switch-b2 log | interface,info ether2 link down |
| 8.481 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.603 | power | switch-b1 off and all data cables down |
| 8.624 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.412 s, request absent at destination |
| 8.632 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.414 s, request absent at destination |
| 8.793 | switch-a1 log | interface,info ether3 link down |
| 28.603 | step | switch-b1 power restored |
| 28.668 | power | restoring power to switch-b1 |
| 29.497 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.568 | power | switch-b1 running and all data cables up |
| 29.792 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.505 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.288 | switch-a1 log | interface,info inter-pair link up |
| 44.213 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:febc:bb00 via rest-api |
| 46.821 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.821 | step | Power recovery |
| 65.821 | steps | last step ended |
| 67.826 | state | check after the steps: pass |
| 67.826 | state | All four switches run RouterOS 7.26rc1. pass |
| 67.826 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.826 | state | All four switches run with spanning tree off. pass |
| 67.826 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.826 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.826 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.826 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.826 | streams | measurement ended; captures wait for final replies |
| 68.341 | stopped | captures and streams stopped |
| 68.369 | switch-a1 log | script,info networka power-loss-b-primary end |
| 68.406 | switch-a2 log | script,info networka power-loss-b-primary end |
| 68.444 | switch-b1 log | script,info networka power-loss-b-primary end |
| 68.479 | switch-b2 log | script,info networka power-loss-b-primary end |
| 68.482 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
