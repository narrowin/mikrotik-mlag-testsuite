# FAIL — duplicate-burst-secondary-long

Measure host4-to-host5 traffic and LACP partner system IDs while host2 briefly sends host1's MAC through the MLAG secondary. Compare the peer link after the 1400-datagram burst with the streams on the two independent MLAG bonds.

- Step Host2 sends 1400 datagrams through the MLAG secondary is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 792 frames in 10 s, above the limit of 300, switch2:eth1: 792 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG secondary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host1:bond0 → host3:bond0 | 5 s | 132 at one ping every 100 ms | 5.8278 to 6.0332 s | fail |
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

## Host2 sends 1400 datagrams through the MLAG secondary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth3 · 175 flows, 1400 packets, 15400 UDP payload bytes, 100%.

## Path check · Baseline with one sender on the MLAG secondary

**pass**
- host1-to-host3 requests at host1:eth1 · 96 of 96 delivered pings.
- host1-to-host3 requests at switch2:eth2 · 96 of 96 delivered pings.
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
- switch1:eth1 · 1950 frames (975 from 52:54:00:bb:8a:01, 975 from 52:54:00:cc:92:01), most in 10 s: 792, from 16.1173 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 88 · fail: 792 frames in 10 s, above the limit of 300.
- switch2:eth1 · 1950 frames (975 from 52:54:00:bb:8a:01, 975 from 52:54:00:cc:92:01), most in 10 s: 792, from 16.1173 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 88 · fail: 792 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 377 samples, 0 unreachable, longest interval 0.500107 s.
- switch2 · 377 samples, 0 unreachable, longest interval 0.500274 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.225 | 3.775 | 191 | 132 |
| switch1 | ether2 | -0.225 | 3.775 | 22 | 20 |
| switch1 | ether3 | -0.225 | 3.775 | 52 | 5 |
| switch1 | ether4 | -0.225 | 3.775 | 13 | 6 |
| switch1 | ether5 | -0.225 | 3.775 | 13 | 44 |
| switch1 | ether6 | -0.225 | 3.775 | 50 | 43 |
| switch1 | ether7 | -0.225 | 3.775 | 50 | 44 |
| switch1 | bridge | -0.225 | 3.775 | 0 | 3 |
| switch1 | host1 | -0.225 | 3.775 | 52 | 5 |
| switch1 | host2 | -0.225 | 3.775 | 13 | 6 |
| switch1 | host3 | -0.225 | 3.775 | 13 | 44 |
| switch1 | host4 | -0.225 | 3.775 | 50 | 43 |
| switch1 | host5 | -0.225 | 3.775 | 50 | 44 |
| switch1 | lo | -0.225 | 3.775 | 1 | 1 |
| switch1 | mgmt | -0.225 | 3.775 | 193 | 129 |
| switch2 | ether1 | -0.225 | 3.775 | 191 | 136 |
| switch2 | ether2 | -0.225 | 3.775 | 20 | 22 |
| switch2 | ether3 | -0.225 | 3.775 | 10 | 44 |
| switch2 | ether4 | -0.225 | 3.775 | 12 | 5 |
| switch2 | ether5 | -0.225 | 3.775 | 49 | 5 |
| switch2 | ether6 | -0.225 | 3.775 | 49 | 42 |
| switch2 | ether7 | -0.225 | 3.775 | 49 | 43 |
| switch2 | bridge | -0.225 | 3.775 | 0 | 3 |
| switch2 | host1 | -0.225 | 3.775 | 10 | 44 |
| switch2 | host2 | -0.225 | 3.775 | 12 | 5 |
| switch2 | host3 | -0.225 | 3.775 | 49 | 5 |
| switch2 | host4 | -0.225 | 3.775 | 49 | 42 |
| switch2 | host5 | -0.225 | 3.775 | 49 | 43 |
| switch2 | lo | -0.225 | 3.775 | 1 | 1 |
| switch2 | mgmt | -0.225 | 3.775 | 193 | 133 |

**Baseline with one sender on the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.775 | 13.775 | 180 | 121 |
| switch1 | ether2 | 3.775 | 13.775 | 27 | 24 |
| switch1 | ether3 | 3.775 | 13.775 | 110 | 10 |
| switch1 | ether4 | 3.775 | 13.775 | 12 | 11 |
| switch1 | ether5 | 3.775 | 13.775 | 12 | 108 |
| switch1 | ether6 | 3.775 | 13.775 | 108 | 107 |
| switch1 | ether7 | 3.775 | 13.775 | 108 | 107 |
| switch1 | host1 | 3.775 | 13.775 | 110 | 10 |
| switch1 | host2 | 3.775 | 13.775 | 12 | 11 |
| switch1 | host3 | 3.775 | 13.775 | 12 | 108 |
| switch1 | host4 | 3.775 | 13.775 | 108 | 107 |
| switch1 | host5 | 3.775 | 13.775 | 108 | 107 |
| switch1 | mgmt | 3.775 | 13.775 | 180 | 121 |
| switch2 | ether1 | 3.775 | 13.775 | 176 | 125 |
| switch2 | ether2 | 3.775 | 13.775 | 24 | 27 |
| switch2 | ether3 | 3.775 | 13.775 | 9 | 108 |
| switch2 | ether4 | 3.775 | 13.775 | 10 | 10 |
| switch2 | ether5 | 3.775 | 13.775 | 107 | 10 |
| switch2 | ether6 | 3.775 | 13.775 | 106 | 106 |
| switch2 | ether7 | 3.775 | 13.775 | 106 | 106 |
| switch2 | host1 | 3.775 | 13.775 | 9 | 108 |
| switch2 | host2 | 3.775 | 13.775 | 10 | 10 |
| switch2 | host3 | 3.775 | 13.775 | 107 | 10 |
| switch2 | host4 | 3.775 | 13.775 | 106 | 106 |
| switch2 | host5 | 3.775 | 13.775 | 106 | 106 |
| switch2 | mgmt | 3.775 | 13.775 | 176 | 125 |

**Host2 sends 1400 datagrams through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.775 | 37.775 | 427 | 292 |
| switch1 | ether2 | 13.775 | 37.775 | 587 | 583 |
| switch1 | ether3 | 13.775 | 37.775 | 133 | 24 |
| switch1 | ether4 | 13.775 | 37.775 | 168 | 162 |
| switch1 | ether5 | 13.775 | 37.775 | 31 | 257 |
| switch1 | ether6 | 13.775 | 37.775 | 262 | 255 |
| switch1 | ether7 | 13.775 | 37.775 | 262 | 255 |
| switch1 | bridge | 13.775 | 37.775 | 0 | 3 |
| switch1 | host1 | 13.775 | 37.775 | 133 | 24 |
| switch1 | host2 | 13.775 | 37.775 | 168 | 162 |
| switch1 | host3 | 13.775 | 37.775 | 31 | 257 |
| switch1 | host4 | 13.775 | 37.775 | 262 | 255 |
| switch1 | host5 | 13.775 | 37.775 | 262 | 255 |
| switch1 | lo | 13.775 | 37.775 | 1 | 1 |
| switch1 | mgmt | 13.775 | 37.775 | 429 | 293 |
| switch2 | ether1 | 13.775 | 37.775 | 428 | 297 |
| switch2 | ether2 | 13.775 | 37.775 | 583 | 587 |
| switch2 | ether3 | 13.775 | 37.775 | 27 | 257 |
| switch2 | ether4 | 13.775 | 37.775 | 28 | 1423 |
| switch2 | ether5 | 13.775 | 37.775 | 1661 | 23 |
| switch2 | ether6 | 13.775 | 37.775 | 259 | 254 |
| switch2 | ether7 | 13.775 | 37.775 | 259 | 254 |
| switch2 | bridge | 13.775 | 37.775 | 0 | 3 |
| switch2 | host1 | 13.775 | 37.775 | 27 | 257 |
| switch2 | host2 | 13.775 | 37.775 | 28 | 1423 |
| switch2 | host3 | 13.775 | 37.775 | 1661 | 23 |
| switch2 | host4 | 13.775 | 37.775 | 259 | 254 |
| switch2 | host5 | 13.775 | 37.775 | 259 | 254 |
| switch2 | lo | 13.775 | 37.775 | 1 | 1 |
| switch2 | mgmt | 13.775 | 37.775 | 430 | 298 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.775 | 157.775 | 2093 | 1399 |
| switch1 | ether2 | 37.775 | 157.775 | 312 | 306 |
| switch1 | ether3 | 37.775 | 157.775 | 1299 | 115 |
| switch1 | ether4 | 37.775 | 157.775 | 135 | 117 |
| switch1 | ether5 | 37.775 | 157.775 | 135 | 1279 |
| switch1 | ether6 | 37.775 | 157.775 | 1289 | 1271 |
| switch1 | ether7 | 37.775 | 157.775 | 1289 | 1271 |
| switch1 | bridge | 37.775 | 157.775 | 0 | 12 |
| switch1 | host1 | 37.775 | 157.775 | 1299 | 115 |
| switch1 | host2 | 37.775 | 157.775 | 135 | 117 |
| switch1 | host3 | 37.775 | 157.775 | 135 | 1279 |
| switch1 | host4 | 37.775 | 157.775 | 1289 | 1271 |
| switch1 | host5 | 37.775 | 157.775 | 1289 | 1271 |
| switch1 | lo | 37.775 | 157.775 | 4 | 4 |
| switch1 | mgmt | 37.775 | 157.775 | 2101 | 1406 |
| switch2 | ether1 | 37.775 | 157.775 | 2122 | 1493 |
| switch2 | ether2 | 37.775 | 157.775 | 306 | 312 |
| switch2 | ether3 | 37.775 | 157.775 | 129 | 1279 |
| switch2 | ether4 | 37.775 | 157.775 | 131 | 115 |
| switch2 | ether5 | 37.775 | 157.775 | 1293 | 115 |
| switch2 | ether6 | 37.775 | 157.775 | 1285 | 1269 |
| switch2 | ether7 | 37.775 | 157.775 | 1285 | 1269 |
| switch2 | bridge | 37.775 | 157.775 | 0 | 12 |
| switch2 | host1 | 37.775 | 157.775 | 129 | 1279 |
| switch2 | host2 | 37.775 | 157.775 | 131 | 115 |
| switch2 | host3 | 37.775 | 157.775 | 1293 | 115 |
| switch2 | host4 | 37.775 | 157.775 | 1285 | 1269 |
| switch2 | host5 | 37.775 | 157.775 | 1285 | 1269 |
| switch2 | lo | 37.775 | 157.775 | 4 | 4 |
| switch2 | mgmt | 37.775 | 157.775 | 2130 | 1500 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 157.775 | 187.775 | 523 | 355 |
| switch1 | ether2 | 157.775 | 187.775 | 76 | 76 |
| switch1 | ether3 | 157.775 | 187.775 | 323 | 29 |
| switch1 | ether4 | 157.775 | 187.775 | 33 | 29 |
| switch1 | ether5 | 157.775 | 187.775 | 33 | 319 |
| switch1 | ether6 | 157.775 | 187.775 | 321 | 317 |
| switch1 | ether7 | 157.775 | 187.775 | 321 | 317 |
| switch1 | bridge | 157.775 | 187.775 | 0 | 3 |
| switch1 | host1 | 157.775 | 187.775 | 323 | 29 |
| switch1 | host2 | 157.775 | 187.775 | 33 | 29 |
| switch1 | host3 | 157.775 | 187.775 | 33 | 319 |
| switch1 | host4 | 157.775 | 187.775 | 321 | 317 |
| switch1 | host5 | 157.775 | 187.775 | 321 | 317 |
| switch1 | lo | 157.775 | 187.775 | 1 | 1 |
| switch1 | mgmt | 157.775 | 187.775 | 525 | 357 |
| switch2 | ether1 | 157.775 | 187.775 | 528 | 368 |
| switch2 | ether2 | 157.775 | 187.775 | 76 | 76 |
| switch2 | ether3 | 157.775 | 187.775 | 33 | 319 |
| switch2 | ether4 | 157.775 | 187.775 | 33 | 29 |
| switch2 | ether5 | 157.775 | 187.775 | 323 | 29 |
| switch2 | ether6 | 157.775 | 187.775 | 321 | 317 |
| switch2 | ether7 | 157.775 | 187.775 | 320 | 317 |
| switch2 | bridge | 157.775 | 187.775 | 0 | 3 |
| switch2 | host1 | 157.775 | 187.775 | 33 | 319 |
| switch2 | host2 | 157.775 | 187.775 | 33 | 29 |
| switch2 | host3 | 157.775 | 187.775 | 323 | 29 |
| switch2 | host4 | 157.775 | 187.775 | 321 | 317 |
| switch2 | host5 | 157.775 | 187.775 | 320 | 317 |
| switch2 | lo | 157.775 | 187.775 | 1 | 1 |
| switch2 | mgmt | 157.775 | 187.775 | 530 | 370 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 942 samples, 0 unreachable, longest interval 0.200291 s.
- host5 · 942 samples, 0 unreachable, longest interval 0.200282 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.024 | 3.978 | 41 | 47 |
| host4 | eth2 | -0.024 | 3.978 | 41 | 46 |
| host5 | eth1 | -0.024 | 3.978 | 42 | 47 |
| host5 | eth2 | -0.024 | 3.978 | 42 | 46 |

**Baseline with one sender on the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 3.978 | 13.983 | 108 | 109 |
| host4 | eth2 | 3.978 | 13.983 | 107 | 108 |
| host5 | eth1 | 3.978 | 13.983 | 108 | 109 |
| host5 | eth2 | 3.978 | 13.983 | 106 | 107 |

**Host2 sends 1400 datagrams through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 13.983 | 38.194 | 257 | 264 |
| host4 | eth2 | 13.983 | 38.194 | 256 | 261 |
| host5 | eth1 | 13.983 | 38.194 | 257 | 263 |
| host5 | eth2 | 13.983 | 38.194 | 257 | 262 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 38.194 | 158.045 | 1270 | 1287 |
| host4 | eth2 | 38.194 | 158.045 | 1268 | 1283 |
| host5 | eth1 | 38.194 | 158.045 | 1269 | 1288 |
| host5 | eth2 | 38.194 | 158.045 | 1267 | 1282 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 158.045 | 188.058 | 316 | 320 |
| host4 | eth2 | 158.045 | 188.058 | 316 | 320 |
| host5 | eth1 | 158.045 | 188.058 | 317 | 320 |
| host5 | eth2 | 158.045 | 188.058 | 317 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.125 | test | duplicate-burst-secondary-long started in lab small-shared-mac-bystanders |
| -0.554 | state | lab state before the test, try 1: pass |
| -0.526 | switch1 log | script,info networka duplicate-burst-secondary-long start |
| -0.481 | switch2 log | script,info networka duplicate-burst-secondary-long start |
| -0.478 | switch log | marker 'networka duplicate-burst-secondary-long start' written on switch1, switch2 |
| -0.226 | state | check before the steps: pass |
| -0.226 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.226 | state | Both switches run with spanning tree off. pass |
| -0.226 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| -0.226 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.226 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.226 | state | watching MLAG state on switch1, switch2 |
| -0.226 | state | watching host bonds on host4, host5 |
| -0.225 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.225 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.224 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:92:06 |
| -0.224 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:92:06 |
| -0.224 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:92:05 |
| -0.224 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cc:92:05 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host2:shared-mac |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host4:bond0 |
| -0.061 | capture | started at host4:eth1 |
| -0.061 | capture | started at host4:eth2 |
| -0.061 | capture | started at host5:bond0 |
| -0.061 | capture | started at host5:eth1 |
| -0.061 | capture | started at host5:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch1:eth3 |
| -0.061 | capture | started at switch2:eth1 |
| -0.061 | capture | started at switch2:eth2 |
| -0.061 | capture | started at switch2:eth3 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.005 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.013 | quiet window | clean |
| 4.013 | step | Baseline with one sender on the MLAG secondary |
| 14.014 | step | Host2 sends 1400 datagrams through the MLAG secondary |
| 14.246 | host1-to-host3 | 9 pings lost at one ping every 100 ms, traffic stopped for 0.831 to 1.041 s, reply absent at source; lost requests seen at host1:eth1 9 of 9, host4:eth1 0 of 9, host4:eth2 0 of 9, host5:eth1 0 of 9, host5:eth2 0 of 9, switch2:eth2 9 of 9; lost replies seen at host1:eth1 0 of 9, host4:eth1 0 of 9, host4:eth2 0 of 9, host5:eth1 0 of 9, host5:eth2 0 of 9, switch2:eth2 0 of 9 |
| 15.285 | host1-to-host3 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.183 s, reply absent at source; lost requests seen at host1:eth1 20 of 20, host4:eth1 0 of 20, host4:eth2 0 of 20, host5:eth1 0 of 20, host5:eth2 0 of 20, switch2:eth2 20 of 20; lost replies seen at host1:eth1 0 of 20, host4:eth1 0 of 20, host4:eth2 0 of 20, host5:eth1 0 of 20, host5:eth2 0 of 20, switch2:eth2 0 of 20 |
| 17.465 | host1-to-host3 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.828 to 6.033 s, reply absent at source; lost requests seen at host1:eth1 57 of 57, host4:eth1 0 of 57, host4:eth2 0 of 57, host5:eth1 0 of 57, host5:eth2 0 of 57, switch2:eth2 57 of 57; lost replies seen at host1:eth1 0 of 57, host4:eth1 0 of 57, host4:eth2 0 of 57, host5:eth1 0 of 57, host5:eth2 0 of 57, switch2:eth2 0 of 57 |
| 23.498 | host1-to-host3 | 46 pings lost at one ping every 100 ms, traffic stopped for 4.683 to 4.887 s, reply absent at source; lost requests seen at host1:eth1 46 of 46, host4:eth1 0 of 46, host4:eth2 0 of 46, host5:eth1 0 of 46, host5:eth2 0 of 46, switch2:eth2 46 of 46; lost replies seen at host1:eth1 0 of 46, host4:eth1 0 of 46, host4:eth2 0 of 46, host5:eth1 0 of 46, host5:eth2 0 of 46, switch2:eth2 0 of 46 |
| 38.221 | step | Only host1 sends from the shared MAC |
| 158.221 | step | Only host1 sends from the shared MAC, last 30 s |
| 188.222 | state | MLAG-state sampling stopped |
| 188.222 | state | host-bond sampling stopped |
| 188.222 | steps | last step ended |
| 189.097 | state | check after the steps: pass |
| 189.097 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.097 | state | Both switches run with spanning tree off. pass |
| 189.097 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| 189.097 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.097 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.097 | streams | measurement ended; captures wait for final replies |
| 189.612 | stopped | captures and streams stopped |
| 189.640 | switch1 log | script,info networka duplicate-burst-secondary-long end |
| 189.669 | switch2 log | script,info networka duplicate-burst-secondary-long end |
| 189.672 | switch log | marker 'networka duplicate-burst-secondary-long end' written on switch1, switch2 |
