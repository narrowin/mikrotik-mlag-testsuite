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
- The new boot was detected at +15.706 s, with all lab checks passing at +16.834 s after power-on dispatch, against a 180 s recovery deadline.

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
| -0.931 | test | secondary-power-loss started in lab small-mlag-mac-move |
| -0.428 | state | lab state before the test, try 1: pass |
| -0.389 | switch1 log | script,info networka secondary-power-loss start |
| -0.363 | switch2 log | script,info networka secondary-power-loss start |
| -0.359 | switch log | marker 'networka secondary-power-loss start' written on switch1, switch2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.109 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.821 | quiet window | clean |
| 3.821 | step | Baseline |
| 7.821 | step | switch2 power lost |
| 8.017 | power | cutting power to switch2 |
| 8.295 | power | switch2 off and all data cables down |
| 8.557 | switch1 log | interface,info ether2 link down |
| 8.559 | switch1 log | bridge,warning "bridge" peer link down |
| 28.296 | step | switch2 power restored |
| 28.337 | power | restoring power to switch2 |
| 28.568 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 28.827 | power | switch2 running and all data cables up |
| 33.574 | switch1 log | bridge,warning "bridge" peer link down |
| 42.780 | switch2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe72:7c00 via rest-api |
| 45.171 | recovery | full lab state after the power loss of switch2: pass |
| 61.171 | step | Power recovery |
| 64.172 | steps | last step ended |
| 65.056 | state | check after the steps: pass |
| 65.056 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 65.056 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 65.056 | streams | measurement ended; captures wait for final replies |
| 65.574 | stopped | captures and streams stopped |
| 65.611 | switch1 log | script,info networka secondary-power-loss end |
| 65.646 | switch2 log | script,info networka secondary-power-loss end |
| 65.651 | switch log | marker 'networka secondary-power-loss end' written on switch1, switch2 |
