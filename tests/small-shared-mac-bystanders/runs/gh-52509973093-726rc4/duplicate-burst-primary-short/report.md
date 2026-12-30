# PASS — duplicate-burst-primary-short

Measure host4-to-host5 traffic and LACP partner system IDs while host2 briefly sends host1's MAC through the MLAG primary. Compare the peer link after the 96-datagram burst with the streams on the two independent MLAG bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG primary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host1:bond0 → host3:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Host2 sends 96 datagrams through the MLAG primary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.
- switch2:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.

## Path check · Baseline with one sender on the MLAG primary

**pass**
- host1-to-host3 requests at host1:eth1 · 96 of 96 delivered pings.
- host1-to-host3 requests at switch1:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 912 frames (456 from 52:54:00:1d:1e:01, 456 from 52:54:00:42:99:01), most in 10 s: 124, from 5.70626 s (Baseline with one sender on the MLAG primary), most in 1 s: 80 · pass.
- switch2:eth1 · 912 frames (456 from 52:54:00:1d:1e:01, 456 from 52:54:00:42:99:01), most in 10 s: 124, from 5.70627 s (Baseline with one sender on the MLAG primary), most in 1 s: 80 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 351 samples, 1 unreachable, longest interval 0.500494 s.
- switch2 · 351 samples, 0 unreachable, longest interval 0.500311 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.178 | 3.822 | 188 | 129 |
| switch1 | ether2 | -0.178 | 3.822 | 25 | 21 |
| switch1 | ether3 | -0.178 | 3.822 | 52 | 45 |
| switch1 | ether4 | -0.178 | 3.822 | 16 | 6 |
| switch1 | ether5 | -0.178 | 3.822 | 51 | 45 |
| switch1 | ether6 | -0.178 | 3.822 | 51 | 44 |
| switch1 | ether7 | -0.178 | 3.822 | 52 | 44 |
| switch1 | bridge | -0.178 | 3.822 | 0 | 3 |
| switch1 | host1 | -0.178 | 3.822 | 52 | 45 |
| switch1 | host2 | -0.178 | 3.822 | 16 | 6 |
| switch1 | host3 | -0.178 | 3.822 | 51 | 45 |
| switch1 | host4 | -0.178 | 3.822 | 51 | 44 |
| switch1 | host5 | -0.178 | 3.822 | 52 | 44 |
| switch1 | lo | -0.178 | 3.822 | 1 | 1 |
| switch1 | mgmt | -0.178 | 3.822 | 190 | 126 |
| switch2 | ether1 | -0.178 | 3.822 | 163 | 119 |
| switch2 | ether2 | -0.178 | 3.822 | 21 | 25 |
| switch2 | ether3 | -0.178 | 3.822 | 12 | 6 |
| switch2 | ether4 | -0.178 | 3.822 | 11 | 7 |
| switch2 | ether5 | -0.178 | 3.822 | 12 | 6 |
| switch2 | ether6 | -0.178 | 3.822 | 49 | 43 |
| switch2 | ether7 | -0.178 | 3.822 | 49 | 43 |
| switch2 | bridge | -0.178 | 3.822 | 0 | 3 |
| switch2 | host1 | -0.178 | 3.822 | 12 | 6 |
| switch2 | host2 | -0.178 | 3.822 | 11 | 7 |
| switch2 | host3 | -0.178 | 3.822 | 12 | 6 |
| switch2 | host4 | -0.178 | 3.822 | 49 | 43 |
| switch2 | host5 | -0.178 | 3.822 | 49 | 43 |
| switch2 | lo | -0.178 | 3.822 | 1 | 1 |
| switch2 | mgmt | -0.178 | 3.822 | 165 | 116 |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.822 | 13.822 | 176 | 119 |
| switch1 | ether2 | 3.822 | 13.822 | 28 | 25 |
| switch1 | ether3 | 3.822 | 13.822 | 109 | 108 |
| switch1 | ether4 | 3.822 | 13.822 | 13 | 10 |
| switch1 | ether5 | 3.822 | 13.822 | 109 | 108 |
| switch1 | ether6 | 3.822 | 13.822 | 108 | 107 |
| switch1 | ether7 | 3.822 | 13.822 | 108 | 106 |
| switch1 | host1 | 3.822 | 13.822 | 109 | 108 |
| switch1 | host2 | 3.822 | 13.822 | 13 | 10 |
| switch1 | host3 | 3.822 | 13.822 | 109 | 108 |
| switch1 | host4 | 3.822 | 13.822 | 108 | 107 |
| switch1 | host5 | 3.822 | 13.822 | 108 | 106 |
| switch1 | mgmt | 3.822 | 13.822 | 176 | 118 |
| switch2 | ether1 | 3.822 | 13.822 | 170 | 115 |
| switch2 | ether2 | 3.822 | 13.822 | 25 | 28 |
| switch2 | ether3 | 3.822 | 13.822 | 10 | 10 |
| switch2 | ether4 | 3.822 | 13.822 | 9 | 11 |
| switch2 | ether5 | 3.822 | 13.822 | 10 | 10 |
| switch2 | ether6 | 3.822 | 13.822 | 106 | 106 |
| switch2 | ether7 | 3.822 | 13.822 | 106 | 105 |
| switch2 | host1 | 3.822 | 13.822 | 10 | 10 |
| switch2 | host2 | 3.822 | 13.822 | 9 | 11 |
| switch2 | host3 | 3.822 | 13.822 | 10 | 10 |
| switch2 | host4 | 3.822 | 13.822 | 106 | 106 |
| switch2 | host5 | 3.822 | 13.822 | 106 | 105 |
| switch2 | mgmt | 3.822 | 13.822 | 170 | 114 |

**Host2 sends 96 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.822 | 24.822 | 194 | 134 |
| switch1 | ether2 | 13.822 | 24.822 | 65 | 63 |
| switch1 | ether3 | 13.822 | 24.822 | 119 | 116 |
| switch1 | ether4 | 13.822 | 24.822 | 13 | 106 |
| switch1 | ether5 | 13.822 | 24.822 | 214 | 117 |
| switch1 | ether6 | 13.822 | 24.822 | 118 | 117 |
| switch1 | ether7 | 13.822 | 24.822 | 118 | 118 |
| switch1 | host1 | 13.822 | 24.822 | 119 | 116 |
| switch1 | host2 | 13.822 | 24.822 | 13 | 106 |
| switch1 | host3 | 13.822 | 24.822 | 214 | 117 |
| switch1 | host4 | 13.822 | 24.822 | 118 | 117 |
| switch1 | host5 | 13.822 | 24.822 | 118 | 118 |
| switch1 | mgmt | 13.822 | 24.822 | 194 | 134 |
| switch2 | ether1 | 13.822 | 24.822 | 192 | 125 |
| switch2 | ether2 | 13.822 | 24.822 | 63 | 65 |
| switch2 | ether3 | 13.822 | 24.822 | 11 | 10 |
| switch2 | ether4 | 13.822 | 24.822 | 10 | 11 |
| switch2 | ether5 | 13.822 | 24.822 | 11 | 10 |
| switch2 | ether6 | 13.822 | 24.822 | 117 | 116 |
| switch2 | ether7 | 13.822 | 24.822 | 117 | 117 |
| switch2 | host1 | 13.822 | 24.822 | 11 | 10 |
| switch2 | host2 | 13.822 | 24.822 | 10 | 11 |
| switch2 | host3 | 13.822 | 24.822 | 11 | 10 |
| switch2 | host4 | 13.822 | 24.822 | 117 | 116 |
| switch2 | host5 | 13.822 | 24.822 | 117 | 117 |
| switch2 | mgmt | 13.822 | 24.822 | 192 | 125 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.822 | 144.822 | 2116 | 1458 |
| switch1 | ether2 | 24.822 | 144.822 | 311 | 304 |
| switch1 | ether3 | 24.822 | 144.822 | 1287 | 1271 |
| switch1 | ether4 | 24.822 | 144.822 | 137 | 115 |
| switch1 | ether5 | 24.822 | 144.822 | 1288 | 1270 |
| switch1 | ether6 | 24.822 | 144.822 | 1279 | 1261 |
| switch1 | ether7 | 24.822 | 144.822 | 1279 | 1260 |
| switch1 | bridge | 24.822 | 144.822 | 0 | 12 |
| switch1 | host1 | 24.822 | 144.822 | 1298 | 1282 |
| switch1 | host2 | 24.822 | 144.822 | 138 | 116 |
| switch1 | host3 | 24.822 | 144.822 | 1299 | 1281 |
| switch1 | host4 | 24.822 | 144.822 | 1290 | 1272 |
| switch1 | host5 | 24.822 | 144.822 | 1290 | 1271 |
| switch1 | lo | 24.822 | 144.822 | 4 | 4 |
| switch1 | mgmt | 24.822 | 144.822 | 2145 | 1478 |
| switch2 | ether1 | 24.822 | 144.822 | 2108 | 1428 |
| switch2 | ether2 | 24.822 | 144.822 | 304 | 311 |
| switch2 | ether3 | 24.822 | 144.822 | 130 | 115 |
| switch2 | ether4 | 24.822 | 144.822 | 128 | 117 |
| switch2 | ether5 | 24.822 | 144.822 | 131 | 115 |
| switch2 | ether6 | 24.822 | 144.822 | 1276 | 1260 |
| switch2 | ether7 | 24.822 | 144.822 | 1275 | 1259 |
| switch2 | bridge | 24.822 | 144.822 | 0 | 12 |
| switch2 | host1 | 24.822 | 144.822 | 131 | 116 |
| switch2 | host2 | 24.822 | 144.822 | 129 | 118 |
| switch2 | host3 | 24.822 | 144.822 | 131 | 116 |
| switch2 | host4 | 24.822 | 144.822 | 1285 | 1270 |
| switch2 | host5 | 24.822 | 144.822 | 1285 | 1269 |
| switch2 | lo | 24.822 | 144.822 | 4 | 4 |
| switch2 | mgmt | 24.822 | 144.822 | 2133 | 1446 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.822 | 174.822 | 534 | 369 |
| switch1 | ether2 | 144.822 | 174.822 | 74 | 74 |
| switch1 | ether3 | 144.822 | 174.822 | 324 | 320 |
| switch1 | ether4 | 144.822 | 174.822 | 33 | 29 |
| switch1 | ether5 | 144.822 | 174.822 | 324 | 320 |
| switch1 | ether6 | 144.822 | 174.822 | 322 | 318 |
| switch1 | ether7 | 144.822 | 174.822 | 321 | 318 |
| switch1 | bridge | 144.822 | 174.822 | 0 | 3 |
| switch1 | host1 | 144.822 | 174.822 | 324 | 319 |
| switch1 | host2 | 144.822 | 174.822 | 33 | 28 |
| switch1 | host3 | 144.822 | 174.822 | 324 | 320 |
| switch1 | host4 | 144.822 | 174.822 | 322 | 318 |
| switch1 | host5 | 144.822 | 174.822 | 321 | 318 |
| switch1 | lo | 144.822 | 174.822 | 1 | 1 |
| switch1 | mgmt | 144.822 | 174.822 | 532 | 372 |
| switch2 | ether1 | 144.822 | 174.822 | 532 | 364 |
| switch2 | ether2 | 144.822 | 174.822 | 74 | 74 |
| switch2 | ether3 | 144.822 | 174.822 | 33 | 29 |
| switch2 | ether4 | 144.822 | 174.822 | 33 | 29 |
| switch2 | ether5 | 144.822 | 174.822 | 32 | 29 |
| switch2 | ether6 | 144.822 | 174.822 | 320 | 317 |
| switch2 | ether7 | 144.822 | 174.822 | 321 | 317 |
| switch2 | bridge | 144.822 | 174.822 | 0 | 3 |
| switch2 | host1 | 144.822 | 174.822 | 32 | 28 |
| switch2 | host2 | 144.822 | 174.822 | 32 | 28 |
| switch2 | host3 | 144.822 | 174.822 | 32 | 28 |
| switch2 | host4 | 144.822 | 174.822 | 311 | 307 |
| switch2 | host5 | 144.822 | 174.822 | 311 | 307 |
| switch2 | lo | 144.822 | 174.822 | 1 | 1 |
| switch2 | mgmt | 144.822 | 174.822 | 517 | 355 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 877 samples, 0 unreachable, longest interval 0.203603 s.
- host5 · 877 samples, 0 unreachable, longest interval 0.203634 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.178 | 4.028 | 44 | 52 |
| host4 | eth2 | -0.178 | 4.028 | 44 | 48 |
| host5 | eth1 | -0.177 | 4.028 | 45 | 51 |
| host5 | eth2 | -0.177 | 4.028 | 44 | 49 |

**Baseline with one sender on the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 4.028 | 14.033 | 107 | 108 |
| host4 | eth2 | 4.028 | 14.033 | 106 | 107 |
| host5 | eth1 | 4.028 | 14.033 | 107 | 108 |
| host5 | eth2 | 4.028 | 14.033 | 106 | 106 |

**Host2 sends 96 datagrams through the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 14.033 | 25.039 | 118 | 117 |
| host4 | eth2 | 14.033 | 25.039 | 117 | 117 |
| host5 | eth1 | 14.033 | 25.039 | 117 | 118 |
| host5 | eth2 | 14.033 | 25.039 | 116 | 117 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 25.039 | 145.098 | 1271 | 1291 |
| host4 | eth2 | 25.039 | 145.098 | 1269 | 1285 |
| host5 | eth1 | 25.039 | 145.098 | 1272 | 1290 |
| host5 | eth2 | 25.039 | 145.098 | 1270 | 1285 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 145.098 | 175.117 | 318 | 321 |
| host4 | eth2 | 145.098 | 175.117 | 318 | 321 |
| host5 | eth1 | 145.098 | 175.117 | 317 | 322 |
| host5 | eth2 | 145.098 | 175.117 | 317 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.120 | test | duplicate-burst-primary-short started in lab small-shared-mac-bystanders |
| -0.496 | state | lab state before the test, try 1: pass |
| -0.469 | switch1 log | script,info networka duplicate-burst-primary-short start |
| -0.437 | switch2 log | script,info networka duplicate-burst-primary-short start |
| -0.431 | switch log | marker 'networka duplicate-burst-primary-short start' written on switch1, switch2 |
| -0.179 | state | check before the steps: pass |
| -0.179 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.179 | state | Both switches run with spanning tree off. pass |
| -0.179 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.179 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.179 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.179 | state | watching MLAG state on switch1, switch2 |
| -0.178 | state | watching host bonds on host4, host5 |
| -0.178 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.178 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.178 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1d:1e:05 |
| -0.178 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1d:1e:05 |
| -0.177 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1d:1e:06 |
| -0.177 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:1d:1e:06 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host2:shared-mac |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host4:bond0 |
| -0.062 | capture | started at host4:eth1 |
| -0.062 | capture | started at host4:eth2 |
| -0.062 | capture | started at host5:bond0 |
| -0.062 | capture | started at host5:eth1 |
| -0.062 | capture | started at host5:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch1:eth2 |
| -0.062 | capture | started at switch1:eth3 |
| -0.062 | capture | started at switch2:eth1 |
| -0.062 | capture | started at switch2:eth3 |
| -0.008 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.005 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.160 | quiet window | clean |
| 4.160 | step | Baseline with one sender on the MLAG primary |
| 14.160 | step | Host2 sends 96 datagrams through the MLAG primary |
| 25.190 | step | Only host1 sends from the shared MAC |
| 89.322 | switch1 MLAG | unreachable: the joined read returned 4 lines for 3 commands |
| 89.822 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 145.190 | step | Only host1 sends from the shared MAC, last 30 s |
| 175.191 | state | MLAG-state sampling stopped |
| 175.191 | state | host-bond sampling stopped |
| 175.191 | steps | last step ended |
| 176.056 | state | check after the steps: pass |
| 176.056 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 176.056 | state | Both switches run with spanning tree off. pass |
| 176.056 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 176.056 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 176.056 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 176.056 | streams | measurement ended; captures wait for final replies |
| 176.572 | stopped | captures and streams stopped |
| 176.606 | switch1 log | script,info networka duplicate-burst-primary-short end |
| 176.638 | switch2 log | script,info networka duplicate-burst-primary-short end |
| 176.641 | switch log | marker 'networka duplicate-burst-primary-short end' written on switch1, switch2 |
