# PASS — secondary-power-loss

Withdraw all data links of switch2 in its checked secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch2** · pass

- Data cables lost carrier and the guest was paused for 20.042 s.
- The new boot was detected at +15.701 s, with all lab checks passing at +16.873 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.402 | test | secondary-power-loss started in lab small-mlag-mac-move |
| -0.895 | state | lab state before the test, try 1: pass |
| -0.868 | switch1 log | script,info networka secondary-power-loss start |
| -0.834 | switch2 log | script,info networka secondary-power-loss start |
| -0.829 | switch log | marker 'networka secondary-power-loss start' written on switch1, switch2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.110 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.829 | quiet window | clean |
| 3.829 | step | Baseline |
| 7.829 | step | switch2 power lost |
| 7.980 | power | cutting power to switch2 |
| 8.292 | power | switch2 off and all data cables down |
| 8.333 | switch1 log | interface,info ether2 link down |
| 8.335 | switch1 log | bridge,warning "bridge" peer link down |
| 28.292 | step | switch2 power restored |
| 28.334 | power | restoring power to switch2 |
| 28.819 | power | switch2 running and all data cables up |
| 29.338 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.347 | switch1 log | bridge,warning "bridge" peer link down |
| 45.207 | recovery | full lab state after the power loss of switch2: pass |
| 61.208 | step | Power recovery |
| 64.208 | steps | last step ended |
| 65.520 | state | check after the steps: pass |
| 65.520 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 65.520 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 65.520 | streams | measurement ended; captures wait for final replies |
| 66.030 | stopped | captures and streams stopped |
| 66.052 | switch1 log | script,info networka secondary-power-loss end |
| 66.076 | switch2 log | script,info networka secondary-power-loss end |
| 66.077 | switch log | marker 'networka secondary-power-loss end' written on switch1, switch2 |
