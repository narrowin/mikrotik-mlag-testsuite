# PASS — primary-power-loss

Withdraw all data links of switch1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:eth1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208048 s | pass |
| switch1 power lost | host2:bond0 → host1:eth1 | 5 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
| switch1 power lost | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208007 s | pass |
| switch1 power lost | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207987 s | pass |
| switch1 power restored | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.053 s.
- The new boot was detected at +24.116 s, with all lab checks passing at +24.870 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · the test stops its switch, so it is not captured.
- switch2:eth1 · 208 frames (112 from 52:54:00:b5:99:01, 96 from 52:54:00:bc:0a:01), most in 10 s: 64, from 45.5432 s (switch1 power restored), most in 1 s: 28 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.458496 to 74.2438 s, switch1 -0.423833 to 74.2721 s, switch2 -0.393265 to 74.3092 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.458496 to 74.2438 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.458496 to 74.2438 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.393265 to 74.3092 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.035 | test | primary-power-loss started in lab medium-mlag |
| -0.483 | state | lab state before the test, try 1: pass |
| -0.458 | access-switch log | script,info networka primary-power-loss start |
| -0.424 | switch1 log | script,info networka primary-power-loss start |
| -0.393 | switch2 log | script,info networka primary-power-loss start |
| -0.389 | switch log | marker 'networka primary-power-loss start' written on access-switch, switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.127 | state | All three switches run with spanning tree off. pass |
| -0.127 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.127 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.065 | capture | started at access-switch:eth1 |
| -0.065 | capture | started at access-switch:eth2 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:via-switch1 |
| -0.065 | capture | started at host1:via-switch2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth1 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.164 | quiet window | clean |
| 4.164 | step | Baseline |
| 8.164 | step | switch1 power lost |
| 8.467 | power | cutting power to switch1 |
| 8.496 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.520 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.528 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.533 | switch2 log | interface,info ether2 link down |
| 8.539 | switch2 log | bridge,warning "bridge" peer link down |
| 8.563 | access-switch log | interface,info ether2 link down |
| 8.903 | power | switch1 off and all data cables down |
| 28.903 | step | switch1 power restored |
| 28.956 | power | restoring power to switch1 |
| 29.536 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.558 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.745 | power | switch1 running and all data cables up |
| 34.535 | switch2 log | bridge,warning "bridge" peer link down |
| 39.541 | switch2 log | bridge,warning "bridge" peer link down |
| 44.540 | switch2 log | bridge,warning "bridge" peer link down |
| 48.768 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 52.642 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:febc:a00 via rest-api |
| 53.826 | recovery | full lab state after the power loss of switch1: pass |
| 69.826 | step | Power recovery |
| 72.827 | steps | last step ended |
| 73.702 | state | check after the steps: pass |
| 73.702 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 73.702 | state | All three switches run with spanning tree off. pass |
| 73.702 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 73.702 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 73.702 | streams | measurement ended; captures wait for final replies |
| 74.215 | stopped | captures and streams stopped |
| 74.244 | access-switch log | script,info networka primary-power-loss end |
| 74.272 | switch1 log | script,info networka primary-power-loss end |
| 74.309 | switch2 log | script,info networka primary-power-loss end |
| 74.316 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
