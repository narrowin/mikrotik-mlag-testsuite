# FAIL — cable-packet-loss-towards-host

Drop every frame that switch2 sends towards host1 on the cable to host1:eth2 while carrier stays up. Measure failover and rejoin with the reverse impairment of cable-packet-loss.

- Step Cable loses frames towards host1 is fail.
- Step Cable impairment cleared is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host1:bond0 → host2:bond0 | 4 s | 168 at one ping every 100 ms | at least 17.366 s | fail |
| Cable loses frames towards host1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable impairment cleared | host1:bond0 → host2:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 59 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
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
- switch1:eth1 · 268 frames (134 from 52:54:00:09:3c:01, 134 from 52:54:00:26:96:01), most in 10 s: 54, from 1.45837 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 268 frames (134 from 52:54:00:09:3c:01, 134 from 52:54:00:26:96:01), most in 10 s: 54, from 1.45838 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 55 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 55 samples, 0 unreachable, longest interval 1.00029 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.126 | 3.874 | 123 | 91 |
| switch1 | ether2 | -0.126 | 3.874 | 26 | 22 |
| switch1 | ether3 | -0.126 | 3.874 | 53 | 47 |
| switch1 | ether4 | -0.126 | 3.874 | 54 | 46 |
| switch1 | ether5 | -0.126 | 3.874 | 92 | 85 |
| switch1 | bridge | -0.126 | 3.874 | 0 | 3 |
| switch1 | host1 | -0.126 | 3.874 | 53 | 47 |
| switch1 | host2 | -0.126 | 3.874 | 54 | 46 |
| switch1 | host3 | -0.126 | 3.874 | 92 | 85 |
| switch1 | lo | -0.126 | 3.874 | 1 | 1 |
| switch1 | mgmt | -0.126 | 3.874 | 125 | 90 |
| switch2 | ether1 | -0.126 | 3.874 | 127 | 94 |
| switch2 | ether2 | -0.126 | 3.874 | 20 | 24 |
| switch2 | ether3 | -0.126 | 3.874 | 51 | 43 |
| switch2 | ether4 | -0.126 | 3.874 | 87 | 84 |
| switch2 | ether5 | -0.126 | 3.874 | 50 | 44 |
| switch2 | bridge | -0.126 | 3.874 | 0 | 3 |
| switch2 | host1 | -0.126 | 3.874 | 51 | 43 |
| switch2 | host2 | -0.126 | 3.874 | 87 | 84 |
| switch2 | host3 | -0.126 | 3.874 | 50 | 44 |
| switch2 | lo | -0.126 | 3.874 | 1 | 1 |
| switch2 | mgmt | -0.126 | 3.874 | 129 | 93 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.874 | 7.874 | 37 | 26 |
| switch1 | ether2 | 3.874 | 7.874 | 11 | 10 |
| switch1 | ether3 | 3.874 | 7.874 | 44 | 43 |
| switch1 | ether4 | 3.874 | 7.874 | 43 | 44 |
| switch1 | ether5 | 3.874 | 7.874 | 83 | 82 |
| switch1 | host1 | 3.874 | 7.874 | 44 | 43 |
| switch1 | host2 | 3.874 | 7.874 | 43 | 44 |
| switch1 | host3 | 3.874 | 7.874 | 83 | 82 |
| switch1 | mgmt | 3.874 | 7.874 | 37 | 26 |
| switch2 | ether1 | 3.874 | 7.874 | 35 | 25 |
| switch2 | ether2 | 3.874 | 7.874 | 10 | 11 |
| switch2 | ether3 | 3.874 | 7.874 | 43 | 43 |
| switch2 | ether4 | 3.874 | 7.874 | 82 | 82 |
| switch2 | ether5 | 3.874 | 7.874 | 43 | 43 |
| switch2 | host1 | 3.874 | 7.874 | 43 | 43 |
| switch2 | host2 | 3.874 | 7.874 | 82 | 82 |
| switch2 | host3 | 3.874 | 7.874 | 43 | 43 |
| switch2 | mgmt | 3.874 | 7.874 | 35 | 25 |

**Cable loses frames towards host1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.874 | 32.874 | 228 | 164 |
| switch1 | ether2 | 7.874 | 32.874 | 76 | 66 |
| switch1 | ether3 | 7.874 | 32.874 | 273 | 424 |
| switch1 | ether4 | 7.874 | 32.874 | 430 | 267 |
| switch1 | ether5 | 7.874 | 32.874 | 522 | 510 |
| switch1 | bridge | 7.874 | 32.874 | 0 | 3 |
| switch1 | host1 | 7.874 | 32.874 | 273 | 424 |
| switch1 | host2 | 7.874 | 32.874 | 430 | 267 |
| switch1 | host3 | 7.874 | 32.874 | 522 | 510 |
| switch1 | lo | 7.874 | 32.874 | 1 | 1 |
| switch1 | mgmt | 7.874 | 32.874 | 230 | 165 |
| switch2 | ether1 | 7.874 | 32.874 | 227 | 168 |
| switch2 | ether2 | 7.874 | 32.874 | 66 | 76 |
| switch2 | ether3 | 7.874 | 32.874 | 139 | 31 |
| switch2 | ether4 | 7.874 | 32.874 | 294 | 448 |
| switch2 | ether5 | 7.874 | 32.874 | 271 | 265 |
| switch2 | bridge | 7.874 | 32.874 | 0 | 3 |
| switch2 | host1 | 7.874 | 32.874 | 139 | 31 |
| switch2 | host2 | 7.874 | 32.874 | 294 | 448 |
| switch2 | host3 | 7.874 | 32.874 | 271 | 265 |
| switch2 | lo | 7.874 | 32.874 | 1 | 1 |
| switch2 | mgmt | 7.874 | 32.874 | 229 | 169 |

**Cable impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 32.874 | 49.874 | 186 | 134 |
| switch1 | ether2 | 32.874 | 49.874 | 53 | 40 |
| switch1 | ether3 | 32.874 | 49.874 | 180 | 194 |
| switch1 | ether4 | 32.874 | 49.874 | 193 | 181 |
| switch1 | ether5 | 32.874 | 49.874 | 358 | 346 |
| switch1 | host1 | 32.874 | 49.874 | 180 | 194 |
| switch1 | host2 | 32.874 | 49.874 | 193 | 181 |
| switch1 | host3 | 32.874 | 49.874 | 358 | 346 |
| switch1 | mgmt | 32.874 | 49.874 | 186 | 134 |
| switch2 | ether1 | 32.874 | 49.874 | 183 | 132 |
| switch2 | ether2 | 32.874 | 49.874 | 40 | 53 |
| switch2 | ether3 | 32.874 | 49.874 | 70 | 57 |
| switch2 | ether4 | 32.874 | 49.874 | 231 | 245 |
| switch2 | ether5 | 32.874 | 49.874 | 180 | 181 |
| switch2 | host1 | 32.874 | 49.874 | 70 | 57 |
| switch2 | host2 | 32.874 | 49.874 | 231 | 245 |
| switch2 | host3 | 32.874 | 49.874 | 180 | 181 |
| switch2 | mgmt | 32.874 | 49.874 | 183 | 132 |

**Host bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 49.874 | 53.874 | 35 | 23 |
| switch1 | ether2 | 49.874 | 53.874 | 10 | 10 |
| switch1 | ether3 | 49.874 | 53.874 | 43 | 43 |
| switch1 | ether4 | 49.874 | 53.874 | 43 | 43 |
| switch1 | ether5 | 49.874 | 53.874 | 82 | 82 |
| switch1 | host1 | 49.874 | 53.874 | 43 | 43 |
| switch1 | host2 | 49.874 | 53.874 | 43 | 43 |
| switch1 | host3 | 49.874 | 53.874 | 82 | 82 |
| switch1 | mgmt | 49.874 | 53.874 | 35 | 23 |
| switch2 | ether1 | 49.874 | 53.875 | 36 | 26 |
| switch2 | ether2 | 49.874 | 53.875 | 10 | 10 |
| switch2 | ether3 | 49.874 | 53.875 | 44 | 44 |
| switch2 | ether4 | 49.874 | 53.875 | 83 | 83 |
| switch2 | ether5 | 49.874 | 53.875 | 43 | 43 |
| switch2 | host1 | 49.874 | 53.875 | 44 | 44 |
| switch2 | host2 | 49.874 | 53.875 | 83 | 83 |
| switch2 | host3 | 49.874 | 53.875 | 43 | 43 |
| switch2 | mgmt | 49.874 | 53.875 | 36 | 26 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 55 samples, 0 unreachable, longest interval 1.00225 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.875 | 45 | 48 |
| host1 | eth2 | -0.125 | 3.875 | 42 | 49 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.875 | 7.875 | 44 | 45 |
| host1 | eth2 | 3.875 | 7.875 | 44 | 44 |

**Cable loses frames towards host1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.875 | 32.880 | 424 | 272 |
| host1 | eth2 | 7.875 | 32.880 | 30 | 2 |

**Cable impairment cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 32.880 | 49.882 | 195 | 181 |
| host1 | eth2 | 32.880 | 49.882 | 58 | 70 |

**Host bond recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 49.882 | 53.882 | 41 | 42 |
| host1 | eth2 | 49.882 | 53.882 | 43 | 43 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch2 -0.388662 to 56.1525 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch1 -0.423002 to 56.1153 s, switch2 -0.388662 to 56.1525 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.988 | test | cable-packet-loss-towards-host started in lab small-mlag |
| -0.452 | state | lab state before the test, try 1: pass |
| -0.423 | switch1 log | script,info networka cable-packet-loss-towards-host start |
| -0.389 | switch2 log | script,info networka cable-packet-loss-towards-host start |
| -0.386 | switch log | marker 'networka cable-packet-loss-towards-host start' written on switch1, switch2 |
| -0.127 | state | check before the steps: pass |
| -0.127 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.127 | state | Both switches run with spanning tree off. pass |
| -0.127 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.126 | state | watching MLAG state on switch1, switch2 |
| -0.126 | state | watching host bonds on host1 |
| -0.126 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.126 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.125 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:09:3c:02 |
| -0.125 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:09:3c:02 |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at host2:eth2 |
| -0.064 | capture | started at host2:via-switch1 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at host3:eth1 |
| -0.064 | capture | started at host3:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch1:eth2 |
| -0.064 | capture | started at switch2:eth1 |
| -0.064 | capture | started at switch2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.080 | quiet window | clean |
| 4.080 | step | Baseline |
| 8.136 | state | Baseline pass |
| 8.136 | step | Cable loses frames towards host1 |
| 8.178 | fault | applying the rule for host1:eth2 on switch2:eth2 |
| 8.188 | fault | read back the rule for host1:eth2 |
| 8.212 | host1-to-host2 | 168 pings lost at one ping every 100 ms, traffic stopped for 17.366 to 37.096 s, reply absent at source; lost requests seen at host1:eth1 146 of 168, host1:eth2 22 of 168, host2:eth1 146 of 168, host2:eth2 22 of 168, host3:eth1 0 of 168, host3:eth2 0 of 168, switch1:eth2 146 of 168, switch2:eth2 22 of 168; lost replies seen at host1:eth1 0 of 168, host1:eth2 0 of 168, host2:eth1 0 of 168, host2:eth2 168 of 168, host3:eth1 0 of 168, host3:eth2 0 of 168, switch1:eth2 0 of 168, switch2:eth2 0 of 168 |
| 10.876 | host1 eth2 | eligible yes → no; between 9.875 and 10.940 s |
| 13.878 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:09:3c:02 → 00:00:00:00:00:00; between 12.878 and 13.943 s |
| 33.367 | state | Cable loses frames towards host1 pass |
| 33.367 | step | Cable impairment cleared |
| 33.377 | fault | removed the rule for host1:eth2, 137 packets dropped |
| 45.708 | recovery | full lab state after clearing the rule is pass |
| 45.882 | host1 eth2 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:09:3c:02; between 44.881 and 45.936 s |
| 50.708 | step | Host bond recovery |
| 54.708 | state | MLAG-state sampling stopped |
| 54.708 | state | host-bond sampling stopped |
| 54.709 | steps | last step ended |
| 55.581 | state | check after the steps: pass |
| 55.581 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 55.581 | state | Both switches run with spanning tree off. pass |
| 55.581 | state | Both cables of every host are eligible in its LACP bond. pass |
| 55.581 | streams | measurement ended; captures wait for final replies |
| 56.094 | stopped | captures and streams stopped |
| 56.115 | switch1 log | script,info networka cable-packet-loss-towards-host end |
| 56.153 | switch2 log | script,info networka cable-packet-loss-towards-host end |
| 56.162 | switch log | marker 'networka cable-packet-loss-towards-host end' written on switch1, switch2 |
