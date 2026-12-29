# FAIL — duplicate-burst-secondary-long

Measure host4-to-host5 traffic and LACP partner system IDs while host2 briefly sends host1's MAC through the MLAG secondary. Compare the peer link after the 1400-datagram burst with the streams on the two independent MLAG bonds.

- Step Only host1 sends from the shared MAC is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 24391 frames in 10 s, above the limit of 300, switch2:eth1: 24375 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG secondary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 1400 datagrams through the MLAG secondary | host1:bond0 → host3:bond0 | 5 s | 146 at one ping every 100 ms | 2.079 to 2.29156 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 2 at one ping every 100 ms | 0.103028 to 0.312032 s | fail |
| Only host1 sends from the shared MAC | host1:bond0 → host3:bond0 | 0 s | 204 at one ping every 100 ms | 1.66402 to 1.872 s | fail |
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
- host1-to-host3 requests at host1:eth1 · 97 of 97 delivered pings.
- host1-to-host3 requests at switch2:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 97 of 97 delivered pings.

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 118209 frames (57669 from 52:54:00:08:a1:01, 60540 from 52:54:00:c0:f7:01), most in 10 s: 24391, from 14.8666 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 6966 · fail: 24391 frames in 10 s, above the limit of 300.
- switch2:eth1 · 118178 frames (57648 from 52:54:00:08:a1:01, 60530 from 52:54:00:c0:f7:01), most in 10 s: 24375, from 14.8669 s (Host2 sends 1400 datagrams through the MLAG secondary), most in 1 s: 6966 · fail: 24375 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 378 samples, 0 unreachable, longest interval 0.504546 s.
- switch2 · 378 samples, 0 unreachable, longest interval 0.504151 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.131 | 3.869 | 79 | 56 |
| switch1 | ether2 | -0.131 | 3.869 | 13 | 13 |
| switch1 | ether3 | -0.131 | 3.869 | 49 | 4 |
| switch1 | ether4 | -0.131 | 3.869 | 10 | 4 |
| switch1 | ether5 | -0.131 | 3.869 | 10 | 43 |
| switch1 | ether6 | -0.131 | 3.869 | 47 | 42 |
| switch1 | ether7 | -0.131 | 3.869 | 47 | 43 |
| switch1 | bridge | -0.131 | 3.869 | 0 | 3 |
| switch1 | host1 | -0.131 | 3.869 | 49 | 4 |
| switch1 | host2 | -0.131 | 3.869 | 10 | 4 |
| switch1 | host3 | -0.131 | 3.869 | 10 | 43 |
| switch1 | host4 | -0.131 | 3.869 | 47 | 42 |
| switch1 | host5 | -0.131 | 3.869 | 47 | 43 |
| switch1 | lo | -0.131 | 3.869 | 1 | 1 |
| switch1 | mgmt | -0.131 | 3.869 | 81 | 58 |
| switch2 | ether1 | -0.131 | 3.869 | 104 | 72 |
| switch2 | ether2 | -0.131 | 3.869 | 13 | 13 |
| switch2 | ether3 | -0.131 | 3.869 | 8 | 43 |
| switch2 | ether4 | -0.131 | 3.869 | 9 | 4 |
| switch2 | ether5 | -0.131 | 3.869 | 48 | 4 |
| switch2 | ether6 | -0.131 | 3.869 | 48 | 42 |
| switch2 | ether7 | -0.131 | 3.869 | 48 | 42 |
| switch2 | bridge | -0.131 | 3.869 | 0 | 3 |
| switch2 | host1 | -0.131 | 3.869 | 8 | 43 |
| switch2 | host2 | -0.131 | 3.869 | 9 | 4 |
| switch2 | host3 | -0.131 | 3.869 | 48 | 4 |
| switch2 | host4 | -0.131 | 3.869 | 48 | 42 |
| switch2 | host5 | -0.131 | 3.869 | 48 | 42 |
| switch2 | lo | -0.131 | 3.869 | 1 | 1 |
| switch2 | mgmt | -0.131 | 3.869 | 106 | 74 |

**Baseline with one sender on the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.869 | 13.869 | 176 | 114 |
| switch1 | ether2 | 3.869 | 13.869 | 28 | 25 |
| switch1 | ether3 | 3.869 | 13.869 | 110 | 10 |
| switch1 | ether4 | 3.869 | 13.869 | 12 | 11 |
| switch1 | ether5 | 3.869 | 13.869 | 12 | 108 |
| switch1 | ether6 | 3.869 | 13.869 | 108 | 107 |
| switch1 | ether7 | 3.869 | 13.869 | 108 | 107 |
| switch1 | host1 | 3.869 | 13.869 | 110 | 10 |
| switch1 | host2 | 3.869 | 13.869 | 12 | 11 |
| switch1 | host3 | 3.869 | 13.869 | 12 | 108 |
| switch1 | host4 | 3.869 | 13.869 | 108 | 107 |
| switch1 | host5 | 3.869 | 13.869 | 108 | 107 |
| switch1 | mgmt | 3.869 | 13.869 | 176 | 114 |
| switch2 | ether1 | 3.869 | 13.869 | 180 | 125 |
| switch2 | ether2 | 3.869 | 13.869 | 25 | 28 |
| switch2 | ether3 | 3.869 | 13.869 | 10 | 108 |
| switch2 | ether4 | 3.869 | 13.869 | 11 | 10 |
| switch2 | ether5 | 3.869 | 13.869 | 107 | 10 |
| switch2 | ether6 | 3.869 | 13.869 | 107 | 106 |
| switch2 | ether7 | 3.869 | 13.869 | 106 | 106 |
| switch2 | host1 | 3.869 | 13.869 | 10 | 108 |
| switch2 | host2 | 3.869 | 13.869 | 11 | 10 |
| switch2 | host3 | 3.869 | 13.869 | 107 | 10 |
| switch2 | host4 | 3.869 | 13.869 | 107 | 106 |
| switch2 | host5 | 3.869 | 13.869 | 106 | 106 |
| switch2 | mgmt | 3.869 | 13.869 | 180 | 125 |

**Host2 sends 1400 datagrams through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.869 | 38.369 | 393 | 290 |
| switch1 | ether2 | 13.869 | 38.369 | 24077 | 23047 |
| switch1 | ether3 | 13.869 | 38.369 | 120 | 24 |
| switch1 | ether4 | 13.869 | 38.369 | 177 | 171 |
| switch1 | ether5 | 13.869 | 38.369 | 31 | 255 |
| switch1 | ether6 | 13.869 | 38.369 | 262 | 255 |
| switch1 | ether7 | 13.869 | 38.369 | 262 | 255 |
| switch1 | bridge | 13.869 | 38.369 | 0 | 3 |
| switch1 | host1 | 13.869 | 38.369 | 120 | 24 |
| switch1 | host2 | 13.869 | 38.369 | 177 | 171 |
| switch1 | host3 | 13.869 | 38.369 | 31 | 255 |
| switch1 | host4 | 13.869 | 38.369 | 262 | 255 |
| switch1 | host5 | 13.869 | 38.369 | 262 | 255 |
| switch1 | lo | 13.869 | 38.369 | 1 | 1 |
| switch1 | mgmt | 13.869 | 38.369 | 395 | 291 |
| switch2 | ether1 | 13.869 | 38.369 | 381 | 304 |
| switch2 | ether2 | 13.869 | 38.369 | 23046 | 24076 |
| switch2 | ether3 | 13.869 | 38.369 | 26 | 255 |
| switch2 | ether4 | 13.869 | 38.369 | 27 | 1423 |
| switch2 | ether5 | 13.869 | 38.369 | 1658 | 23 |
| switch2 | ether6 | 13.869 | 38.369 | 258 | 254 |
| switch2 | ether7 | 13.869 | 38.369 | 258 | 254 |
| switch2 | bridge | 13.869 | 38.369 | 0 | 3 |
| switch2 | host1 | 13.869 | 38.369 | 26 | 255 |
| switch2 | host2 | 13.869 | 38.369 | 27 | 1423 |
| switch2 | host3 | 13.869 | 38.369 | 1658 | 23 |
| switch2 | host4 | 13.869 | 38.369 | 258 | 254 |
| switch2 | host5 | 13.869 | 38.369 | 258 | 254 |
| switch2 | lo | 13.869 | 38.369 | 1 | 1 |
| switch2 | mgmt | 13.869 | 38.369 | 383 | 305 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.369 | 158.369 | 2121 | 1488 |
| switch1 | ether2 | 38.369 | 158.369 | 36394 | 34546 |
| switch1 | ether3 | 38.369 | 158.369 | 1091 | 126 |
| switch1 | ether4 | 38.369 | 158.369 | 346 | 326 |
| switch1 | ether5 | 38.369 | 158.369 | 145 | 1278 |
| switch1 | ether6 | 38.369 | 158.369 | 1299 | 1280 |
| switch1 | ether7 | 38.369 | 158.369 | 1299 | 1281 |
| switch1 | bridge | 38.369 | 158.369 | 4 | 16 |
| switch1 | host1 | 38.369 | 158.369 | 1091 | 126 |
| switch1 | host2 | 38.369 | 158.369 | 346 | 326 |
| switch1 | host3 | 38.369 | 158.369 | 145 | 1278 |
| switch1 | host4 | 38.369 | 158.369 | 1299 | 1280 |
| switch1 | host5 | 38.369 | 158.369 | 1299 | 1281 |
| switch1 | lo | 38.369 | 158.369 | 4 | 4 |
| switch1 | mgmt | 38.369 | 158.369 | 2128 | 1494 |
| switch2 | ether1 | 38.369 | 158.369 | 2013 | 1511 |
| switch2 | ether2 | 38.369 | 158.369 | 34547 | 36395 |
| switch2 | ether3 | 38.369 | 158.369 | 134 | 1272 |
| switch2 | ether4 | 38.369 | 158.369 | 136 | 118 |
| switch2 | ether5 | 38.369 | 158.369 | 1287 | 118 |
| switch2 | ether6 | 38.369 | 158.369 | 1274 | 1260 |
| switch2 | ether7 | 38.369 | 158.369 | 1277 | 1259 |
| switch2 | bridge | 38.369 | 158.369 | 4 | 16 |
| switch2 | host1 | 38.369 | 158.369 | 134 | 1272 |
| switch2 | host2 | 38.369 | 158.369 | 136 | 118 |
| switch2 | host3 | 38.369 | 158.369 | 1287 | 118 |
| switch2 | host4 | 38.369 | 158.369 | 1274 | 1260 |
| switch2 | host5 | 38.369 | 158.369 | 1277 | 1259 |
| switch2 | lo | 38.369 | 158.369 | 4 | 4 |
| switch2 | mgmt | 38.369 | 158.369 | 2020 | 1517 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.369 | 188.369 | 529 | 363 |
| switch1 | ether2 | 158.369 | 188.369 | 76 | 76 |
| switch1 | ether3 | 158.369 | 188.369 | 323 | 28 |
| switch1 | ether4 | 158.369 | 188.369 | 32 | 28 |
| switch1 | ether5 | 158.369 | 188.369 | 32 | 319 |
| switch1 | ether6 | 158.369 | 188.369 | 321 | 318 |
| switch1 | ether7 | 158.369 | 188.369 | 321 | 317 |
| switch1 | bridge | 158.369 | 188.369 | 0 | 3 |
| switch1 | host1 | 158.369 | 188.369 | 323 | 28 |
| switch1 | host2 | 158.369 | 188.369 | 32 | 28 |
| switch1 | host3 | 158.369 | 188.369 | 32 | 319 |
| switch1 | host4 | 158.369 | 188.369 | 321 | 318 |
| switch1 | host5 | 158.369 | 188.369 | 321 | 317 |
| switch1 | lo | 158.369 | 188.369 | 1 | 1 |
| switch1 | mgmt | 158.369 | 188.369 | 531 | 365 |
| switch2 | ether1 | 158.369 | 188.369 | 525 | 364 |
| switch2 | ether2 | 158.369 | 188.369 | 76 | 76 |
| switch2 | ether3 | 158.369 | 188.369 | 32 | 319 |
| switch2 | ether4 | 158.369 | 188.369 | 32 | 28 |
| switch2 | ether5 | 158.369 | 188.369 | 323 | 28 |
| switch2 | ether6 | 158.369 | 188.369 | 322 | 318 |
| switch2 | ether7 | 158.369 | 188.369 | 321 | 317 |
| switch2 | bridge | 158.369 | 188.369 | 0 | 3 |
| switch2 | host1 | 158.369 | 188.369 | 32 | 319 |
| switch2 | host2 | 158.369 | 188.369 | 32 | 28 |
| switch2 | host3 | 158.369 | 188.369 | 323 | 28 |
| switch2 | host4 | 158.369 | 188.369 | 322 | 318 |
| switch2 | host5 | 158.369 | 188.369 | 321 | 317 |
| switch2 | lo | 158.369 | 188.369 | 1 | 1 |
| switch2 | mgmt | 158.369 | 188.369 | 527 | 366 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 943 samples, 0 unreachable, longest interval 0.205697 s.
- host5 · 943 samples, 0 unreachable, longest interval 0.201192 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.130 | 4.072 | 45 | 50 |
| host4 | eth2 | -0.130 | 4.072 | 45 | 50 |
| host5 | eth1 | -0.129 | 4.072 | 45 | 49 |
| host5 | eth2 | -0.129 | 4.072 | 44 | 50 |

**Baseline with one sender on the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 4.072 | 14.077 | 107 | 109 |
| host4 | eth2 | 4.072 | 14.077 | 105 | 106 |
| host5 | eth1 | 4.072 | 14.077 | 106 | 108 |
| host5 | eth2 | 4.072 | 14.077 | 105 | 106 |

**Host2 sends 1400 datagrams through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 14.077 | 38.297 | 256 | 263 |
| host4 | eth2 | 14.077 | 38.297 | 256 | 261 |
| host5 | eth1 | 14.077 | 38.290 | 258 | 264 |
| host5 | eth2 | 14.077 | 38.290 | 257 | 261 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 38.297 | 158.359 | 1283 | 1300 |
| host4 | eth2 | 38.297 | 158.359 | 1263 | 1276 |
| host5 | eth1 | 38.290 | 158.354 | 1282 | 1301 |
| host5 | eth2 | 38.290 | 158.354 | 1260 | 1278 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 158.359 | 188.375 | 317 | 320 |
| host4 | eth2 | 158.359 | 188.375 | 317 | 320 |
| host5 | eth1 | 158.354 | 188.372 | 317 | 320 |
| host5 | eth2 | 158.354 | 188.372 | 317 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.092 | test | duplicate-burst-secondary-long started in lab small-shared-mac-bystanders |
| -0.463 | state | lab state before the test, try 1: pass |
| -0.429 | switch1 log | script,info networka duplicate-burst-secondary-long start |
| -0.392 | switch2 log | script,info networka duplicate-burst-secondary-long start |
| -0.387 | switch log | marker 'networka duplicate-burst-secondary-long start' written on switch1, switch2 |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.132 | state | Both switches run with spanning tree off. pass |
| -0.132 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.132 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.132 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.132 | state | watching MLAG state on switch1, switch2 |
| -0.132 | state | watching host bonds on host4, host5 |
| -0.131 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.131 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.130 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:c0:f7:05 |
| -0.130 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:c0:f7:05 |
| -0.129 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:c0:f7:06 |
| -0.129 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:c0:f7:06 |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host2:shared-mac |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at host4:bond0 |
| -0.063 | capture | started at host4:eth1 |
| -0.063 | capture | started at host4:eth2 |
| -0.063 | capture | started at host5:bond0 |
| -0.063 | capture | started at host5:eth1 |
| -0.063 | capture | started at host5:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch1:eth3 |
| -0.063 | capture | started at switch2:eth1 |
| -0.063 | capture | started at switch2:eth2 |
| -0.063 | capture | started at switch2:eth3 |
| -0.008 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.005 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.153 | quiet window | clean |
| 4.153 | step | Baseline with one sender on the MLAG secondary |
| 14.154 | step | Host2 sends 1400 datagrams through the MLAG secondary |
| 14.344 | host1-to-host3 | 15 pings lost at one ping every 100 ms, traffic stopped for 1.456 to 1.664 s, reply absent at source; lost requests seen at host1:eth1 15 of 15, host4:eth1 0 of 15, host4:eth2 0 of 15, host5:eth1 0 of 15, host5:eth2 0 of 15, switch2:eth2 15 of 15; lost replies seen at host1:eth1 0 of 15, host4:eth1 0 of 15, host4:eth2 0 of 15, host5:eth1 0 of 15, host5:eth2 0 of 15, switch2:eth2 0 of 15 |
| 16.005 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.108 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 17.153 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 18.297 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 19.544 | host1-to-host3 | 13 pings lost at one ping every 100 ms, traffic stopped for 1.249 to 1.456 s, reply absent at source; lost requests seen at host1:eth1 13 of 13, host4:eth1 0 of 13, host4:eth2 0 of 13, host5:eth1 0 of 13, host5:eth2 0 of 13, switch2:eth2 13 of 13; lost replies seen at host1:eth1 0 of 13, host4:eth1 0 of 13, host4:eth2 0 of 13, host5:eth1 0 of 13, host5:eth2 0 of 13, switch2:eth2 0 of 13 |
| 21.001 | host1-to-host3 | 9 pings lost at one ping every 100 ms, traffic stopped for 0.831 to 1.04 s, reply absent at source; lost requests seen at host1:eth1 9 of 9, host4:eth1 0 of 9, host4:eth2 0 of 9, host5:eth1 0 of 9, host5:eth2 0 of 9, switch2:eth2 9 of 9; lost replies seen at host1:eth1 0 of 9, host4:eth1 0 of 9, host4:eth2 0 of 9, host5:eth1 0 of 9, host5:eth2 0 of 9, switch2:eth2 0 of 9 |
| 22.040 | host1-to-host3 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.144 to 1.352 s, reply absent at source; lost requests seen at host1:eth1 12 of 12, host4:eth1 0 of 12, host4:eth2 0 of 12, host5:eth1 0 of 12, host5:eth2 0 of 12, switch2:eth2 12 of 12; lost replies seen at host1:eth1 0 of 12, host4:eth1 0 of 12, host4:eth2 0 of 12, host5:eth1 0 of 12, host5:eth2 0 of 12, switch2:eth2 0 of 12 |
| 23.496 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 23.704 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.937 to 1.143 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 0 of 10 |
| 24.848 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 25.160 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.144 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 0 of 10 |
| 26.409 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 26.720 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.937 to 1.144 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 0 of 10 |
| 29.320 | host1-to-host3 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.417 to 0.624 s, reply absent at source; lost requests seen at host1:eth1 5 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 5 of 5; lost replies seen at host1:eth1 0 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 0 of 5 |
| 31.201 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 31.513 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 31.721 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 31.928 | host1-to-host3 | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.144 s, reply absent at source; lost requests seen at host1:eth1 10 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 10 of 10; lost replies seen at host1:eth1 0 of 10, host4:eth1 0 of 10, host4:eth2 0 of 10, host5:eth1 0 of 10, host5:eth2 0 of 10, switch2:eth2 0 of 10 |
| 33.072 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 33.385 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 33.801 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 34.008 | host1-to-host3 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.144 to 1.352 s, reply absent at source; lost requests seen at host1:eth1 12 of 12, host4:eth1 0 of 12, host4:eth2 0 of 12, host5:eth1 0 of 12, host5:eth2 0 of 12, switch2:eth2 12 of 12; lost replies seen at host1:eth1 0 of 12, host4:eth1 0 of 12, host4:eth2 0 of 12, host5:eth1 0 of 12, host5:eth2 0 of 12, switch2:eth2 0 of 12 |
| 35.360 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.417 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 36.089 | host1-to-host3 | 21 pings lost at one ping every 100 ms, traffic stopped for 2.079 to 2.292 s, reply absent at source; lost requests seen at host1:eth1 21 of 21, host4:eth1 0 of 21, host4:eth2 0 of 21, host5:eth1 0 of 21, host5:eth2 0 of 21, switch2:eth2 21 of 21; lost replies seen at host1:eth1 0 of 21, host4:eth1 0 of 21, host4:eth2 0 of 21, host5:eth1 0 of 21, host5:eth2 0 of 21, switch2:eth2 0 of 21 |
| 38.421 | step | Only host1 sends from the shared MAC |
| 38.792 | host1-to-host3 | 12 pings lost at one ping every 100 ms, traffic stopped for 1.144 to 1.352 s, reply absent at source; lost requests seen at host1:eth1 12 of 12, host4:eth1 0 of 12, host4:eth2 0 of 12, host5:eth1 0 of 12, host5:eth2 0 of 12, switch2:eth2 12 of 12; lost replies seen at host1:eth1 0 of 12, host4:eth1 0 of 12, host4:eth2 0 of 12, host5:eth1 0 of 12, host5:eth2 0 of 12, switch2:eth2 0 of 12 |
| 40.352 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 40.873 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 41.184 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 41.600 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 42.952 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 43.161 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 43.473 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 43.785 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 44.096 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 44.305 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 44.616 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 44.825 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 45.033 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 45.240 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 45.448 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 45.657 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 45.865 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 46.073 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 47.216 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 47.425 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 47.633 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 47.840 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.519 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 48.361 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 48.673 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 48.984 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 49.193 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 49.505 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 49.712 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 50.024 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 50.337 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 50.649 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 51.065 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 51.689 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 52.001 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 52.832 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 53.353 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 53.769 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 53.977 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 54.393 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 54.809 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 55.329 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.417 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 56.057 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 56.577 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.415 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 57.305 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 58.136 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 59.280 | host1-to-host3 | 7 pings lost at one ping every 100 ms, traffic stopped for 0.625 to 0.831 s, reply absent at source; lost requests seen at host1:eth1 7 of 7, host4:eth1 0 of 7, host4:eth2 0 of 7, host5:eth1 0 of 7, host5:eth2 0 of 7, switch2:eth2 7 of 7; lost replies seen at host1:eth1 0 of 7, host4:eth1 0 of 7, host4:eth2 0 of 7, host5:eth1 0 of 7, host5:eth2 0 of 7, switch2:eth2 0 of 7 |
| 60.841 | host1-to-host3 | 17 pings lost at one ping every 100 ms, traffic stopped for 1.664 to 1.872 s, reply absent at source; lost requests seen at host1:eth1 17 of 17, host4:eth1 0 of 17, host4:eth2 0 of 17, host5:eth1 0 of 17, host5:eth2 0 of 17, switch2:eth2 17 of 17; lost replies seen at host1:eth1 0 of 17, host4:eth1 0 of 17, host4:eth2 0 of 17, host5:eth1 0 of 17, host5:eth2 0 of 17, switch2:eth2 0 of 17 |
| 66.873 | host1-to-host3 | 11 pings lost at one ping every 100 ms, traffic stopped for 1.04 to 1.248 s, reply absent at source; lost requests seen at host1:eth1 11 of 11, host4:eth1 0 of 11, host4:eth2 0 of 11, host5:eth1 0 of 11, host5:eth2 0 of 11, switch2:eth2 11 of 11; lost replies seen at host1:eth1 0 of 11, host4:eth1 0 of 11, host4:eth2 0 of 11, host5:eth1 0 of 11, host5:eth2 0 of 11, switch2:eth2 0 of 11 |
| 68.226 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 68.848 | host1-to-host3 | 6 pings lost at one ping every 100 ms, traffic stopped for 0.52 to 0.728 s, reply absent at source; lost requests seen at host1:eth1 6 of 6, host4:eth1 0 of 6, host4:eth2 0 of 6, host5:eth1 0 of 6, host5:eth2 0 of 6, switch2:eth2 6 of 6; lost replies seen at host1:eth1 0 of 6, host4:eth1 0 of 6, host4:eth2 0 of 6, host5:eth1 0 of 6, host5:eth2 0 of 6, switch2:eth2 0 of 6 |
| 69.889 | host1-to-host3 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, reply absent at source; lost requests seen at host1:eth1 5 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 5 of 5; lost replies seen at host1:eth1 0 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 0 of 5 |
| 71.033 | host1-to-host3 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.625 s, reply absent at source; lost requests seen at host1:eth1 5 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 5 of 5; lost replies seen at host1:eth1 0 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 0 of 5 |
| 72.176 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.521 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 73.113 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.417 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 73.737 | host1-to-host3 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.625 s, reply absent at source; lost requests seen at host1:eth1 5 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 5 of 5; lost replies seen at host1:eth1 0 of 5, host4:eth1 0 of 5, host4:eth2 0 of 5, host5:eth1 0 of 5, host5:eth2 0 of 5, switch2:eth2 0 of 5 |
| 74.569 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 75.297 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.415 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 75.920 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 76.649 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 77.065 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 77.793 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 78.313 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 78.937 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 79.456 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 79.977 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.521 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 80.600 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 81.121 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 81.641 | host1-to-host3 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.415 s, reply absent at source; lost requests seen at host1:eth1 3 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 3 of 3; lost replies seen at host1:eth1 0 of 3, host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3, switch2:eth2 0 of 3 |
| 82.161 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 82.680 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.311 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 83.201 | host1-to-host3 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at host1:eth1 2 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 2 of 2; lost replies seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 0 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 83.512 | host1-to-host3 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source; lost requests seen at host1:eth1 4 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 4 of 4; lost replies seen at host1:eth1 0 of 4, host4:eth1 0 of 4, host4:eth2 0 of 4, host5:eth1 0 of 4, host5:eth2 0 of 4, switch2:eth2 0 of 4 |
| 84.137 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 0 of 1 |
| 84.160 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 84.161 | switch2 log | bridge,warning "bridge" peer link down |
| 84.193 | switch1 log | bridge,warning "bridge" peer disconnected |
| 84.193 | switch1 log | bridge,warning "bridge" peer link down |
| 84.345 | host4-to-host5-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host4:eth1 0 of 2, host4:eth2 2 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2, switch2:eth2 0 of 2 |
| 84.369 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 84.369 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 84.514 | host5 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:c0:f7:06 → 52:54:00:08:a1:06; between 84.313 and 84.560 s |
| 84.522 | host4 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:c0:f7:05 → 52:54:00:08:a1:05; between 84.322 and 84.577 s |
| 85.369 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 85.369 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 85.488 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch2:eth2 1 of 1 |
| 85.514 | host5 eth2 | aggregator 1 → 2, partner system 52:54:00:08:a1:06 → 52:54:00:c0:f7:06; between 85.314 and 85.569 s |
| 85.523 | host4 eth2 | aggregator 1 → 2, partner system 52:54:00:08:a1:05 → 52:54:00:c0:f7:05; between 85.322 and 85.572 s |
| 85.914 | host5 eth2 | eligible no → yes; between 85.714 and 85.969 s |
| 85.923 | host4 eth2 | eligible no → yes; between 85.722 and 85.988 s |
| 158.421 | step | Only host1 sends from the shared MAC, last 30 s |
| 188.422 | state | MLAG-state sampling stopped |
| 188.429 | state | host-bond sampling stopped |
| 188.429 | steps | last step ended |
| 189.315 | state | check after the steps: pass |
| 189.315 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.315 | state | Both switches run with spanning tree off. pass |
| 189.315 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.315 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.315 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.315 | streams | measurement ended; captures wait for final replies |
| 189.836 | stopped | captures and streams stopped |
| 189.865 | switch1 log | script,info networka duplicate-burst-secondary-long end |
| 189.894 | switch2 log | script,info networka duplicate-burst-secondary-long end |
| 189.898 | switch log | marker 'networka duplicate-burst-secondary-long end' written on switch1, switch2 |
