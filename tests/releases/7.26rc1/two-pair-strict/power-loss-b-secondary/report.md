# PASS — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.070 s.
- The new boot was detected at +10.890 s, with all lab checks passing at +12.930 s after power-on dispatch, against a 180 s recovery deadline.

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
| -37.236 | test | power-loss-b-secondary started in lab two-pair-strict |
| -1.649 | state | lab state before the test, try 1: pass |
| -1.627 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -1.604 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -1.582 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -1.559 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -1.558 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| 3.862 | quiet window | clean |
| 3.862 | step | Baseline |
| 7.862 | step | switch-b2 power lost |
| 8.103 | power | cutting power to switch-b2 |
| 8.179 | switch-a2 log | interface,info inter-pair link down |
| 8.381 | switch-a2 log | interface,info ether3 link down |
| 8.479 | power | switch-b2 off and all data cables down |
| 8.497 | switch-b1 log | interface,info ether2 link down |
| 8.499 | switch-b1 log | bridge,warning "bridge" peer link down |
| 28.479 | step | switch-b2 power restored |
| 28.549 | power | restoring power to switch-b2 |
| 28.751 | switch-a2 log | interface,info inter-pair link up |
| 29.359 | power | switch-b2 running and all data cables up |
| 29.403 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.517 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.526 | switch-b1 log | bridge,warning "bridge" peer link down |
| 39.440 | switch-b2 log | system,error,critical router was rebooted without proper shutdown |
| 39.440 | switch-b2 log | interface,info lo link up |
| 39.440 | switch-b2 log | interface,info mgmt link up |
| 39.440 | switch-b2 log | interface,info inter-pair link up |
| 39.440 | switch-b2 log | interface,info host1 link up |
| 39.440 | switch-b2 log | interface,info inter-pair link down |
| 39.440 | switch-b2 log | interface,info inter-pair link up |
| 39.440 | switch-b2 log | interface,info host1 link down |
| 39.440 | switch-b2 log | interface,info host1 link up |
| 39.440 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe68:6800 via rest-api |
| 41.479 | recovery | full lab state after the power loss of switch-b2: pass |
| 57.480 | step | Power recovery |
| 60.480 | steps | last step ended |
| 62.495 | state | check after the steps: pass |
| 62.495 | state | All four switches run RouterOS 7.26rc1. pass |
| 62.495 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 62.495 | state | All four switches run with spanning tree off. pass |
| 62.495 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 62.495 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 62.495 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 62.495 | state | Both cables of every host are eligible in its LACP bond. pass |
| 62.495 | streams | measurement ended; captures wait for final replies |
| 63.010 | stopped | captures and streams stopped |
| 63.033 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 63.067 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 63.098 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 63.131 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 63.133 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
