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

- Data cables lost carrier and the guest was paused for 20.045 s.
- The new boot was detected at +15.959 s, with all lab checks passing at +17.685 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.424 | state | lab state before the test, try 1: pass |
| -1.398 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -1.365 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -1.327 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -1.292 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -1.288 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.109 | state | All four switches run with spanning tree off. pass |
| -0.109 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.109 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.109 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.826 | quiet window | clean |
| 3.826 | step | Baseline |
| 7.827 | step | switch-a2 power lost |
| 8.061 | power | cutting power to switch-a2 |
| 8.104 | switch-b2 log | interface,info inter-pair link down |
| 8.218 | switch-b2 log | interface,info ether3 link down |
| 8.394 | switch-a1 log | interface,info ether2 link down |
| 8.397 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.413 | power | switch-a2 off and all data cables down |
| 28.414 | step | switch-a2 power restored |
| 28.459 | power | restoring power to switch-a2 |
| 28.674 | switch-b2 log | interface,info inter-pair link up |
| 29.202 | power | switch-a2 running and all data cables up |
| 29.240 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.406 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.414 | switch-a1 log | bridge,warning "bridge" peer link down |
| 40.837 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe07:6600 via rest-api |
| 46.143 | recovery | full lab state after the power loss of switch-a2: pass |
| 62.144 | step | Power recovery |
| 65.144 | steps | last step ended |
| 66.859 | state | check after the steps: pass |
| 66.859 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.859 | state | All four switches run with spanning tree off. pass |
| 66.859 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 66.859 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.859 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.860 | streams | measurement ended; captures wait for final replies |
| 67.378 | stopped | captures and streams stopped |
| 67.418 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 67.453 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 67.493 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 67.518 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 67.520 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
