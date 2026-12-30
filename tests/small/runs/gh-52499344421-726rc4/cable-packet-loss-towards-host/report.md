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
| Cable loses frames towards host1 | host1:bond0 → host2:bond0 | 4 s | 197 at one ping every 100 ms | at least 20.384 s | fail |
| Cable loses frames towards host1 | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loses frames towards host1 | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable impairment cleared | host1:bond0 → host2:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 57 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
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
- host1-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.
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
- switch1:eth1 · 274 frames (137 from 52:54:00:22:60:01, 137 from 52:54:00:d0:ea:01), most in 10 s: 56, from 12.8911 s (Cable loses frames towards host1), most in 1 s: 12 · pass.
- switch2:eth1 · 274 frames (137 from 52:54:00:22:60:01, 137 from 52:54:00:d0:ea:01), most in 10 s: 56, from 12.8911 s (Cable loses frames towards host1), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 56 samples, 0 unreachable, longest interval 1.00009 s.
- switch2 · 56 samples, 0 unreachable, longest interval 1.00009 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.233 | 3.767 | 148 | 105 |
| switch1 | ether2 | -0.233 | 3.767 | 21 | 17 |
| switch1 | ether3 | -0.233 | 3.767 | 50 | 45 |
| switch1 | ether4 | -0.233 | 3.767 | 51 | 44 |
| switch1 | ether5 | -0.233 | 3.767 | 88 | 82 |
| switch1 | bridge | -0.233 | 3.767 | 0 | 3 |
| switch1 | host1 | -0.233 | 3.767 | 50 | 45 |
| switch1 | host2 | -0.233 | 3.767 | 51 | 44 |
| switch1 | host3 | -0.233 | 3.767 | 88 | 82 |
| switch1 | lo | -0.233 | 3.767 | 1 | 1 |
| switch1 | mgmt | -0.233 | 3.767 | 150 | 104 |
| switch2 | ether1 | -0.233 | 3.767 | 149 | 100 |
| switch2 | ether2 | -0.233 | 3.767 | 17 | 21 |
| switch2 | ether3 | -0.233 | 3.767 | 49 | 42 |
| switch2 | ether4 | -0.233 | 3.767 | 84 | 82 |
| switch2 | ether5 | -0.233 | 3.767 | 48 | 43 |
| switch2 | bridge | -0.233 | 3.767 | 0 | 3 |
| switch2 | host1 | -0.233 | 3.767 | 49 | 42 |
| switch2 | host2 | -0.233 | 3.767 | 84 | 82 |
| switch2 | host3 | -0.233 | 3.767 | 48 | 43 |
| switch2 | lo | -0.233 | 3.767 | 1 | 1 |
| switch2 | mgmt | -0.233 | 3.767 | 151 | 99 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.767 | 7.767 | 38 | 28 |
| switch1 | ether2 | 3.767 | 7.767 | 9 | 9 |
| switch1 | ether3 | 3.767 | 7.767 | 44 | 43 |
| switch1 | ether4 | 3.767 | 7.767 | 44 | 43 |
| switch1 | ether5 | 3.767 | 7.767 | 82 | 83 |
| switch1 | host1 | 3.767 | 7.767 | 44 | 43 |
| switch1 | host2 | 3.767 | 7.767 | 44 | 43 |
| switch1 | host3 | 3.767 | 7.767 | 82 | 83 |
| switch1 | mgmt | 3.767 | 7.767 | 38 | 27 |
| switch2 | ether1 | 3.767 | 7.767 | 38 | 27 |
| switch2 | ether2 | 3.767 | 7.767 | 9 | 9 |
| switch2 | ether3 | 3.767 | 7.767 | 44 | 43 |
| switch2 | ether4 | 3.767 | 7.767 | 82 | 83 |
| switch2 | ether5 | 3.767 | 7.767 | 44 | 43 |
| switch2 | host1 | 3.767 | 7.767 | 44 | 43 |
| switch2 | host2 | 3.767 | 7.767 | 82 | 83 |
| switch2 | host3 | 3.767 | 7.767 | 44 | 43 |
| switch2 | mgmt | 3.767 | 7.767 | 38 | 27 |

**Cable loses frames towards host1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.767 | 32.767 | 226 | 163 |
| switch1 | ether2 | 7.767 | 32.767 | 73 | 65 |
| switch1 | ether3 | 7.767 | 32.767 | 274 | 444 |
| switch1 | ether4 | 7.767 | 32.767 | 448 | 268 |
| switch1 | ether5 | 7.767 | 32.767 | 521 | 510 |
| switch1 | bridge | 7.767 | 32.767 | 0 | 3 |
| switch1 | host1 | 7.767 | 32.767 | 274 | 444 |
| switch1 | host2 | 7.767 | 32.767 | 448 | 268 |
| switch1 | host3 | 7.767 | 32.767 | 521 | 510 |
| switch1 | lo | 7.767 | 32.767 | 1 | 1 |
| switch1 | mgmt | 7.767 | 32.767 | 228 | 165 |
| switch2 | ether1 | 7.767 | 32.767 | 227 | 171 |
| switch2 | ether2 | 7.767 | 32.767 | 65 | 73 |
| switch2 | ether3 | 7.767 | 32.767 | 167 | 41 |
| switch2 | ether4 | 7.767 | 32.767 | 304 | 476 |
| switch2 | ether5 | 7.767 | 32.767 | 271 | 266 |
| switch2 | bridge | 7.767 | 32.767 | 0 | 3 |
| switch2 | host1 | 7.767 | 32.767 | 167 | 41 |
| switch2 | host2 | 7.767 | 32.767 | 304 | 476 |
| switch2 | host3 | 7.767 | 32.767 | 271 | 266 |
| switch2 | lo | 7.767 | 32.767 | 1 | 1 |
| switch2 | mgmt | 7.767 | 32.767 | 229 | 172 |

**Cable impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 32.767 | 50.767 | 192 | 143 |
| switch1 | ether2 | 32.767 | 50.767 | 59 | 44 |
| switch1 | ether3 | 32.767 | 50.767 | 190 | 205 |
| switch1 | ether4 | 32.767 | 50.767 | 205 | 192 |
| switch1 | ether5 | 32.767 | 50.767 | 377 | 366 |
| switch1 | host1 | 32.767 | 50.767 | 190 | 205 |
| switch1 | host2 | 32.767 | 50.767 | 205 | 192 |
| switch1 | host3 | 32.767 | 50.767 | 377 | 366 |
| switch1 | mgmt | 32.767 | 50.767 | 192 | 143 |
| switch2 | ether1 | 32.767 | 50.767 | 192 | 146 |
| switch2 | ether2 | 32.767 | 50.767 | 44 | 59 |
| switch2 | ether3 | 32.767 | 50.767 | 69 | 55 |
| switch2 | ether4 | 32.767 | 50.767 | 239 | 255 |
| switch2 | ether5 | 32.767 | 50.767 | 190 | 192 |
| switch2 | host1 | 32.767 | 50.767 | 69 | 55 |
| switch2 | host2 | 32.767 | 50.767 | 239 | 255 |
| switch2 | host3 | 32.767 | 50.767 | 190 | 192 |
| switch2 | mgmt | 32.767 | 50.767 | 192 | 146 |

**Host bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 50.767 | 54.767 | 31 | 23 |
| switch1 | ether2 | 50.767 | 54.767 | 10 | 10 |
| switch1 | ether3 | 50.767 | 54.767 | 43 | 42 |
| switch1 | ether4 | 50.767 | 54.767 | 42 | 41 |
| switch1 | ether5 | 50.767 | 54.767 | 81 | 80 |
| switch1 | host1 | 50.767 | 54.767 | 43 | 42 |
| switch1 | host2 | 50.767 | 54.767 | 42 | 41 |
| switch1 | host3 | 50.767 | 54.767 | 81 | 80 |
| switch1 | mgmt | 50.767 | 54.767 | 31 | 23 |
| switch2 | ether1 | 50.767 | 54.767 | 35 | 26 |
| switch2 | ether2 | 50.767 | 54.767 | 10 | 10 |
| switch2 | ether3 | 50.767 | 54.767 | 44 | 44 |
| switch2 | ether4 | 50.767 | 54.767 | 82 | 81 |
| switch2 | ether5 | 50.767 | 54.767 | 42 | 41 |
| switch2 | host1 | 50.767 | 54.767 | 44 | 44 |
| switch2 | host2 | 50.767 | 54.767 | 82 | 81 |
| switch2 | host3 | 50.767 | 54.767 | 42 | 41 |
| switch2 | mgmt | 50.767 | 54.767 | 35 | 26 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 56 samples, 0 unreachable, longest interval 1.00034 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.232 | 3.768 | 42 | 49 |
| host1 | eth2 | -0.232 | 3.768 | 40 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.768 | 7.769 | 44 | 44 |
| host1 | eth2 | 3.768 | 7.769 | 44 | 45 |

**Cable loses frames towards host1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.769 | 32.771 | 443 | 273 |
| host1 | eth2 | 7.769 | 32.771 | 40 | 5 |

**Cable impairment cleared**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 32.771 | 50.773 | 205 | 190 |
| host1 | eth2 | 32.771 | 50.773 | 56 | 69 |

**Host bond recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 50.773 | 54.774 | 43 | 44 |
| host1 | eth2 | 50.773 | 54.774 | 43 | 43 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch2 -0.480479 to 57.0052 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch1 -0.514926 to 56.9655 s, switch2 -0.480479 to 57.0052 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.132 | test | cable-packet-loss-towards-host started in lab small-mlag |
| -0.537 | state | lab state before the test, try 1: pass |
| -0.515 | switch1 log | script,info networka cable-packet-loss-towards-host start |
| -0.480 | switch2 log | script,info networka cable-packet-loss-towards-host start |
| -0.480 | switch log | marker 'networka cable-packet-loss-towards-host start' written on switch1, switch2 |
| -0.234 | state | check before the steps: pass |
| -0.234 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.234 | state | Both switches run with spanning tree off. pass |
| -0.234 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.234 | state | watching MLAG state on switch1, switch2 |
| -0.234 | state | watching host bonds on host1 |
| -0.233 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.233 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.232 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d0:ea:02 |
| -0.232 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:d0:ea:02 |
| -0.117 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:eth2 |
| -0.116 | capture | started at host2:bond0 |
| -0.116 | capture | started at host3:eth1 |
| -0.116 | capture | started at host3:eth2 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at host2:via-switch1 |
| -0.066 | capture | started at host3:bond0 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch1:eth2 |
| -0.065 | capture | started at switch2:eth1 |
| -0.065 | capture | started at switch2:eth2 |
| -0.012 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.009 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.088 | quiet window | clean |
| 4.088 | step | Baseline |
| 8.144 | state | Baseline pass |
| 8.144 | step | Cable loses frames towards host1 |
| 8.210 | fault | applying the rule for host1:eth2 on switch2:eth2 |
| 8.221 | fault | read back the rule for host1:eth2 |
| 8.315 | host1-to-host2 | 197 pings lost at one ping every 100 ms, traffic stopped for 20.384 to 38.081 s, reply absent at source; lost requests seen at host1:eth1 168 of 197, host1:eth2 29 of 197, host2:eth1 168 of 197, host2:eth2 29 of 197, host3:eth1 0 of 197, host3:eth2 0 of 197, switch1:eth2 168 of 197, switch2:eth2 29 of 197; lost replies seen at host1:eth1 0 of 197, host1:eth2 0 of 197, host2:eth1 0 of 197, host2:eth2 197 of 197, host3:eth1 0 of 197, host3:eth2 0 of 197, switch1:eth2 0 of 197, switch2:eth2 0 of 197 |
| 11.769 | host1 eth2 | eligible yes → no; between 10.769 and 11.823 s |
| 14.769 | host1 eth2 | aggregator 1 → 2, partner system 52:54:00:d0:ea:02 → 00:00:00:00:00:00; between 13.769 and 14.816 s |
| 33.406 | state | Cable loses frames towards host1 pass |
| 33.406 | step | Cable impairment cleared |
| 33.416 | fault | removed the rule for host1:eth2, 162 packets dropped |
| 45.773 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:d0:ea:02; between 44.772 and 45.827 s |
| 46.555 | recovery | full lab state after clearing the rule is pass |
| 46.773 | host1 eth2 | aggregator 2 → 1, eligible no → yes; between 45.772 and 46.827 s |
| 51.555 | step | Host bond recovery |
| 55.555 | state | MLAG-state sampling stopped |
| 55.555 | state | host-bond sampling stopped |
| 55.556 | steps | last step ended |
| 56.428 | state | check after the steps: pass |
| 56.428 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 56.428 | state | Both switches run with spanning tree off. pass |
| 56.428 | state | Both cables of every host are eligible in its LACP bond. pass |
| 56.428 | streams | measurement ended; captures wait for final replies |
| 56.941 | stopped | captures and streams stopped |
| 56.966 | switch1 log | script,info networka cable-packet-loss-towards-host end |
| 57.005 | switch2 log | script,info networka cable-packet-loss-towards-host end |
| 57.011 | switch log | marker 'networka cable-packet-loss-towards-host end' written on switch1, switch2 |
