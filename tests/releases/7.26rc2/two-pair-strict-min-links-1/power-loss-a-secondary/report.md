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

- Data cables lost carrier and the guest was paused for 20.062 s.
- The new boot was detected at +16.140 s, with all lab checks passing at +18.230 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.353 | test | power-loss-a-secondary started in lab two-pair-strict-min-links-1 |
| -1.725 | state | lab state before the test, try 1: pass |
| -1.686 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -1.658 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -1.621 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -1.587 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -1.585 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All four switches run RouterOS 7.26rc2. pass |
| -0.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.115 | state | All four switches run with spanning tree off. pass |
| -0.115 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.115 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.924 | quiet window | clean |
| 3.924 | step | Baseline |
| 7.924 | step | switch-a2 power lost |
| 8.208 | power | cutting power to switch-a2 |
| 8.245 | switch-b2 log | interface,info inter-pair link down |
| 8.662 | power | switch-a2 off and all data cables down |
| 8.860 | switch-b2 log | interface,info ether3 link down |
| 9.123 | switch-a1 log | interface,info ether2 link down |
| 9.126 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.663 | step | switch-a2 power restored |
| 28.724 | power | restoring power to switch-a2 |
| 29.117 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.623 | power | switch-a2 running and all data cables up |
| 29.882 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.124 | switch-a1 log | bridge,warning "bridge" peer link down |
| 39.264 | switch-b2 log | interface,info inter-pair link up |
| 46.954 | recovery | full lab state after the power loss of switch-a2: pass |
| 62.954 | step | Power recovery |
| 65.954 | steps | last step ended |
| 67.938 | state | check after the steps: pass |
| 67.938 | state | All four switches run RouterOS 7.26rc2. pass |
| 67.938 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 67.938 | state | All four switches run with spanning tree off. pass |
| 67.938 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 67.938 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 67.938 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 67.938 | state | Both cables of every host are eligible in its LACP bond. pass |
| 67.938 | streams | measurement ended; captures wait for final replies |
| 68.449 | stopped | captures and streams stopped |
| 68.471 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 68.503 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 68.529 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 68.563 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 68.565 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
