# PASS — secondary-power-loss

Withdraw all data links of switch2 in its checked secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power lost | host1:via-switch2 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch2 power restored | host1:via-switch2 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch2** · pass

- Data cables lost carrier and the guest was paused for 20.045 s.
- The new boot was detected at +16.319 s, with all lab checks passing at +17.483 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 197 frames (101 from 52:54:00:eb:01:01, 96 from 52:54:00:f0:f5:01), most in 10 s: 68, from 36.0227 s (switch2 power restored), most in 1 s: 32 · pass.
- switch2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.402101 to 66.4581 s, switch2 -0.372255 to 66.4907 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.940 | test | secondary-power-loss started in lab small-mlag-mac-move |
| -0.424 | state | lab state before the test, try 1: pass |
| -0.402 | switch1 log | script,info networka secondary-power-loss start |
| -0.372 | switch2 log | script,info networka secondary-power-loss start |
| -0.368 | switch log | marker 'networka secondary-power-loss start' written on switch1, switch2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.118 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.988 | quiet window | clean |
| 3.988 | step | Baseline |
| 7.989 | step | switch2 power lost |
| 8.191 | power | cutting power to switch2 |
| 8.513 | power | switch2 off and all data cables down |
| 9.015 | switch1 log | interface,info ether2 link down |
| 9.017 | switch1 log | bridge,warning "bridge" peer link down |
| 28.514 | step | switch2 power restored |
| 28.559 | power | restoring power to switch2 |
| 29.657 | power | switch2 running and all data cables up |
| 30.022 | switch1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 35.020 | switch1 log | bridge,warning "bridge" peer link down |
| 40.109 | switch2 log | system,error,critical router was rebooted without proper shutdown |
| 40.109 | switch2 log | interface,info lo link up |
| 40.109 | switch2 log | interface,info mgmt link up |
| 40.109 | switch2 log | interface,info host1 link up |
| 40.109 | switch2 log | interface,info host2 link up |
| 40.109 | switch2 log | interface,info host1 link down |
| 40.109 | switch2 log | interface,info host1 link up |
| 40.109 | switch2 log | interface,info host2 link down |
| 40.109 | switch2 log | interface,info host2 link up |
| 40.109 | switch2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fef0:f500 via rest-api |
| 46.042 | recovery | full lab state after the power loss of switch2: pass |
| 62.042 | step | Power recovery |
| 65.043 | steps | last step ended |
| 65.915 | state | check after the steps: pass |
| 65.915 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 65.915 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 65.915 | streams | measurement ended; captures wait for final replies |
| 66.428 | stopped | captures and streams stopped |
| 66.458 | switch1 log | script,info networka secondary-power-loss end |
| 66.491 | switch2 log | script,info networka secondary-power-loss end |
| 66.493 | switch log | marker 'networka secondary-power-loss end' written on switch1, switch2 |
