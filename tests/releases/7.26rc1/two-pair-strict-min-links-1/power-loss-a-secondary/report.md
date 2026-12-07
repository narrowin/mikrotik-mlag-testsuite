# PASS — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.058 s.
- The new boot was detected at +16.082 s, with all lab checks passing at +18.146 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.265 | test | power-loss-a-secondary started in lab two-pair-strict-min-links-1 |
| -1.682 | state | lab state before the test, try 1: pass |
| -1.657 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -1.619 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -1.593 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -1.556 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -1.548 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.921 | quiet window | clean |
| 3.921 | step | Baseline |
| 7.921 | step | switch-a2 power lost |
| 8.177 | power | cutting power to switch-a2 |
| 8.239 | switch-b2 log | interface,info inter-pair link down |
| 8.360 | switch-b2 log | interface,info ether3 link down |
| 8.594 | power | switch-a2 off and all data cables down |
| 9.171 | switch-a1 log | interface,info ether2 link down |
| 9.174 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.594 | step | switch-a2 power restored |
| 28.652 | power | restoring power to switch-a2 |
| 29.175 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.379 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.503 | power | switch-a2 running and all data cables up |
| 34.173 | switch-a1 log | bridge,warning "bridge" peer link down |
| 39.259 | switch-b2 log | interface,info inter-pair link up |
| 44.210 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe8c:e100 via rest-api |
| 46.797 | recovery | full lab state after the power loss of switch-a2: pass |
| 62.797 | step | Power recovery |
| 65.798 | steps | last step ended |
| 67.798 | state | check after the steps: pass |
| 67.798 | state | All four switches run RouterOS 7.26rc1. pass |
| 67.798 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.798 | state | All four switches run with spanning tree off. pass |
| 67.798 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.798 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.798 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.798 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.798 | streams | measurement ended; captures wait for final replies |
| 68.309 | stopped | captures and streams stopped |
| 68.331 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 68.355 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 68.396 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 68.433 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 68.442 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
