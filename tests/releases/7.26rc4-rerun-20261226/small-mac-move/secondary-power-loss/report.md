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

- Data cables lost carrier and the guest was paused for 20.054 s.
- The new boot was detected at +15.820 s, with all lab checks passing at +16.959 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 197 frames (95 from 52:54:00:94:99:01, 102 from 52:54:00:a3:ea:01), most in 10 s: 67, from 37.1492 s (switch2 power restored), most in 1 s: 30 · pass.
- switch2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.391638 to 65.8772 s, switch2 -0.358869 to 65.9069 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.977 | test | secondary-power-loss started in lab small-mlag-mac-move |
| -0.430 | state | lab state before the test, try 1: pass |
| -0.392 | switch1 log | script,info networka secondary-power-loss start |
| -0.359 | switch2 log | script,info networka secondary-power-loss start |
| -0.354 | switch log | marker 'networka secondary-power-loss start' written on switch1, switch2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.112 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.877 | quiet window | clean |
| 3.878 | step | Baseline |
| 7.878 | step | switch2 power lost |
| 8.093 | power | cutting power to switch2 |
| 8.453 | power | switch2 off and all data cables down |
| 8.758 | switch1 log | interface,info ether2 link down |
| 8.760 | switch1 log | bridge,warning "bridge" peer link down |
| 28.453 | step | switch2 power restored |
| 28.507 | power | restoring power to switch2 |
| 28.772 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.096 | power | switch2 running and all data cables up |
| 33.773 | switch1 log | bridge,warning "bridge" peer link down |
| 45.466 | recovery | full lab state after the power loss of switch2: pass |
| 61.466 | step | Power recovery |
| 64.467 | steps | last step ended |
| 65.341 | state | check after the steps: pass |
| 65.341 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 65.341 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 65.342 | streams | measurement ended; captures wait for final replies |
| 65.854 | stopped | captures and streams stopped |
| 65.877 | switch1 log | script,info networka secondary-power-loss end |
| 65.907 | switch2 log | script,info networka secondary-power-loss end |
| 65.912 | switch log | marker 'networka secondary-power-loss end' written on switch1, switch2 |
