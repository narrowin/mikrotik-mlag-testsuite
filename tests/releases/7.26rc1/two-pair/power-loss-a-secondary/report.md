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

- Data cables lost carrier and the guest was paused for 20.046 s.
- The new boot was detected at +9.800 s, with all lab checks passing at +11.510 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.963 | test | power-loss-a-secondary started in lab two-pair |
| -1.414 | state | lab state before the test, try 1: pass |
| -1.377 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -1.335 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -1.306 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -1.269 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -1.261 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.110 | state | All four switches run with spanning tree off. pass |
| -0.110 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.110 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.836 | quiet window | clean |
| 3.836 | step | Baseline |
| 7.836 | step | switch-a2 power lost |
| 8.069 | power | cutting power to switch-a2 |
| 8.091 | switch-b2 log | interface,info inter-pair link down |
| 8.339 | switch-b2 log | interface,info ether3 link down |
| 8.420 | switch-a1 log | interface,info ether2 link down |
| 8.422 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.500 | power | switch-a2 off and all data cables down |
| 28.500 | step | switch-a2 power restored |
| 28.546 | power | restoring power to switch-a2 |
| 28.771 | switch-b2 log | interface,info inter-pair link up |
| 29.340 | power | switch-a2 running and all data cables up |
| 29.350 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.419 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.426 | switch-a1 log | bridge,warning "bridge" peer link down |
| 38.786 | switch-a2 log | system,error,critical router was rebooted without proper shutdown |
| 38.786 | switch-a2 log | interface,info lo link up |
| 38.786 | switch-a2 log | interface,info mgmt link up |
| 38.786 | switch-a2 log | interface,info inter-pair link up |
| 38.786 | switch-a2 log | interface,info host2 link up |
| 38.786 | switch-a2 log | interface,info inter-pair link down |
| 38.786 | switch-a2 log | interface,info inter-pair link up |
| 38.786 | switch-a2 log | interface,info host2 link down |
| 38.786 | switch-a2 log | interface,info host2 link up |
| 38.786 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe8c:8100 via rest-api |
| 40.056 | recovery | full lab state after the power loss of switch-a2: pass |
| 56.056 | step | Power recovery |
| 59.056 | steps | last step ended |
| 60.786 | state | check after the steps: pass |
| 60.786 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 60.786 | state | All four switches run with spanning tree off. pass |
| 60.786 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 60.786 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 60.786 | state | Both cables of every host are eligible in its LACP bond. pass |
| 60.786 | streams | measurement ended; captures wait for final replies |
| 61.297 | stopped | captures and streams stopped |
| 61.318 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 61.350 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 61.379 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 61.404 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 61.407 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
