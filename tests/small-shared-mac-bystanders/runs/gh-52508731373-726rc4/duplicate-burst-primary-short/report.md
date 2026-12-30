# FAIL — duplicate-burst-primary-short

Measure host4-to-host5 traffic and LACP partner system IDs while host2 briefly sends host1's MAC through the MLAG primary. Compare the peer link after the 96-datagram burst with the streams on the two independent MLAG bonds.

- Step Only host1 sends from the shared MAC is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 20780 frames in 10 s, above the limit of 300, switch2:eth1: 20780 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline with one sender on the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline with one sender on the MLAG primary | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Host2 sends 96 datagrams through the MLAG primary | host1:bond0 → host3:bond0 | 5 s | 2 at one ping every 100 ms | 0 to 0.208994 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC | host1:bond0 → host3:bond0 | 0 s | 12 at one ping every 100 ms | 0 to 0.21184 s | fail |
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

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 68007 frames (34993 from 52:54:00:0a:1f:01, 33014 from 52:54:00:fc:9f:01), most in 10 s: 20780, from 14.553 s (Host2 sends 96 datagrams through the MLAG primary), most in 1 s: 5173 · fail: 20780 frames in 10 s, above the limit of 300.
- switch2:eth1 · 68006 frames (34993 from 52:54:00:0a:1f:01, 33013 from 52:54:00:fc:9f:01), most in 10 s: 20780, from 14.553 s (Host2 sends 96 datagrams through the MLAG primary), most in 1 s: 5173 · fail: 20780 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 351 samples, 0 unreachable, longest interval 0.500428 s.
- switch2 · 351 samples, 0 unreachable, longest interval 0.500629 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.235 | 3.765 | 178 | 127 |
| switch1 | ether2 | -0.235 | 3.765 | 23 | 19 |
| switch1 | ether3 | -0.235 | 3.765 | 51 | 44 |
| switch1 | ether4 | -0.235 | 3.765 | 16 | 5 |
| switch1 | ether5 | -0.235 | 3.765 | 52 | 44 |
| switch1 | ether6 | -0.235 | 3.765 | 52 | 43 |
| switch1 | ether7 | -0.235 | 3.765 | 52 | 43 |
| switch1 | bridge | -0.235 | 3.765 | 0 | 3 |
| switch1 | host1 | -0.235 | 3.765 | 51 | 44 |
| switch1 | host2 | -0.235 | 3.765 | 16 | 5 |
| switch1 | host3 | -0.235 | 3.765 | 52 | 44 |
| switch1 | host4 | -0.235 | 3.765 | 52 | 43 |
| switch1 | host5 | -0.235 | 3.765 | 52 | 43 |
| switch1 | lo | -0.235 | 3.765 | 1 | 1 |
| switch1 | mgmt | -0.235 | 3.765 | 180 | 124 |
| switch2 | ether1 | -0.234 | 3.766 | 193 | 139 |
| switch2 | ether2 | -0.234 | 3.766 | 19 | 23 |
| switch2 | ether3 | -0.234 | 3.766 | 11 | 5 |
| switch2 | ether4 | -0.234 | 3.766 | 10 | 6 |
| switch2 | ether5 | -0.234 | 3.766 | 11 | 5 |
| switch2 | ether6 | -0.234 | 3.766 | 48 | 42 |
| switch2 | ether7 | -0.234 | 3.766 | 48 | 42 |
| switch2 | bridge | -0.234 | 3.766 | 0 | 3 |
| switch2 | host1 | -0.234 | 3.766 | 11 | 5 |
| switch2 | host2 | -0.234 | 3.766 | 10 | 6 |
| switch2 | host3 | -0.234 | 3.766 | 11 | 5 |
| switch2 | host4 | -0.234 | 3.766 | 48 | 42 |
| switch2 | host5 | -0.234 | 3.766 | 48 | 42 |
| switch2 | lo | -0.234 | 3.766 | 1 | 1 |
| switch2 | mgmt | -0.234 | 3.766 | 196 | 136 |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.765 | 13.765 | 181 | 132 |
| switch1 | ether2 | 3.765 | 13.765 | 28 | 25 |
| switch1 | ether3 | 3.765 | 13.765 | 109 | 108 |
| switch1 | ether4 | 3.765 | 13.765 | 13 | 10 |
| switch1 | ether5 | 3.765 | 13.765 | 109 | 108 |
| switch1 | ether6 | 3.765 | 13.765 | 108 | 107 |
| switch1 | ether7 | 3.765 | 13.765 | 108 | 107 |
| switch1 | host1 | 3.765 | 13.765 | 109 | 108 |
| switch1 | host2 | 3.765 | 13.765 | 13 | 10 |
| switch1 | host3 | 3.765 | 13.765 | 109 | 108 |
| switch1 | host4 | 3.765 | 13.765 | 108 | 107 |
| switch1 | host5 | 3.765 | 13.765 | 108 | 107 |
| switch1 | mgmt | 3.765 | 13.765 | 181 | 131 |
| switch2 | ether1 | 3.766 | 13.766 | 177 | 128 |
| switch2 | ether2 | 3.766 | 13.766 | 25 | 28 |
| switch2 | ether3 | 3.766 | 13.766 | 11 | 10 |
| switch2 | ether4 | 3.766 | 13.766 | 10 | 11 |
| switch2 | ether5 | 3.766 | 13.766 | 11 | 10 |
| switch2 | ether6 | 3.766 | 13.766 | 107 | 106 |
| switch2 | ether7 | 3.766 | 13.766 | 107 | 106 |
| switch2 | host1 | 3.766 | 13.766 | 11 | 10 |
| switch2 | host2 | 3.766 | 13.766 | 10 | 11 |
| switch2 | host3 | 3.766 | 13.766 | 11 | 10 |
| switch2 | host4 | 3.766 | 13.766 | 107 | 106 |
| switch2 | host5 | 3.766 | 13.766 | 107 | 106 |
| switch2 | mgmt | 3.766 | 13.766 | 176 | 127 |

**Host2 sends 96 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.765 | 24.765 | 180 | 141 |
| switch1 | ether2 | 13.765 | 24.765 | 10143 | 10671 |
| switch1 | ether3 | 13.765 | 24.765 | 114 | 117 |
| switch1 | ether4 | 13.765 | 24.765 | 19 | 107 |
| switch1 | ether5 | 13.765 | 24.765 | 215 | 118 |
| switch1 | ether6 | 13.765 | 24.765 | 119 | 118 |
| switch1 | ether7 | 13.765 | 24.765 | 119 | 118 |
| switch1 | host1 | 13.765 | 24.765 | 114 | 117 |
| switch1 | host2 | 13.765 | 24.765 | 19 | 107 |
| switch1 | host3 | 13.765 | 24.765 | 215 | 118 |
| switch1 | host4 | 13.765 | 24.765 | 119 | 118 |
| switch1 | host5 | 13.765 | 24.765 | 119 | 118 |
| switch1 | mgmt | 13.765 | 24.765 | 181 | 141 |
| switch2 | ether1 | 13.766 | 24.766 | 179 | 136 |
| switch2 | ether2 | 13.766 | 24.766 | 10671 | 10143 |
| switch2 | ether3 | 13.766 | 24.766 | 14 | 11 |
| switch2 | ether4 | 13.766 | 24.766 | 11 | 18 |
| switch2 | ether5 | 13.766 | 24.766 | 12 | 11 |
| switch2 | ether6 | 13.766 | 24.766 | 118 | 117 |
| switch2 | ether7 | 13.766 | 24.766 | 118 | 117 |
| switch2 | host1 | 13.766 | 24.766 | 14 | 11 |
| switch2 | host2 | 13.766 | 24.766 | 11 | 18 |
| switch2 | host3 | 13.766 | 24.766 | 12 | 11 |
| switch2 | host4 | 13.766 | 24.766 | 118 | 117 |
| switch2 | host5 | 13.766 | 24.766 | 118 | 117 |
| switch2 | mgmt | 13.766 | 24.766 | 179 | 136 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.765 | 144.765 | 2093 | 1590 |
| switch1 | ether2 | 24.765 | 144.765 | 22795 | 24237 |
| switch1 | ether3 | 24.765 | 144.765 | 1274 | 1279 |
| switch1 | ether4 | 24.765 | 144.765 | 166 | 115 |
| switch1 | ether5 | 24.765 | 144.765 | 1298 | 1281 |
| switch1 | ether6 | 24.765 | 144.765 | 1301 | 1280 |
| switch1 | ether7 | 24.765 | 144.765 | 1301 | 1280 |
| switch1 | bridge | 24.765 | 144.765 | 4 | 16 |
| switch1 | host1 | 24.765 | 144.765 | 1274 | 1279 |
| switch1 | host2 | 24.765 | 144.765 | 166 | 115 |
| switch1 | host3 | 24.765 | 144.765 | 1298 | 1281 |
| switch1 | host4 | 24.765 | 144.765 | 1301 | 1280 |
| switch1 | host5 | 24.765 | 144.765 | 1301 | 1280 |
| switch1 | lo | 24.765 | 144.765 | 4 | 4 |
| switch1 | mgmt | 24.765 | 144.765 | 2099 | 1596 |
| switch2 | ether1 | 24.766 | 144.766 | 2159 | 1540 |
| switch2 | ether2 | 24.766 | 144.766 | 24237 | 22795 |
| switch2 | ether3 | 24.766 | 144.766 | 144 | 118 |
| switch2 | ether4 | 24.766 | 144.766 | 131 | 141 |
| switch2 | ether5 | 24.766 | 144.766 | 133 | 117 |
| switch2 | ether6 | 24.766 | 144.766 | 1278 | 1262 |
| switch2 | ether7 | 24.766 | 144.766 | 1278 | 1262 |
| switch2 | bridge | 24.766 | 144.766 | 4 | 16 |
| switch2 | host1 | 24.766 | 144.766 | 144 | 118 |
| switch2 | host2 | 24.766 | 144.766 | 131 | 141 |
| switch2 | host3 | 24.766 | 144.766 | 133 | 117 |
| switch2 | host4 | 24.766 | 144.766 | 1278 | 1262 |
| switch2 | host5 | 24.766 | 144.766 | 1278 | 1262 |
| switch2 | lo | 24.766 | 144.766 | 4 | 4 |
| switch2 | mgmt | 24.766 | 144.766 | 2166 | 1546 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.765 | 174.765 | 525 | 392 |
| switch1 | ether2 | 144.765 | 174.765 | 75 | 75 |
| switch1 | ether3 | 144.765 | 174.765 | 320 | 317 |
| switch1 | ether4 | 144.765 | 174.765 | 32 | 29 |
| switch1 | ether5 | 144.765 | 174.765 | 320 | 317 |
| switch1 | ether6 | 144.765 | 174.765 | 320 | 317 |
| switch1 | ether7 | 144.765 | 174.765 | 320 | 317 |
| switch1 | bridge | 144.765 | 174.765 | 0 | 3 |
| switch1 | host1 | 144.765 | 174.765 | 320 | 317 |
| switch1 | host2 | 144.765 | 174.765 | 32 | 29 |
| switch1 | host3 | 144.765 | 174.765 | 320 | 317 |
| switch1 | host4 | 144.765 | 174.765 | 320 | 317 |
| switch1 | host5 | 144.765 | 174.765 | 320 | 317 |
| switch1 | lo | 144.765 | 174.765 | 1 | 1 |
| switch1 | mgmt | 144.765 | 174.765 | 527 | 394 |
| switch2 | ether1 | 144.766 | 174.766 | 542 | 387 |
| switch2 | ether2 | 144.766 | 174.766 | 75 | 75 |
| switch2 | ether3 | 144.766 | 174.766 | 32 | 29 |
| switch2 | ether4 | 144.766 | 174.766 | 32 | 29 |
| switch2 | ether5 | 144.766 | 174.766 | 32 | 29 |
| switch2 | ether6 | 144.766 | 174.766 | 320 | 317 |
| switch2 | ether7 | 144.766 | 174.766 | 320 | 317 |
| switch2 | bridge | 144.766 | 174.766 | 0 | 3 |
| switch2 | host1 | 144.766 | 174.766 | 32 | 29 |
| switch2 | host2 | 144.766 | 174.766 | 32 | 29 |
| switch2 | host3 | 144.766 | 174.766 | 32 | 29 |
| switch2 | host4 | 144.766 | 174.766 | 320 | 317 |
| switch2 | host5 | 144.766 | 174.766 | 320 | 317 |
| switch2 | lo | 144.766 | 174.766 | 1 | 1 |
| switch2 | mgmt | 144.766 | 174.766 | 544 | 389 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 877 samples, 0 unreachable, longest interval 0.203544 s.
- host5 · 877 samples, 0 unreachable, longest interval 0.20279 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.033 | 4.170 | 44 | 49 |
| host4 | eth2 | -0.033 | 4.170 | 44 | 49 |
| host5 | eth1 | -0.034 | 4.169 | 44 | 49 |
| host5 | eth2 | -0.034 | 4.169 | 44 | 49 |

**Baseline with one sender on the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 4.170 | 14.175 | 106 | 108 |
| host4 | eth2 | 4.170 | 14.175 | 105 | 106 |
| host5 | eth1 | 4.169 | 14.174 | 106 | 108 |
| host5 | eth2 | 4.169 | 14.174 | 105 | 106 |

**Host2 sends 96 datagrams through the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 14.175 | 25.184 | 118 | 119 |
| host4 | eth2 | 14.175 | 25.184 | 117 | 118 |
| host5 | eth1 | 14.174 | 25.184 | 118 | 119 |
| host5 | eth2 | 14.174 | 25.184 | 117 | 118 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 25.184 | 145.046 | 1279 | 1300 |
| host4 | eth2 | 25.184 | 145.046 | 1261 | 1277 |
| host5 | eth1 | 25.184 | 145.045 | 1279 | 1300 |
| host5 | eth2 | 25.184 | 145.045 | 1261 | 1277 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 145.046 | 175.061 | 318 | 321 |
| host4 | eth2 | 145.046 | 175.061 | 318 | 321 |
| host5 | eth1 | 145.045 | 175.060 | 317 | 320 |
| host5 | eth2 | 145.045 | 175.060 | 317 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.194 | test | duplicate-burst-primary-short started in lab small-shared-mac-bystanders |
| -0.549 | state | lab state before the test, try 1: pass |
| -0.519 | switch1 log | script,info networka duplicate-burst-primary-short start |
| -0.493 | switch2 log | script,info networka duplicate-burst-primary-short start |
| -0.491 | switch log | marker 'networka duplicate-burst-primary-short start' written on switch1, switch2 |
| -0.236 | state | check before the steps: pass |
| -0.236 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.236 | state | Both switches run with spanning tree off. pass |
| -0.236 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.236 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.236 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.235 | state | watching MLAG state on switch1, switch2 |
| -0.235 | state | watching host bonds on host4, host5 |
| -0.235 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.234 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.234 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:fc:9f:06 |
| -0.234 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:fc:9f:06 |
| -0.233 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:fc:9f:05 |
| -0.233 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:fc:9f:05 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:eth1 |
| -0.065 | capture | started at host2:shared-mac |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at host4:bond0 |
| -0.065 | capture | started at host4:eth1 |
| -0.065 | capture | started at host4:eth2 |
| -0.065 | capture | started at host5:bond0 |
| -0.065 | capture | started at host5:eth1 |
| -0.065 | capture | started at host5:eth2 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch1:eth2 |
| -0.065 | capture | started at switch1:eth3 |
| -0.065 | capture | started at switch2:eth1 |
| -0.065 | capture | started at switch2:eth3 |
| -0.010 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.006 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.176 | quiet window | clean |
| 4.176 | step | Baseline with one sender on the MLAG primary |
| 14.177 | step | Host2 sends 96 datagrams through the MLAG primary |
| 16.009 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 21.001 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 25.216 | step | Only host1 sends from the shared MAC |
| 28.072 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 30.152 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 32.233 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 39.097 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 39.408 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.212 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 40.344 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 48.041 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 48.352 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 48.664 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 50.329 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 52.513 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 56.361 | host1-to-host3 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host1:eth1 1 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 1 of 1; lost replies seen at host1:eth1 0 of 1, host4:eth1 0 of 1, host4:eth2 0 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1, switch1:eth2 0 of 1 |
| 56.511 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 56.512 | switch1 log | bridge,warning "bridge" peer link down |
| 56.536 | switch2 log | bridge,warning "bridge" peer disconnected |
| 56.536 | switch2 log | bridge,warning "bridge" peer link down |
| 56.600 | host5 eth2 | partner system 52:54:00:fc:9f:06 → 52:54:00:0a:1f:06; between 56.400 and 56.655 s |
| 56.603 | host4 eth2 | partner system 52:54:00:fc:9f:05 → 52:54:00:0a:1f:05; between 56.402 and 56.668 s |
| 56.765 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 56.766 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 56.800 | host5 eth2 | aggregator 1 → 2, eligible yes → no; between 56.600 and 56.855 s |
| 56.803 | host4 eth2 | aggregator 1 → 2, eligible yes → no; between 56.602 and 56.857 s |
| 57.601 | host5 eth2 | aggregator 2 → 1, partner system 52:54:00:0a:1f:06 → 52:54:00:fc:9f:06; between 57.400 and 57.656 s |
| 57.603 | host4 eth2 | aggregator 2 → 1, partner system 52:54:00:0a:1f:05 → 52:54:00:fc:9f:05; between 57.402 and 57.657 s |
| 57.765 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 57.766 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 58.001 | host5 eth2 | eligible no → yes; between 57.800 and 58.046 s |
| 58.003 | host4 eth2 | eligible no → yes; between 57.803 and 58.068 s |
| 145.216 | step | Only host1 sends from the shared MAC, last 30 s |
| 175.217 | state | MLAG-state sampling stopped |
| 175.217 | state | host-bond sampling stopped |
| 175.217 | steps | last step ended |
| 176.103 | state | check after the steps: pass |
| 176.103 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 176.103 | state | Both switches run with spanning tree off. pass |
| 176.103 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 176.103 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 176.103 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 176.103 | streams | measurement ended; captures wait for final replies |
| 176.619 | stopped | captures and streams stopped |
| 176.657 | switch1 log | script,info networka duplicate-burst-primary-short end |
| 176.698 | switch2 log | script,info networka duplicate-burst-primary-short end |
| 176.706 | switch log | marker 'networka duplicate-burst-primary-short end' written on switch1, switch2 |
