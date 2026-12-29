# FAIL — cable-packet-loss-towards-host

Drop every frame that switch2 sends towards host1 on the cable to host1:eth2 while carrier stays up. Measure failover and rejoin with the reverse impairment of cable-packet-loss.

- Step Cable loses frames towards host1 is fail.
- Step Cable impairment cleared is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host1:bond0 → host2:bond0 | 4 s | 360 at one ping every 100 ms | 37.336 to 37.544 s | fail |
| Cable loses frames towards host1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable impairment cleared | host1:bond0 → host2:bond0 | 4 s | 360 at one ping every 100 ms | 37.336 to 37.544 s | fail |
| Cable impairment cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable impairment cleared | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable impairment cleared | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host bond recovery | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host bond recovery | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host bond recovery | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Baseline state** · pass
- The cable between switch2 and host1 has carrier at both ends. · pass

**Cable loses frames towards host1 state** · pass
- The cable between switch2 and host1 has carrier at both ends. · pass
- The MLAG pair remains connected and host1's surviving bond member is eligible. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host3:eth2 · 39 of 39 delivered pings.
- host1-to-host3 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host3 requests at switch1:eth2 · 39 of 39 delivered pings.
- host1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at switch1:eth2 · 39 of 39 delivered pings.
- host1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.

## Path check · Host bond recovery

**pass**
- host1-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 requests at host3:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host2:eth2 · 39 of 39 delivered pings.
- host2-to-host3 replies at host3:eth2 · 39 of 39 delivered pings.
- host1-to-host3 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host3 requests at switch1:eth2 · 39 of 39 delivered pings.
- host1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host3 replies at switch1:eth2 · 39 of 39 delivered pings.
- host1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 requests at host3:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-via-switch1-to-host3 replies at host3:eth1 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 258 frames (129 from 52:54:00:48:49:01, 129 from 52:54:00:5e:b3:01), most in 10 s: 50, from 27.1428 s (Cable loses frames towards host1), most in 1 s: 10 · pass.
- switch2:eth1 · 258 frames (129 from 52:54:00:48:49:01, 129 from 52:54:00:5e:b3:01), most in 10 s: 50, from 27.1428 s (Cable loses frames towards host1), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 56 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 56 samples, 0 unreachable, longest interval 1.00069 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.133 | 3.867 | 141 | 101 |
| switch1 | ether2 | -0.133 | 3.867 | 21 | 18 |
| switch1 | ether3 | -0.133 | 3.867 | 53 | 46 |
| switch1 | ether4 | -0.133 | 3.867 | 53 | 46 |
| switch1 | ether5 | -0.133 | 3.867 | 91 | 85 |
| switch1 | bridge | -0.133 | 3.867 | 0 | 3 |
| switch1 | host1 | -0.133 | 3.867 | 53 | 46 |
| switch1 | host2 | -0.133 | 3.867 | 53 | 46 |
| switch1 | host3 | -0.133 | 3.867 | 91 | 85 |
| switch1 | lo | -0.133 | 3.867 | 1 | 1 |
| switch1 | mgmt | -0.133 | 3.867 | 143 | 100 |
| switch2 | ether1 | -0.132 | 3.869 | 141 | 99 |
| switch2 | ether2 | -0.132 | 3.869 | 18 | 21 |
| switch2 | ether3 | -0.132 | 3.869 | 51 | 44 |
| switch2 | ether4 | -0.132 | 3.869 | 88 | 84 |
| switch2 | ether5 | -0.132 | 3.869 | 51 | 45 |
| switch2 | bridge | -0.132 | 3.869 | 0 | 3 |
| switch2 | host1 | -0.132 | 3.869 | 51 | 44 |
| switch2 | host2 | -0.132 | 3.869 | 88 | 84 |
| switch2 | host3 | -0.132 | 3.869 | 51 | 45 |
| switch2 | lo | -0.132 | 3.869 | 1 | 1 |
| switch2 | mgmt | -0.132 | 3.869 | 143 | 98 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.867 | 7.867 | 38 | 28 |
| switch1 | ether2 | 3.867 | 7.867 | 11 | 10 |
| switch1 | ether3 | 3.867 | 7.867 | 43 | 42 |
| switch1 | ether4 | 3.867 | 7.867 | 42 | 43 |
| switch1 | ether5 | 3.867 | 7.867 | 82 | 81 |
| switch1 | host1 | 3.867 | 7.867 | 43 | 42 |
| switch1 | host2 | 3.867 | 7.867 | 42 | 43 |
| switch1 | host3 | 3.867 | 7.867 | 82 | 81 |
| switch1 | mgmt | 3.867 | 7.867 | 38 | 28 |
| switch2 | ether1 | 3.869 | 7.868 | 38 | 27 |
| switch2 | ether2 | 3.869 | 7.868 | 10 | 11 |
| switch2 | ether3 | 3.869 | 7.868 | 41 | 41 |
| switch2 | ether4 | 3.869 | 7.868 | 80 | 80 |
| switch2 | ether5 | 3.869 | 7.868 | 42 | 42 |
| switch2 | host1 | 3.869 | 7.868 | 41 | 41 |
| switch2 | host2 | 3.869 | 7.868 | 80 | 80 |
| switch2 | host3 | 3.869 | 7.868 | 42 | 42 |
| switch2 | mgmt | 3.869 | 7.868 | 38 | 27 |

**Cable loses frames towards host1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.867 | 32.867 | 228 | 166 |
| switch1 | ether2 | 7.867 | 32.867 | 66 | 63 |
| switch1 | ether3 | 7.867 | 32.867 | 273 | 478 |
| switch1 | ether4 | 7.867 | 32.867 | 483 | 266 |
| switch1 | ether5 | 7.867 | 32.867 | 514 | 509 |
| switch1 | bridge | 7.867 | 32.867 | 0 | 3 |
| switch1 | host1 | 7.867 | 32.867 | 273 | 478 |
| switch1 | host2 | 7.867 | 32.867 | 483 | 266 |
| switch1 | host3 | 7.867 | 32.867 | 514 | 509 |
| switch1 | lo | 7.867 | 32.867 | 1 | 1 |
| switch1 | mgmt | 7.867 | 32.867 | 230 | 167 |
| switch2 | ether1 | 7.868 | 32.868 | 234 | 174 |
| switch2 | ether2 | 7.868 | 32.868 | 63 | 66 |
| switch2 | ether3 | 7.868 | 32.868 | 201 | 38 |
| switch2 | ether4 | 7.868 | 32.868 | 300 | 508 |
| switch2 | ether5 | 7.868 | 32.868 | 271 | 265 |
| switch2 | bridge | 7.868 | 32.868 | 0 | 3 |
| switch2 | host1 | 7.868 | 32.868 | 201 | 38 |
| switch2 | host2 | 7.868 | 32.868 | 300 | 508 |
| switch2 | host3 | 7.868 | 32.868 | 271 | 265 |
| switch2 | lo | 7.868 | 32.868 | 1 | 1 |
| switch2 | mgmt | 7.868 | 32.868 | 236 | 175 |

**Cable impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 32.867 | 50.867 | 192 | 146 |
| switch1 | ether2 | 32.867 | 50.867 | 40 | 40 |
| switch1 | ether3 | 32.867 | 50.867 | 189 | 314 |
| switch1 | ether4 | 32.867 | 50.867 | 312 | 191 |
| switch1 | ether5 | 32.867 | 50.867 | 362 | 364 |
| switch1 | host1 | 32.867 | 50.867 | 189 | 314 |
| switch1 | host2 | 32.867 | 50.867 | 312 | 191 |
| switch1 | host3 | 32.867 | 50.867 | 362 | 364 |
| switch1 | mgmt | 32.867 | 50.867 | 192 | 146 |
| switch2 | ether1 | 32.868 | 50.868 | 188 | 143 |
| switch2 | ether2 | 32.868 | 50.868 | 40 | 40 |
| switch2 | ether3 | 32.868 | 50.868 | 179 | 56 |
| switch2 | ether4 | 32.868 | 50.868 | 240 | 365 |
| switch2 | ether5 | 32.868 | 50.868 | 190 | 192 |
| switch2 | host1 | 32.868 | 50.868 | 179 | 56 |
| switch2 | host2 | 32.868 | 50.868 | 240 | 365 |
| switch2 | host3 | 32.868 | 50.868 | 190 | 192 |
| switch2 | mgmt | 32.868 | 50.868 | 188 | 143 |

**Host bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 50.867 | 54.867 | 35 | 26 |
| switch1 | ether2 | 50.867 | 54.867 | 10 | 10 |
| switch1 | ether3 | 50.867 | 54.867 | 42 | 42 |
| switch1 | ether4 | 50.867 | 54.867 | 43 | 43 |
| switch1 | ether5 | 50.867 | 54.867 | 81 | 81 |
| switch1 | host1 | 50.867 | 54.867 | 42 | 42 |
| switch1 | host2 | 50.867 | 54.867 | 43 | 43 |
| switch1 | host3 | 50.867 | 54.867 | 81 | 81 |
| switch1 | mgmt | 50.867 | 54.867 | 35 | 26 |
| switch2 | ether1 | 50.868 | 54.868 | 35 | 27 |
| switch2 | ether2 | 50.868 | 54.868 | 10 | 10 |
| switch2 | ether3 | 50.868 | 54.868 | 42 | 42 |
| switch2 | ether4 | 50.868 | 54.868 | 80 | 80 |
| switch2 | ether5 | 50.868 | 54.868 | 42 | 42 |
| switch2 | host1 | 50.868 | 54.868 | 42 | 42 |
| switch2 | host2 | 50.868 | 54.868 | 80 | 80 |
| switch2 | host3 | 50.868 | 54.868 | 42 | 42 |
| switch2 | mgmt | 50.868 | 54.868 | 35 | 27 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 56 samples, 0 unreachable, longest interval 1.00101 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.133 | 3.867 | 43 | 49 |
| host1 | eth2 | -0.133 | 3.867 | 42 | 48 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.867 | 7.868 | 43 | 44 |
| host1 | eth2 | 3.867 | 7.868 | 42 | 42 |

**Cable loses frames towards host1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.868 | 32.871 | 478 | 272 |
| host1 | eth2 | 7.868 | 32.871 | 37 | 4 |

**Cable impairment cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 32.871 | 50.874 | 313 | 190 |
| host1 | eth2 | 32.871 | 50.874 | 57 | 175 |

**Host bond recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 50.874 | 54.874 | 43 | 42 |
| host1 | eth2 | 50.874 | 54.874 | 42 | 42 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch2 -0.386675 to 56.8152 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch1 -0.427463 to 56.7808 s, switch2 -0.386675 to 56.8152 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.053 | test | cable-packet-loss-towards-host started in lab small-mlag |
| -0.466 | state | lab state before the test, try 1: pass |
| -0.427 | switch1 log | script,info networka cable-packet-loss-towards-host start |
| -0.387 | switch2 log | script,info networka cable-packet-loss-towards-host start |
| -0.380 | switch log | marker 'networka cable-packet-loss-towards-host start' written on switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.134 | state | Both switches run with spanning tree off. pass |
| -0.134 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.134 | state | watching MLAG state on switch1, switch2 |
| -0.134 | state | watching host bonds on host1 |
| -0.133 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5e:b3:02 |
| -0.133 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5e:b3:02 |
| -0.132 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.067 | capture | started at host1:bond0 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:eth2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at host2:via-switch1 |
| -0.067 | capture | started at host3:bond0 |
| -0.067 | capture | started at host3:eth1 |
| -0.067 | capture | started at host3:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch1:eth2 |
| -0.067 | capture | started at switch2:eth1 |
| -0.067 | capture | started at switch2:eth2 |
| -0.013 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.009 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.006 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.122 | quiet window | clean |
| 4.122 | step | Baseline |
| 8.188 | state | Baseline pass |
| 8.188 | step | Cable loses frames towards host1 |
| 8.228 | fault | applying the rule for host1:eth2 on switch2:eth2 |
| 8.238 | fault | read back the rule for host1:eth2 |
| 8.312 | host1-to-host2 | 360 pings lost at one ping every 100 ms, traffic stopped for 37.336 to 37.544 s, reply absent at source; lost requests seen at host1:eth1 333 of 360, host1:eth2 27 of 360, host2:eth1 333 of 360, host2:eth2 27 of 360, host3:eth1 0 of 360, host3:eth2 0 of 360, switch1:eth2 333 of 360, switch2:eth2 27 of 360; lost replies seen at host1:eth1 0 of 360, host1:eth2 118 of 360, host2:eth1 0 of 360, host2:eth2 360 of 360, host3:eth1 0 of 360, host3:eth2 0 of 360, switch1:eth2 0 of 360, switch2:eth2 118 of 360 |
| 11.868 | host1 eth2 | eligible yes → no; between 10.868 and 11.923 s |
| 14.869 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:5e:b3:02 → 00:00:00:00:00:00; between 13.868 and 14.923 s |
| 33.413 | state | Cable loses frames towards host1 pass |
| 33.413 | step | Cable impairment cleared |
| 33.424 | fault | removed the rule for host1:eth2, 201 packets dropped |
| 45.874 | host1 eth2 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:5e:b3:02; between 44.873 and 45.940 s |
| 46.341 | recovery | full lab state after clearing the rule is pass |
| 46.874 | host1 eth2 | eligible no → yes; between 45.873 and 46.928 s |
| 51.341 | step | Host bond recovery |
| 55.342 | state | MLAG-state sampling stopped |
| 55.342 | state | host-bond sampling stopped |
| 55.342 | steps | last step ended |
| 56.226 | state | check after the steps: pass |
| 56.226 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 56.226 | state | Both switches run with spanning tree off. pass |
| 56.226 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.226 | streams | measurement ended; captures wait for final replies |
| 56.740 | stopped | captures and streams stopped |
| 56.781 | switch1 log | script,info networka cable-packet-loss-towards-host end |
| 56.815 | switch2 log | script,info networka cable-packet-loss-towards-host end |
| 56.816 | switch log | marker 'networka cable-packet-loss-towards-host end' written on switch1, switch2 |
