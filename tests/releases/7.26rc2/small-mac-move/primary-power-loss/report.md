# PASS — primary-power-loss

Withdraw all data links of switch1 in its checked primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.042 s.
- The new boot was detected at +15.727 s, with all lab checks passing at +16.890 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.391 | test | primary-power-loss started in lab small-mlag-mac-move |
| -0.892 | state | lab state before the test, try 1: pass |
| -0.857 | switch1 log | script,info networka primary-power-loss start |
| -0.820 | switch2 log | script,info networka primary-power-loss start |
| -0.816 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -0.109 | state | check before the steps: pass |
| -0.109 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.109 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.831 | quiet window | clean |
| 3.831 | step | Baseline |
| 7.831 | step | switch1 power lost |
| 7.981 | power | cutting power to switch1 |
| 8.277 | power | switch1 off and all data cables down |
| 8.680 | switch2 log | interface,info ether2 link down |
| 8.684 | switch2 log | bridge,warning "bridge" peer link down |
| 28.277 | step | switch1 power restored |
| 28.319 | power | restoring power to switch1 |
| 28.689 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 28.818 | power | switch1 running and all data cables up |
| 33.694 | switch2 log | bridge,warning "bridge" peer link down |
| 43.740 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feae:5e00 via rest-api |
| 45.209 | recovery | full lab state after the power loss of switch1: pass |
| 61.209 | step | Power recovery |
| 64.209 | steps | last step ended |
| 65.532 | state | check after the steps: pass |
| 65.532 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 65.532 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 65.532 | streams | measurement ended; captures wait for final replies |
| 66.043 | stopped | captures and streams stopped |
| 66.073 | switch1 log | script,info networka primary-power-loss end |
| 66.097 | switch2 log | script,info networka primary-power-loss end |
| 66.101 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
