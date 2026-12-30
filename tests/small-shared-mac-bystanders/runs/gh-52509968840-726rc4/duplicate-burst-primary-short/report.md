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
- switch1:eth1 · 928 frames (464 from 52:54:00:a6:88:01, 464 from 52:54:00:f4:86:01), most in 10 s: 134, from 12.9569 s (Baseline with one sender on the MLAG primary), most in 1 s: 84 · pass.
- switch2:eth1 · 928 frames (464 from 52:54:00:a6:88:01, 464 from 52:54:00:f4:86:01), most in 10 s: 134, from 12.9569 s (Baseline with one sender on the MLAG primary), most in 1 s: 84 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 351 samples, 0 unreachable, longest interval 0.500117 s.
- switch2 · 351 samples, 0 unreachable, longest interval 0.500336 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.177 | 3.823 | 101 | 73 |
| switch1 | ether2 | -0.177 | 3.823 | 19 | 15 |
| switch1 | ether3 | -0.177 | 3.823 | 50 | 43 |
| switch1 | ether4 | -0.177 | 3.823 | 14 | 4 |
| switch1 | ether5 | -0.177 | 3.823 | 50 | 43 |
| switch1 | ether6 | -0.177 | 3.823 | 50 | 42 |
| switch1 | ether7 | -0.177 | 3.823 | 50 | 42 |
| switch1 | bridge | -0.177 | 3.823 | 0 | 3 |
| switch1 | host1 | -0.177 | 3.823 | 50 | 43 |
| switch1 | host2 | -0.177 | 3.823 | 14 | 4 |
| switch1 | host3 | -0.177 | 3.823 | 50 | 43 |
| switch1 | host4 | -0.177 | 3.823 | 50 | 42 |
| switch1 | host5 | -0.177 | 3.823 | 50 | 42 |
| switch1 | lo | -0.177 | 3.823 | 1 | 1 |
| switch1 | mgmt | -0.177 | 3.823 | 103 | 75 |
| switch2 | ether1 | -0.177 | 3.823 | 194 | 132 |
| switch2 | ether2 | -0.177 | 3.823 | 17 | 21 |
| switch2 | ether3 | -0.177 | 3.823 | 11 | 4 |
| switch2 | ether4 | -0.177 | 3.823 | 9 | 6 |
| switch2 | ether5 | -0.177 | 3.823 | 11 | 4 |
| switch2 | ether6 | -0.177 | 3.823 | 48 | 41 |
| switch2 | ether7 | -0.177 | 3.823 | 48 | 41 |
| switch2 | bridge | -0.177 | 3.823 | 0 | 3 |
| switch2 | host1 | -0.177 | 3.823 | 11 | 4 |
| switch2 | host2 | -0.177 | 3.823 | 9 | 6 |
| switch2 | host3 | -0.177 | 3.823 | 11 | 4 |
| switch2 | host4 | -0.177 | 3.823 | 48 | 41 |
| switch2 | host5 | -0.177 | 3.823 | 48 | 41 |
| switch2 | lo | -0.177 | 3.823 | 1 | 1 |
| switch2 | mgmt | -0.177 | 3.823 | 196 | 129 |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.823 | 13.823 | 176 | 125 |
| switch1 | ether2 | 3.823 | 13.823 | 28 | 25 |
| switch1 | ether3 | 3.823 | 13.823 | 109 | 108 |
| switch1 | ether4 | 3.823 | 13.823 | 13 | 10 |
| switch1 | ether5 | 3.823 | 13.823 | 109 | 108 |
| switch1 | ether6 | 3.823 | 13.823 | 108 | 107 |
| switch1 | ether7 | 3.823 | 13.823 | 108 | 107 |
| switch1 | host1 | 3.823 | 13.823 | 109 | 108 |
| switch1 | host2 | 3.823 | 13.823 | 13 | 10 |
| switch1 | host3 | 3.823 | 13.823 | 109 | 108 |
| switch1 | host4 | 3.823 | 13.823 | 108 | 107 |
| switch1 | host5 | 3.823 | 13.823 | 108 | 107 |
| switch1 | mgmt | 3.823 | 13.823 | 176 | 125 |
| switch2 | ether1 | 3.823 | 13.823 | 177 | 119 |
| switch2 | ether2 | 3.823 | 13.823 | 25 | 28 |
| switch2 | ether3 | 3.823 | 13.823 | 10 | 10 |
| switch2 | ether4 | 3.823 | 13.823 | 9 | 11 |
| switch2 | ether5 | 3.823 | 13.823 | 10 | 10 |
| switch2 | ether6 | 3.823 | 13.823 | 106 | 107 |
| switch2 | ether7 | 3.823 | 13.823 | 106 | 106 |
| switch2 | host1 | 3.823 | 13.823 | 10 | 10 |
| switch2 | host2 | 3.823 | 13.823 | 9 | 11 |
| switch2 | host3 | 3.823 | 13.823 | 10 | 10 |
| switch2 | host4 | 3.823 | 13.823 | 106 | 107 |
| switch2 | host5 | 3.823 | 13.823 | 106 | 106 |
| switch2 | mgmt | 3.823 | 13.823 | 177 | 119 |

**Host2 sends 96 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.823 | 24.823 | 194 | 133 |
| switch1 | ether2 | 13.823 | 24.823 | 69 | 67 |
| switch1 | ether3 | 13.823 | 24.823 | 118 | 118 |
| switch1 | ether4 | 13.823 | 24.823 | 13 | 106 |
| switch1 | ether5 | 13.823 | 24.823 | 214 | 118 |
| switch1 | ether6 | 13.823 | 24.823 | 119 | 117 |
| switch1 | ether7 | 13.823 | 24.823 | 118 | 118 |
| switch1 | host1 | 13.823 | 24.823 | 118 | 118 |
| switch1 | host2 | 13.823 | 24.823 | 13 | 106 |
| switch1 | host3 | 13.823 | 24.823 | 214 | 118 |
| switch1 | host4 | 13.823 | 24.823 | 119 | 117 |
| switch1 | host5 | 13.823 | 24.823 | 118 | 118 |
| switch1 | mgmt | 13.823 | 24.823 | 194 | 132 |
| switch2 | ether1 | 13.823 | 24.823 | 193 | 132 |
| switch2 | ether2 | 13.823 | 24.823 | 67 | 69 |
| switch2 | ether3 | 13.823 | 24.823 | 11 | 11 |
| switch2 | ether4 | 13.823 | 24.823 | 10 | 11 |
| switch2 | ether5 | 13.823 | 24.823 | 11 | 11 |
| switch2 | ether6 | 13.823 | 24.823 | 117 | 116 |
| switch2 | ether7 | 13.823 | 24.823 | 117 | 117 |
| switch2 | host1 | 13.823 | 24.823 | 11 | 11 |
| switch2 | host2 | 13.823 | 24.823 | 10 | 11 |
| switch2 | host3 | 13.823 | 24.823 | 11 | 11 |
| switch2 | host4 | 13.823 | 24.823 | 117 | 116 |
| switch2 | host5 | 13.823 | 24.823 | 117 | 117 |
| switch2 | mgmt | 13.823 | 24.823 | 193 | 131 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.823 | 144.823 | 2120 | 1441 |
| switch1 | ether2 | 24.823 | 144.823 | 313 | 306 |
| switch1 | ether3 | 24.823 | 144.823 | 1295 | 1276 |
| switch1 | ether4 | 24.823 | 144.823 | 138 | 116 |
| switch1 | ether5 | 24.823 | 144.823 | 1295 | 1276 |
| switch1 | ether6 | 24.823 | 144.823 | 1289 | 1272 |
| switch1 | ether7 | 24.823 | 144.823 | 1290 | 1271 |
| switch1 | bridge | 24.823 | 144.823 | 0 | 12 |
| switch1 | host1 | 24.823 | 144.823 | 1295 | 1276 |
| switch1 | host2 | 24.823 | 144.823 | 138 | 116 |
| switch1 | host3 | 24.823 | 144.823 | 1295 | 1276 |
| switch1 | host4 | 24.823 | 144.823 | 1289 | 1272 |
| switch1 | host5 | 24.823 | 144.823 | 1290 | 1271 |
| switch1 | lo | 24.823 | 144.823 | 4 | 4 |
| switch1 | mgmt | 24.823 | 144.823 | 2128 | 1448 |
| switch2 | ether1 | 24.823 | 144.823 | 2136 | 1479 |
| switch2 | ether2 | 24.823 | 144.823 | 306 | 313 |
| switch2 | ether3 | 24.823 | 144.823 | 131 | 115 |
| switch2 | ether4 | 24.823 | 144.823 | 129 | 118 |
| switch2 | ether5 | 24.823 | 144.823 | 131 | 115 |
| switch2 | ether6 | 24.823 | 144.823 | 1285 | 1269 |
| switch2 | ether7 | 24.823 | 144.823 | 1285 | 1269 |
| switch2 | bridge | 24.823 | 144.823 | 0 | 12 |
| switch2 | host1 | 24.823 | 144.823 | 131 | 115 |
| switch2 | host2 | 24.823 | 144.823 | 129 | 118 |
| switch2 | host3 | 24.823 | 144.823 | 131 | 115 |
| switch2 | host4 | 24.823 | 144.823 | 1285 | 1269 |
| switch2 | host5 | 24.823 | 144.823 | 1285 | 1269 |
| switch2 | lo | 24.823 | 144.823 | 4 | 4 |
| switch2 | mgmt | 24.823 | 144.823 | 2144 | 1486 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.823 | 174.823 | 523 | 354 |
| switch1 | ether2 | 144.823 | 174.823 | 76 | 76 |
| switch1 | ether3 | 144.823 | 174.823 | 322 | 319 |
| switch1 | ether4 | 144.823 | 174.823 | 33 | 28 |
| switch1 | ether5 | 144.823 | 174.823 | 322 | 319 |
| switch1 | ether6 | 144.823 | 174.823 | 321 | 318 |
| switch1 | ether7 | 144.823 | 174.823 | 321 | 318 |
| switch1 | bridge | 144.823 | 174.823 | 0 | 3 |
| switch1 | host1 | 144.823 | 174.823 | 322 | 319 |
| switch1 | host2 | 144.823 | 174.823 | 33 | 28 |
| switch1 | host3 | 144.823 | 174.823 | 322 | 319 |
| switch1 | host4 | 144.823 | 174.823 | 321 | 318 |
| switch1 | host5 | 144.823 | 174.823 | 321 | 318 |
| switch1 | lo | 144.823 | 174.823 | 1 | 1 |
| switch1 | mgmt | 144.823 | 174.823 | 525 | 356 |
| switch2 | ether1 | 144.823 | 174.823 | 528 | 373 |
| switch2 | ether2 | 144.823 | 174.823 | 76 | 76 |
| switch2 | ether3 | 144.823 | 174.823 | 32 | 29 |
| switch2 | ether4 | 144.823 | 174.823 | 32 | 28 |
| switch2 | ether5 | 144.823 | 174.823 | 32 | 29 |
| switch2 | ether6 | 144.823 | 174.823 | 321 | 318 |
| switch2 | ether7 | 144.823 | 174.823 | 321 | 318 |
| switch2 | bridge | 144.823 | 174.823 | 0 | 3 |
| switch2 | host1 | 144.823 | 174.823 | 32 | 29 |
| switch2 | host2 | 144.823 | 174.823 | 32 | 28 |
| switch2 | host3 | 144.823 | 174.823 | 32 | 29 |
| switch2 | host4 | 144.823 | 174.823 | 321 | 318 |
| switch2 | host5 | 144.823 | 174.823 | 321 | 318 |
| switch2 | lo | 144.823 | 174.823 | 1 | 1 |
| switch2 | mgmt | 144.823 | 174.823 | 530 | 375 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 877 samples, 0 unreachable, longest interval 0.200464 s.
- host5 · 877 samples, 0 unreachable, longest interval 0.200236 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.176 | 4.026 | 45 | 50 |
| host4 | eth2 | -0.176 | 4.026 | 44 | 50 |
| host5 | eth1 | -0.176 | 4.026 | 44 | 51 |
| host5 | eth2 | -0.176 | 4.026 | 44 | 50 |

**Baseline with one sender on the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 4.026 | 14.031 | 106 | 108 |
| host4 | eth2 | 4.026 | 14.031 | 105 | 106 |
| host5 | eth1 | 4.026 | 14.030 | 106 | 108 |
| host5 | eth2 | 4.026 | 14.030 | 105 | 106 |

**Host2 sends 96 datagrams through the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 14.031 | 25.036 | 117 | 119 |
| host4 | eth2 | 14.031 | 25.036 | 117 | 117 |
| host5 | eth1 | 14.030 | 25.035 | 118 | 118 |
| host5 | eth2 | 14.030 | 25.035 | 117 | 117 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 25.036 | 145.090 | 1272 | 1289 |
| host4 | eth2 | 25.036 | 145.090 | 1269 | 1285 |
| host5 | eth1 | 25.035 | 145.090 | 1271 | 1290 |
| host5 | eth2 | 25.035 | 145.090 | 1269 | 1285 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 145.090 | 175.104 | 318 | 321 |
| host4 | eth2 | 145.090 | 175.104 | 318 | 321 |
| host5 | eth1 | 145.090 | 175.104 | 318 | 321 |
| host5 | eth2 | 145.090 | 175.104 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.088 | test | duplicate-burst-primary-short started in lab small-shared-mac-bystanders |
| -0.494 | state | lab state before the test, try 1: pass |
| -0.464 | switch1 log | script,info networka duplicate-burst-primary-short start |
| -0.427 | switch2 log | script,info networka duplicate-burst-primary-short start |
| -0.418 | switch log | marker 'networka duplicate-burst-primary-short start' written on switch1, switch2 |
| -0.178 | state | check before the steps: pass |
| -0.178 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.178 | state | Both switches run with spanning tree off. pass |
| -0.178 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| -0.178 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.178 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.177 | state | watching MLAG state on switch1, switch2 |
| -0.177 | state | watching host bonds on host4, host5 |
| -0.177 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.177 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.176 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f4:86:06 |
| -0.176 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f4:86:06 |
| -0.176 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f4:86:05 |
| -0.176 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:f4:86:05 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host2:shared-mac |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host4:bond0 |
| -0.061 | capture | started at host4:eth1 |
| -0.061 | capture | started at host4:eth2 |
| -0.061 | capture | started at host5:bond0 |
| -0.061 | capture | started at host5:eth1 |
| -0.061 | capture | started at host5:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch1:eth2 |
| -0.061 | capture | started at switch1:eth3 |
| -0.061 | capture | started at switch2:eth1 |
| -0.061 | capture | started at switch2:eth3 |
| -0.008 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.005 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.071 | quiet window | clean |
| 4.071 | step | Baseline with one sender on the MLAG primary |
| 14.071 | step | Host2 sends 96 datagrams through the MLAG primary |
| 25.105 | step | Only host1 sends from the shared MAC |
| 145.105 | step | Only host1 sends from the shared MAC, last 30 s |
| 175.106 | state | MLAG-state sampling stopped |
| 175.168 | state | host-bond sampling stopped |
| 175.168 | steps | last step ended |
| 176.053 | state | check after the steps: pass |
| 176.053 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 176.053 | state | Both switches run with spanning tree off. pass |
| 176.053 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| 176.053 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 176.053 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 176.053 | streams | measurement ended; captures wait for final replies |
| 176.566 | stopped | captures and streams stopped |
| 176.600 | switch1 log | script,info networka duplicate-burst-primary-short end |
| 176.643 | switch2 log | script,info networka duplicate-burst-primary-short end |
| 176.652 | switch log | marker 'networka duplicate-burst-primary-short end' written on switch1, switch2 |
