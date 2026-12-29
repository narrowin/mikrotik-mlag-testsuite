# FAIL — duplicate-burst-primary-short

Measure host4-to-host5 traffic and LACP partner system IDs while host2 briefly sends host1's MAC through the MLAG primary. Compare the peer link after the 96-datagram burst with the streams on the two independent MLAG bonds.

- Step Only host1 sends from the shared MAC is fail.
- Step Only host1 sends from the shared MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 14575 frames in 10 s, above the limit of 300, switch2:eth1: 14575 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG primary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host1:bond0 → host3:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host1:bond0 → host3:bond0 | 0 s | 11 at one ping every 100 ms | 0 to 0.209009 s | fail |
| Only host1 sends from the shared MAC, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, last 30 s | host1:bond0 → host3:bond0 | 0 s | 3 at one ping every 100 ms | 0 to 0.208995 s | fail |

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

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 150570 frames (74877 from 52:54:00:28:37:01, 75693 from 52:54:00:8f:6c:01), most in 10 s: 14575, from 14.6673 s (Host2 sends 96 datagrams through the MLAG primary), most in 1 s: 5351 · fail: 14575 frames in 10 s, above the limit of 300.
- switch2:eth1 · 150570 frames (74877 from 52:54:00:28:37:01, 75693 from 52:54:00:8f:6c:01), most in 10 s: 14575, from 14.6673 s (Host2 sends 96 datagrams through the MLAG primary), most in 1 s: 5351 · fail: 14575 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 351 samples, 0 unreachable, longest interval 0.500422 s.
- switch2 · 351 samples, 0 unreachable, longest interval 0.500189 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.222 | 3.778 | 183 | 128 |
| switch1 | ether2 | -0.222 | 3.778 | 13 | 9 |
| switch1 | ether3 | -0.222 | 3.778 | 36 | 35 |
| switch1 | ether4 | -0.222 | 3.778 | 8 | 4 |
| switch1 | ether5 | -0.222 | 3.778 | 36 | 35 |
| switch1 | ether6 | -0.222 | 3.778 | 36 | 34 |
| switch1 | ether7 | -0.222 | 3.778 | 36 | 34 |
| switch1 | host1 | -0.222 | 3.778 | 36 | 35 |
| switch1 | host2 | -0.222 | 3.778 | 8 | 4 |
| switch1 | host3 | -0.222 | 3.778 | 36 | 35 |
| switch1 | host4 | -0.222 | 3.778 | 36 | 34 |
| switch1 | host5 | -0.222 | 3.778 | 36 | 34 |
| switch1 | mgmt | -0.222 | 3.778 | 183 | 123 |
| switch2 | ether1 | -0.222 | 3.778 | 155 | 109 |
| switch2 | ether2 | -0.222 | 3.778 | 17 | 21 |
| switch2 | ether3 | -0.222 | 3.778 | 10 | 5 |
| switch2 | ether4 | -0.222 | 3.778 | 9 | 6 |
| switch2 | ether5 | -0.222 | 3.778 | 10 | 5 |
| switch2 | ether6 | -0.222 | 3.778 | 47 | 42 |
| switch2 | ether7 | -0.222 | 3.778 | 47 | 42 |
| switch2 | bridge | -0.222 | 3.778 | 0 | 3 |
| switch2 | host1 | -0.222 | 3.778 | 10 | 5 |
| switch2 | host2 | -0.222 | 3.778 | 9 | 6 |
| switch2 | host3 | -0.222 | 3.778 | 10 | 5 |
| switch2 | host4 | -0.222 | 3.778 | 47 | 42 |
| switch2 | host5 | -0.222 | 3.778 | 47 | 42 |
| switch2 | lo | -0.222 | 3.778 | 1 | 1 |
| switch2 | mgmt | -0.222 | 3.778 | 157 | 111 |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.778 | 13.778 | 173 | 123 |
| switch1 | ether2 | 3.778 | 13.778 | 32 | 29 |
| switch1 | ether3 | 3.778 | 13.778 | 114 | 108 |
| switch1 | ether4 | 3.778 | 13.778 | 18 | 10 |
| switch1 | ether5 | 3.778 | 13.778 | 114 | 108 |
| switch1 | ether6 | 3.778 | 13.778 | 113 | 107 |
| switch1 | ether7 | 3.778 | 13.778 | 113 | 107 |
| switch1 | bridge | 3.778 | 13.778 | 0 | 3 |
| switch1 | host1 | 3.778 | 13.778 | 114 | 108 |
| switch1 | host2 | 3.778 | 13.778 | 18 | 10 |
| switch1 | host3 | 3.778 | 13.778 | 114 | 108 |
| switch1 | host4 | 3.778 | 13.778 | 113 | 107 |
| switch1 | host5 | 3.778 | 13.778 | 113 | 107 |
| switch1 | lo | 3.778 | 13.778 | 1 | 1 |
| switch1 | mgmt | 3.778 | 13.778 | 175 | 125 |
| switch2 | ether1 | 3.778 | 13.778 | 170 | 125 |
| switch2 | ether2 | 3.778 | 13.778 | 25 | 28 |
| switch2 | ether3 | 3.778 | 13.778 | 10 | 10 |
| switch2 | ether4 | 3.778 | 13.778 | 9 | 11 |
| switch2 | ether5 | 3.778 | 13.778 | 10 | 10 |
| switch2 | ether6 | 3.778 | 13.778 | 106 | 105 |
| switch2 | ether7 | 3.778 | 13.778 | 106 | 106 |
| switch2 | host1 | 3.778 | 13.778 | 10 | 10 |
| switch2 | host2 | 3.778 | 13.778 | 9 | 11 |
| switch2 | host3 | 3.778 | 13.778 | 10 | 10 |
| switch2 | host4 | 3.778 | 13.778 | 106 | 105 |
| switch2 | host5 | 3.778 | 13.778 | 106 | 106 |
| switch2 | mgmt | 3.778 | 13.778 | 170 | 124 |

**Host2 sends 96 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.778 | 24.778 | 179 | 137 |
| switch1 | ether2 | 13.778 | 24.778 | 6985 | 6983 |
| switch1 | ether3 | 13.778 | 24.778 | 116 | 117 |
| switch1 | ether4 | 13.778 | 24.778 | 15 | 106 |
| switch1 | ether5 | 13.778 | 24.778 | 215 | 116 |
| switch1 | ether6 | 13.778 | 24.778 | 118 | 116 |
| switch1 | ether7 | 13.778 | 24.778 | 118 | 117 |
| switch1 | host1 | 13.778 | 24.778 | 116 | 117 |
| switch1 | host2 | 13.778 | 24.778 | 15 | 106 |
| switch1 | host3 | 13.778 | 24.778 | 215 | 116 |
| switch1 | host4 | 13.778 | 24.778 | 118 | 116 |
| switch1 | host5 | 13.778 | 24.778 | 118 | 117 |
| switch1 | mgmt | 13.778 | 24.778 | 179 | 136 |
| switch2 | ether1 | 13.778 | 24.778 | 172 | 131 |
| switch2 | ether2 | 13.778 | 24.778 | 7373 | 7369 |
| switch2 | ether3 | 13.778 | 24.778 | 12 | 11 |
| switch2 | ether4 | 13.778 | 24.778 | 11 | 13 |
| switch2 | ether5 | 13.778 | 24.778 | 11 | 10 |
| switch2 | ether6 | 13.778 | 24.778 | 117 | 117 |
| switch2 | ether7 | 13.778 | 24.778 | 117 | 116 |
| switch2 | host1 | 13.778 | 24.778 | 12 | 11 |
| switch2 | host2 | 13.778 | 24.778 | 11 | 13 |
| switch2 | host3 | 13.778 | 24.778 | 11 | 10 |
| switch2 | host4 | 13.778 | 24.778 | 117 | 117 |
| switch2 | host5 | 13.778 | 24.778 | 117 | 116 |
| switch2 | mgmt | 13.778 | 24.778 | 172 | 131 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.778 | 144.778 | 1749 | 1459 |
| switch1 | ether2 | 24.778 | 144.778 | 55567 | 55589 |
| switch1 | ether3 | 24.778 | 144.778 | 1274 | 1279 |
| switch1 | ether4 | 24.778 | 144.778 | 165 | 116 |
| switch1 | ether5 | 24.778 | 144.778 | 1296 | 1283 |
| switch1 | ether6 | 24.778 | 144.778 | 1291 | 1273 |
| switch1 | ether7 | 24.778 | 144.778 | 1291 | 1272 |
| switch1 | bridge | 24.778 | 144.778 | 0 | 12 |
| switch1 | host1 | 24.778 | 144.778 | 1274 | 1279 |
| switch1 | host2 | 24.778 | 144.778 | 165 | 116 |
| switch1 | host3 | 24.778 | 144.778 | 1296 | 1283 |
| switch1 | host4 | 24.778 | 144.778 | 1291 | 1273 |
| switch1 | host5 | 24.778 | 144.778 | 1291 | 1272 |
| switch1 | lo | 24.778 | 144.778 | 4 | 4 |
| switch1 | mgmt | 24.778 | 144.778 | 1757 | 1466 |
| switch2 | ether1 | 24.778 | 144.778 | 1817 | 1444 |
| switch2 | ether2 | 24.778 | 144.778 | 55558 | 55494 |
| switch2 | ether3 | 24.778 | 144.778 | 147 | 118 |
| switch2 | ether4 | 24.778 | 144.778 | 132 | 145 |
| switch2 | ether5 | 24.778 | 144.778 | 132 | 115 |
| switch2 | ether6 | 24.778 | 144.778 | 1286 | 1269 |
| switch2 | ether7 | 24.778 | 144.778 | 1286 | 1269 |
| switch2 | bridge | 24.778 | 144.778 | 0 | 12 |
| switch2 | host1 | 24.778 | 144.778 | 147 | 118 |
| switch2 | host2 | 24.778 | 144.778 | 132 | 145 |
| switch2 | host3 | 24.778 | 144.778 | 132 | 115 |
| switch2 | host4 | 24.778 | 144.778 | 1286 | 1269 |
| switch2 | host5 | 24.778 | 144.778 | 1286 | 1269 |
| switch2 | lo | 24.778 | 144.778 | 4 | 4 |
| switch2 | mgmt | 24.778 | 144.778 | 1825 | 1451 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.778 | 174.778 | 429 | 367 |
| switch1 | ether2 | 144.778 | 174.778 | 11396 | 12183 |
| switch1 | ether3 | 144.778 | 174.778 | 316 | 317 |
| switch1 | ether4 | 144.778 | 174.778 | 40 | 29 |
| switch1 | ether5 | 144.778 | 174.778 | 321 | 319 |
| switch1 | ether6 | 144.778 | 174.778 | 321 | 316 |
| switch1 | ether7 | 144.778 | 174.778 | 321 | 317 |
| switch1 | bridge | 144.778 | 174.778 | 0 | 3 |
| switch1 | host1 | 144.778 | 174.778 | 316 | 317 |
| switch1 | host2 | 144.778 | 174.778 | 40 | 29 |
| switch1 | host3 | 144.778 | 174.778 | 321 | 319 |
| switch1 | host4 | 144.778 | 174.778 | 321 | 316 |
| switch1 | host5 | 144.778 | 174.778 | 321 | 317 |
| switch1 | lo | 144.778 | 174.778 | 1 | 1 |
| switch1 | mgmt | 144.778 | 174.778 | 431 | 369 |
| switch2 | ether1 | 144.778 | 174.778 | 459 | 371 |
| switch2 | ether2 | 144.778 | 174.778 | 12135 | 11396 |
| switch2 | ether3 | 144.778 | 174.778 | 36 | 30 |
| switch2 | ether4 | 144.778 | 174.778 | 34 | 35 |
| switch2 | ether5 | 144.778 | 174.778 | 33 | 29 |
| switch2 | ether6 | 144.778 | 174.778 | 320 | 317 |
| switch2 | ether7 | 144.778 | 174.778 | 321 | 317 |
| switch2 | bridge | 144.778 | 174.778 | 0 | 3 |
| switch2 | host1 | 144.778 | 174.778 | 36 | 30 |
| switch2 | host2 | 144.778 | 174.778 | 34 | 35 |
| switch2 | host3 | 144.778 | 174.778 | 33 | 29 |
| switch2 | host4 | 144.778 | 174.778 | 320 | 317 |
| switch2 | host5 | 144.778 | 174.778 | 321 | 317 |
| switch2 | lo | 144.778 | 174.778 | 1 | 1 |
| switch2 | mgmt | 144.778 | 174.778 | 461 | 373 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 876 samples, 0 unreachable, longest interval 0.201117 s.
- host5 · 876 samples, 0 unreachable, longest interval 0.200991 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.022 | 3.980 | 43 | 46 |
| host4 | eth2 | -0.022 | 3.980 | 42 | 47 |
| host5 | eth1 | -0.021 | 3.982 | 42 | 47 |
| host5 | eth2 | -0.021 | 3.982 | 42 | 47 |

**Baseline with one sender on the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.980 | 13.986 | 108 | 108 |
| host4 | eth2 | 3.980 | 13.986 | 107 | 107 |
| host5 | eth1 | 3.982 | 13.986 | 108 | 110 |
| host5 | eth2 | 3.982 | 13.986 | 107 | 107 |

**Host2 sends 96 datagrams through the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.986 | 24.993 | 116 | 118 |
| host4 | eth2 | 13.986 | 24.993 | 115 | 116 |
| host5 | eth1 | 13.986 | 24.993 | 116 | 116 |
| host5 | eth2 | 13.986 | 24.993 | 115 | 116 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 24.993 | 144.854 | 1270 | 1290 |
| host4 | eth2 | 24.993 | 144.854 | 1268 | 1285 |
| host5 | eth1 | 24.993 | 144.854 | 1271 | 1290 |
| host5 | eth2 | 24.993 | 144.854 | 1269 | 1285 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 144.854 | 174.870 | 317 | 321 |
| host4 | eth2 | 144.854 | 174.870 | 318 | 321 |
| host5 | eth1 | 144.854 | 174.870 | 317 | 322 |
| host5 | eth2 | 144.854 | 174.870 | 317 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.113 | test | duplicate-burst-primary-short started in lab small-shared-mac-bystanders |
| -0.551 | state | lab state before the test, try 1: pass |
| -0.519 | switch1 log | script,info networka duplicate-burst-primary-short start |
| -0.488 | switch2 log | script,info networka duplicate-burst-primary-short start |
| -0.485 | switch log | marker 'networka duplicate-burst-primary-short start' written on switch1, switch2 |
| -0.223 | state | check before the steps: pass |
| -0.223 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.223 | state | Both switches run with spanning tree off. pass |
| -0.223 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| -0.223 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.223 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.223 | state | watching MLAG state on switch1, switch2 |
| -0.223 | state | watching host bonds on host4, host5 |
| -0.222 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.222 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.222 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:28:37:05 |
| -0.222 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:28:37:05 |
| -0.222 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:37:06 |
| -0.222 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:28:37:06 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.060 | capture | started at host2:shared-mac |
| -0.060 | capture | started at host3:bond0 |
| -0.060 | capture | started at host4:bond0 |
| -0.060 | capture | started at host4:eth1 |
| -0.060 | capture | started at host4:eth2 |
| -0.060 | capture | started at host5:bond0 |
| -0.060 | capture | started at host5:eth1 |
| -0.060 | capture | started at host5:eth2 |
| -0.060 | capture | started at switch1:eth1 |
| -0.060 | capture | started at switch1:eth2 |
| -0.060 | capture | started at switch1:eth3 |
| -0.060 | capture | started at switch2:eth1 |
| -0.060 | capture | started at switch2:eth3 |
| -0.006 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.003 | quiet window | clean |
| 4.003 | step | Baseline with one sender on the MLAG primary |
| 14.003 | step | Host2 sends 96 datagrams through the MLAG primary |
| 22.259 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 25.019 | step | Only host1 sends from the shared MAC |
| 26.419 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 65.731 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 84.452 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 85.179 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 89.859 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 96.100 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 105.459 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 108.163 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 117.524 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 125.843 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 142.067 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 145.020 | step | Only host1 sends from the shared MAC, last 30 s |
| 149.139 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 154.131 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 173.267 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 175.020 | state | MLAG-state sampling stopped |
| 175.020 | state | host-bond sampling stopped |
| 175.021 | steps | last step ended |
| 175.905 | state | check after the steps: pass |
| 175.905 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 175.905 | state | Both switches run with spanning tree off. pass |
| 175.905 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| 175.905 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 175.905 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 175.905 | streams | measurement ended; captures wait for final replies |
| 176.420 | stopped | captures and streams stopped |
| 176.464 | switch1 log | script,info networka duplicate-burst-primary-short end |
| 176.493 | switch2 log | script,info networka duplicate-burst-primary-short end |
| 176.496 | switch log | marker 'networka duplicate-burst-primary-short end' written on switch1, switch2 |
