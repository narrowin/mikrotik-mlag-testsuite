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

- Data cables lost carrier and the guest was paused for 20.064 s.
- The new boot was detected at +16.099 s, with all lab checks passing at +18.169 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.146 | test | power-loss-a-secondary started in lab two-pair-strict |
| -0.502 | state | lab state before the test, try 1: pass |
| -0.466 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -0.437 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -0.413 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -0.384 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -0.381 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.112 | state | All four switches run with spanning tree off. pass |
| -0.112 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.112 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.879 | quiet window | clean |
| 3.879 | step | Baseline |
| 7.879 | step | switch-a2 power lost |
| 8.198 | power | cutting power to switch-a2 |
| 8.260 | switch-b2 log | interface,info inter-pair link down |
| 8.275 | switch-a1 log | interface,info ether2 link down |
| 8.277 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.625 | power | switch-a2 off and all data cables down |
| 8.780 | switch-b2 log | interface,info ether3 link down |
| 28.625 | step | switch-a2 power restored |
| 28.689 | power | restoring power to switch-a2 |
| 28.941 | switch-b2 log | interface,info inter-pair link up |
| 29.277 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.562 | power | switch-a2 running and all data cables up |
| 29.781 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.276 | switch-a1 log | bridge,warning "bridge" peer link down |
| 44.193 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe16:d800 via rest-api |
| 46.858 | recovery | full lab state after the power loss of switch-a2: pass |
| 62.858 | step | Power recovery |
| 65.858 | steps | last step ended |
| 66.753 | state | check after the steps: pass |
| 66.753 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.753 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.753 | state | All four switches run with spanning tree off. pass |
| 66.753 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.753 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.753 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.753 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.753 | streams | measurement ended; captures wait for final replies |
| 67.261 | stopped | captures and streams stopped |
| 67.299 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 67.335 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 67.362 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 67.400 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 67.407 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
