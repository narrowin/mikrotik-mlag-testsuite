# PASS — primary-power-loss

Withdraw all data links of switch1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:eth1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208785 s | pass |
| switch1 power lost | host2:bond0 → host1:eth1 | 5 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
| switch1 power lost | host1:via-switch1 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207018 s | pass |
| switch1 power lost | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:via-switch1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.055 s.
- The new boot was detected at +16.040 s, with all lab checks passing at +16.771 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch2:eth1 · 206 frames (106 from 52:54:00:56:ee:01, 100 from 52:54:00:a0:f0:01), most in 10 s: 79, from 37.4142 s (switch1 power restored), most in 1 s: 36 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch -0.439357 to 66.1391 s, switch1 -0.404852 to 66.1729 s, switch2 -0.373104 to 66.2064 s | must\_not heartbeat timeout | pass | not logged |
| Whole test | access-switch -0.439357 to 66.1391 s | must\_not uplink:0  becomes | pass | not logged |
| Whole test | access-switch -0.439357 to 66.1391 s | must\_not uplink:0  discarding | pass | not logged |
| Whole test | switch2 -0.373104 to 66.2064 s | must\_not :020000210102 cistEpc: | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.996 | test | primary-power-loss started in lab medium-mlag |
| -0.467 | state | lab state before the test, try 1: pass |
| -0.439 | access-switch log | script,info networka primary-power-loss start |
| -0.405 | switch1 log | script,info networka primary-power-loss start |
| -0.373 | switch2 log | script,info networka primary-power-loss start |
| -0.369 | switch log | marker 'networka primary-power-loss start' written on access-switch, switch1, switch2 |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.128 | state | All three switches run with spanning tree off. pass |
| -0.128 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.128 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.067 | capture | started at access-switch:eth1 |
| -0.067 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch2:eth1 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.177 | quiet window | clean |
| 4.177 | step | Baseline |
| 8.177 | step | switch1 power lost |
| 8.481 | power | cutting power to switch1 |
| 8.512 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.519 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.527 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.667 | switch2 log | interface,info ether2 link down |
| 8.676 | switch2 log | bridge,warning "bridge" peer link down |
| 8.894 | power | switch1 off and all data cables down |
| 9.221 | access-switch log | interface,info ether2 link down |
| 28.894 | step | switch1 power restored |
| 28.949 | power | restoring power to switch1 |
| 29.235 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.671 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.764 | power | switch1 running and all data cables up |
| 34.670 | switch2 log | bridge,warning "bridge" peer link down |
| 44.452 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea0:f000 via rest-api |
| 45.720 | recovery | full lab state after the power loss of switch1: pass |
| 61.720 | step | Power recovery |
| 64.720 | steps | last step ended |
| 65.595 | state | check after the steps: pass |
| 65.595 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 65.595 | state | All three switches run with spanning tree off. pass |
| 65.595 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 65.595 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 65.595 | streams | measurement ended; captures wait for final replies |
| 66.110 | stopped | captures and streams stopped |
| 66.139 | access-switch log | script,info networka primary-power-loss end |
| 66.173 | switch1 log | script,info networka primary-power-loss end |
| 66.206 | switch2 log | script,info networka primary-power-loss end |
| 66.208 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
