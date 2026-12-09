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

- Data cables lost carrier and the guest was paused for 20.044 s.
- The new boot was detected at +15.946 s, with all lab checks passing at +17.951 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.199 | test | power-loss-b-secondary started in lab two-pair-strict |
| -1.670 | state | lab state before the test, try 1: pass |
| -1.632 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -1.589 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -1.547 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -1.499 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -1.498 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.109 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.833 | quiet window | clean |
| 3.833 | step | Baseline |
| 7.833 | step | switch-b2 power lost |
| 8.053 | power | cutting power to switch-b2 |
| 8.077 | switch-a2 log | interface,info inter-pair link down |
| 8.313 | switch-a2 log | interface,info ether3 link down |
| 8.391 | power | switch-b2 off and all data cables down |
| 8.537 | switch-b1 log | interface,info ether2 link down |
| 8.540 | switch-b1 log | bridge,warning "bridge" peer link down |
| 28.391 | step | switch-b2 power restored |
| 28.434 | power | restoring power to switch-b2 |
| 28.646 | switch-a2 log | interface,info inter-pair link up |
| 29.166 | power | switch-b2 running and all data cables up |
| 29.326 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.539 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.548 | switch-b1 log | bridge,warning "bridge" peer link down |
| 46.385 | recovery | full lab state after the power loss of switch-b2: pass |
| 62.386 | step | Power recovery |
| 65.386 | steps | last step ended |
| 67.377 | state | check after the steps: pass |
| 67.377 | state | All four switches run RouterOS 7.26rc2. pass |
| 67.377 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.377 | state | All four switches run with spanning tree off. pass |
| 67.377 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.377 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 67.377 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.377 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.377 | streams | measurement ended; captures wait for final replies |
| 67.890 | stopped | captures and streams stopped |
| 67.924 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 67.957 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 67.987 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 68.032 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 68.035 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
