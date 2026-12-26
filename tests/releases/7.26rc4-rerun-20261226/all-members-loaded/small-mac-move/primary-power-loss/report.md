# PASS — primary-power-loss

Withdraw all data links of switch1 in its checked primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.043 s.
- The new boot was detected at +9.907 s, with all lab checks passing at +11.069 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 175 frames (85 from 52:54:00:eb:01:01, 90 from 52:54:00:f0:f5:01), most in 10 s: 65, from 35.9257 s (switch1 power restored), most in 1 s: 28 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.402123 to 60.0722 s, switch2 -0.360757 to 60.1101 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.931 | test | primary-power-loss started in lab small-mlag-mac-move |
| -0.424 | state | lab state before the test, try 1: pass |
| -0.402 | switch1 log | script,info networka primary-power-loss start |
| -0.361 | switch2 log | script,info networka primary-power-loss start |
| -0.357 | switch log | marker 'networka primary-power-loss start' written on switch1, switch2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.118 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.060 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.965 | quiet window | clean |
| 3.965 | step | Baseline |
| 7.965 | step | switch1 power lost |
| 8.169 | power | cutting power to switch1 |
| 8.495 | switch2 log | interface,info ether2 link down |
| 8.498 | switch2 log | bridge,warning "bridge" peer link down |
| 8.530 | power | switch1 off and all data cables down |
| 28.531 | step | switch1 power restored |
| 28.573 | power | restoring power to switch1 |
| 29.340 | power | switch1 running and all data cables up |
| 29.494 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.492 | switch2 log | bridge,warning "bridge" peer link down |
| 38.987 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feeb:100 via rest-api |
| 39.642 | recovery | full lab state after the power loss of switch1: pass |
| 55.642 | step | Power recovery |
| 58.643 | steps | last step ended |
| 59.526 | state | check after the steps: pass |
| 59.526 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 59.526 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 59.526 | streams | measurement ended; captures wait for final replies |
| 60.040 | stopped | captures and streams stopped |
| 60.072 | switch1 log | script,info networka primary-power-loss end |
| 60.110 | switch2 log | script,info networka primary-power-loss end |
| 60.116 | switch log | marker 'networka primary-power-loss end' written on switch1, switch2 |
