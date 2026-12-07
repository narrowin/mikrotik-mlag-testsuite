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

- Data cables lost carrier and the guest was paused for 20.074 s.
- The new boot was detected at +16.114 s, with all lab checks passing at +18.179 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.309 | test | power-loss-b-secondary started in lab two-pair-strict-min-links-1 |
| -1.709 | state | lab state before the test, try 1: pass |
| -1.671 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -1.628 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -1.592 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -1.552 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -1.548 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.890 | quiet window | clean |
| 3.890 | step | Baseline |
| 7.890 | step | switch-b2 power lost |
| 8.144 | power | cutting power to switch-b2 |
| 8.181 | switch-a2 log | interface,info inter-pair link down |
| 8.221 | switch-b1 log | interface,info ether2 link down |
| 8.227 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.608 | power | switch-b2 off and all data cables down |
| 8.658 | switch-a2 log | interface,info ether3 link down |
| 28.608 | step | switch-b2 power restored |
| 28.682 | power | restoring power to switch-b2 |
| 29.231 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.564 | power | switch-b2 running and all data cables up |
| 29.667 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.228 | switch-b1 log | bridge,warning "bridge" peer link down |
| 40.189 | switch-a2 log | interface,info inter-pair link up |
| 42.070 | switch-b2 log | interface,info inter-pair link up |
| 42.070 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea9:f900 via rest-api |
| 46.861 | recovery | full lab state after the power loss of switch-b2: pass |
| 62.861 | step | Power recovery |
| 65.862 | steps | last step ended |
| 67.842 | state | check after the steps: pass |
| 67.842 | state | All four switches run RouterOS 7.26rc1. pass |
| 67.842 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.842 | state | All four switches run with spanning tree off. pass |
| 67.842 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.842 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.842 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.842 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.843 | streams | measurement ended; captures wait for final replies |
| 68.354 | stopped | captures and streams stopped |
| 68.374 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 68.403 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 68.433 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 68.470 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 68.480 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
