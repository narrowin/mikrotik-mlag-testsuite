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

- Data cables lost carrier and the guest was paused for 20.043 s.
- The new boot was detected at +9.830 s, with all lab checks passing at +10.969 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.442 | test | secondary-power-loss started in lab small-mlag-mac-move |
| -0.926 | state | lab state before the test, try 1: pass |
| -0.900 | switch1 log | script,info networka secondary-power-loss start |
| -0.863 | switch2 log | script,info networka secondary-power-loss start |
| -0.861 | switch log | marker 'networka secondary-power-loss start' written on switch1, switch2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.110 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.829 | quiet window | clean |
| 3.830 | step | Baseline |
| 7.830 | step | switch2 power lost |
| 7.985 | power | cutting power to switch2 |
| 8.285 | power | switch2 off and all data cables down |
| 8.479 | switch1 log | interface,info ether2 link down |
| 8.481 | switch1 log | bridge,warning "bridge" peer link down |
| 28.286 | step | switch2 power restored |
| 28.328 | power | restoring power to switch2 |
| 28.857 | power | switch2 running and all data cables up |
| 29.504 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.512 | switch1 log | bridge,warning "bridge" peer link down |
| 38.631 | switch2 log | system,error,critical router was rebooted without proper shutdown |
| 38.631 | switch2 log | interface,info lo link up |
| 38.631 | switch2 log | interface,info mgmt link up |
| 38.631 | switch2 log | interface,info host1 link up |
| 38.631 | switch2 log | interface,info host2 link up |
| 38.631 | switch2 log | interface,info host1 link down |
| 38.631 | switch2 log | interface,info host1 link up |
| 38.631 | switch2 log | interface,info host2 link down |
| 38.631 | switch2 log | interface,info host2 link up |
| 38.631 | switch2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe86:d000 via rest-api |
| 39.297 | recovery | full lab state after the power loss of switch2: pass |
| 55.297 | step | Power recovery |
| 58.297 | steps | last step ended |
| 59.604 | state | check after the steps: pass |
| 59.604 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 59.604 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 59.604 | streams | measurement ended; captures wait for final replies |
| 60.116 | stopped | captures and streams stopped |
| 60.146 | switch1 log | script,info networka secondary-power-loss end |
| 60.179 | switch2 log | script,info networka secondary-power-loss end |
| 60.181 | switch log | marker 'networka secondary-power-loss end' written on switch1, switch2 |
