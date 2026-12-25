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

- Data cables lost carrier and the guest was paused for 20.063 s.
- The new boot was detected at +16.075 s, with all lab checks passing at +17.821 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.124 | test | power-loss-b-secondary started in lab two-pair |
| -0.488 | state | lab state before the test, try 1: pass |
| -0.467 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -0.429 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -0.398 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -0.371 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -0.368 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.879 | quiet window | clean |
| 3.879 | step | Baseline |
| 7.879 | step | switch-b2 power lost |
| 8.194 | power | cutting power to switch-b2 |
| 8.231 | switch-a2 log | interface,info inter-pair link down |
| 8.589 | switch-b1 log | interface,info ether2 link down |
| 8.592 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.646 | power | switch-b2 off and all data cables down |
| 8.761 | switch-a2 log | interface,info ether3 link down |
| 28.646 | step | switch-b2 power restored |
| 28.709 | power | restoring power to switch-b2 |
| 29.020 | switch-a2 log | interface,info inter-pair link up |
| 29.557 | power | switch-b2 running and all data cables up |
| 29.607 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.770 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.605 | switch-b1 log | bridge,warning "bridge" peer link down |
| 44.196 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe48:e000 via rest-api |
| 46.530 | recovery | full lab state after the power loss of switch-b2: pass |
| 62.530 | step | Power recovery |
| 65.531 | steps | last step ended |
| 66.422 | state | check after the steps: pass |
| 66.422 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.422 | state | All four switches run with spanning tree off. pass |
| 66.422 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 66.422 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.422 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.423 | streams | measurement ended; captures wait for final replies |
| 66.935 | stopped | captures and streams stopped |
| 66.966 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 66.996 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 67.026 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 67.051 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 67.052 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
