# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20799 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208996 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.208047 to 0.416027 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 3 at one ping every 100 ms | 0.208057 to 0.416024 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.057 s.
- The new boot was detected at +16.089 s, with all lab checks passing at +18.153 s after power-on dispatch, against a 180 s recovery deadline.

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
| -7.816 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -7.106 | state | lab state before the test, try 1: fail |
| -1.852 | state | lab state before the test, try 2: pass |
| -1.819 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.775 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.740 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.700 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.695 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.222 | state | check before the steps: pass |
| -0.222 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.222 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.222 | state | All four switches run with spanning tree off. pass |
| -0.222 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.222 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.222 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.222 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host2:bond0 |
| -0.014 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.901 | quiet window | clean |
| 3.901 | step | Baseline |
| 7.902 | step | switch-a1 power lost |
| 8.157 | power | cutting power to switch-a1 |
| 8.178 | switch-a2 log | interface,info ether2 link down |
| 8.183 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.214 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.214 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.279 | switch-b1 log | interface,info inter-pair link down |
| 8.594 | power | switch-a1 off and all data cables down |
| 8.959 | switch-b1 log | interface,info ether3 link down |
| 28.594 | step | switch-a1 power restored |
| 28.651 | power | restoring power to switch-a1 |
| 28.979 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.187 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.510 | power | switch-a1 running and all data cables up |
| 34.196 | switch-a2 log | bridge,warning "bridge" peer link down |
| 37.843 | switch-a2 log | interface,info inter-pair link down |
| 37.909 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 37.933 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 38.173 | switch-a2 log | interface,info inter-pair link up |
| 40.180 | switch-b1 log | interface,info inter-pair link up |
| 41.107 | switch-a1 log | interface,info inter-pair link up |
| 41.107 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fef7:3e00 via rest-api |
| 46.804 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.805 | step | Power recovery |
| 65.805 | steps | last step ended |
| 67.817 | state | check after the steps: pass |
| 67.817 | state | All four switches run RouterOS 7.26rc1. pass |
| 67.817 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.817 | state | All four switches run with spanning tree off. pass |
| 67.817 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.817 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.817 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.817 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.817 | streams | measurement ended; captures wait for final replies |
| 68.327 | stopped | captures and streams stopped |
| 68.349 | switch-a1 log | script,info networka power-loss-a-primary end |
| 68.374 | switch-a2 log | script,info networka power-loss-a-primary end |
| 68.418 | switch-b1 log | script,info networka power-loss-a-primary end |
| 68.450 | switch-b2 log | script,info networka power-loss-a-primary end |
| 68.453 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
