# FAIL — primary-power-loss

Withdraw all data links of switch1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step switch1 power lost is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power lost | host1:eth1 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.311873 to 0.520027 s | pass |
| switch1 power lost | host2:bond0 → host1:eth1 | 5 s | 5 at one ping every 100 ms | 0.312036 to 0.520022 s | pass |
| switch1 power lost | host1:via-switch1 → host2:bond0 | 5 s | 5 at one ping every 100 ms | 0.312036 to 0.520032 s | pass |
| switch1 power lost | host1:via-switch2 → host2:bond0 | 0 s | 3 at one ping every 100 ms | 0.207943 to 0.415924 s | fail |
| switch1 power restored | host1:eth1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host2:bond0 → host1:eth1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:via-switch1 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch1 power restored | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch1** · pass

- Data cables lost carrier and the guest was paused for 20.036 s.
- The new boot was detected at +24.001 s, with all lab checks passing at +24.748 s after power-on dispatch, against a 180 s recovery deadline.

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

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.255 | test | primary-power-loss started in lab medium-mlag |
| -0.756 | state | lab state before the test, try 1: pass |
| -0.732 | access-switch log | script,info networka primary-power-loss start |
| -0.694 | switch1 log | script,info networka primary-power-loss start |
| -0.665 | switch2 log | script,info networka primary-power-loss start |
| -0.650 | switch log | marker 'networka primary-power-loss start' written on access-switch, switch1, switch2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.117 | state | All three switches run with spanning tree off. pass |
| -0.117 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.117 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.061 | capture | started at access-switch:eth1 |
| -0.061 | capture | started at access-switch:eth2 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:via-switch1 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.008 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.003 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.988 | quiet window | clean |
| 3.988 | step | Baseline |
| 7.988 | step | switch1 power lost |
| 8.199 | power | cutting power to switch1 |
| 8.210 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.210 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1; lost replies seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.211 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at access-switch:eth1 1 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1 |
| 8.263 | switch2 log | interface,info ether2 link down |
| 8.266 | switch2 log | bridge,warning "bridge" peer link down |
| 8.418 | host2-to-host1 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 0 of 4, host2:eth1 0 of 4, host2:eth2 3 of 4 |
| 8.418 | host1-via-switch1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 8.419 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 4, access-switch:eth2 4 of 4, host2:eth1 0 of 4, host2:eth2 0 of 4 |
| 8.427 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 3 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3 |
| 8.531 | power | switch1 off and all data cables down |
| 8.966 | access-switch log | interface,info ether2 link down |
| 28.531 | step | switch1 power restored |
| 28.567 | power | restoring power to switch1 |
| 28.977 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.258 | power | switch1 running and all data cables up |
| 29.260 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.267 | switch2 log | bridge,warning "bridge" peer link down |
| 39.275 | switch2 log | bridge,warning "bridge" peer link down |
| 44.274 | switch2 log | bridge,warning "bridge" peer link down |
| 52.446 | switch1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe47:e200 via rest-api |
| 53.315 | recovery | full lab state after the power loss of switch1: pass |
| 69.315 | step | Power recovery |
| 72.316 | steps | last step ended |
| 73.430 | state | check after the steps: pass |
| 73.430 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 73.430 | state | All three switches run with spanning tree off. pass |
| 73.430 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 73.430 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 73.430 | streams | measurement ended; captures wait for final replies |
| 73.952 | stopped | captures and streams stopped |
| 73.979 | access-switch log | script,info networka primary-power-loss end |
| 74.021 | switch1 log | script,info networka primary-power-loss end |
| 74.062 | switch2 log | script,info networka primary-power-loss end |
| 74.070 | switch log | marker 'networka primary-power-loss end' written on access-switch, switch1, switch2 |
