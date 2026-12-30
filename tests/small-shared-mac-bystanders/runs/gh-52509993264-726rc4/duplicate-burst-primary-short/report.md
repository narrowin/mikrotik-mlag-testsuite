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
- switch1:eth1 · 918 frames (459 from 52:54:00:01:a0:01, 459 from 52:54:00:9c:ca:01), most in 10 s: 124, from 6.04148 s (Baseline with one sender on the MLAG primary), most in 1 s: 80 · pass.
- switch2:eth1 · 918 frames (459 from 52:54:00:01:a0:01, 459 from 52:54:00:9c:ca:01), most in 10 s: 124, from 6.04148 s (Baseline with one sender on the MLAG primary), most in 1 s: 80 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 351 samples, 0 unreachable, longest interval 0.500715 s.
- switch2 · 351 samples, 0 unreachable, longest interval 0.500886 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.133 | 3.867 | 194 | 138 |
| switch1 | ether2 | -0.133 | 3.867 | 20 | 16 |
| switch1 | ether3 | -0.133 | 3.867 | 52 | 45 |
| switch1 | ether4 | -0.133 | 3.867 | 15 | 5 |
| switch1 | ether5 | -0.133 | 3.867 | 52 | 45 |
| switch1 | ether6 | -0.133 | 3.867 | 52 | 44 |
| switch1 | ether7 | -0.133 | 3.867 | 52 | 44 |
| switch1 | bridge | -0.133 | 3.867 | 0 | 3 |
| switch1 | host1 | -0.133 | 3.867 | 52 | 45 |
| switch1 | host2 | -0.133 | 3.867 | 15 | 5 |
| switch1 | host3 | -0.133 | 3.867 | 52 | 45 |
| switch1 | host4 | -0.133 | 3.867 | 52 | 44 |
| switch1 | host5 | -0.133 | 3.867 | 52 | 44 |
| switch1 | lo | -0.133 | 3.867 | 1 | 1 |
| switch1 | mgmt | -0.133 | 3.867 | 197 | 135 |
| switch2 | ether1 | -0.133 | 3.868 | 173 | 126 |
| switch2 | ether2 | -0.133 | 3.868 | 16 | 20 |
| switch2 | ether3 | -0.133 | 3.868 | 11 | 5 |
| switch2 | ether4 | -0.133 | 3.868 | 10 | 6 |
| switch2 | ether5 | -0.133 | 3.868 | 11 | 5 |
| switch2 | ether6 | -0.133 | 3.868 | 49 | 43 |
| switch2 | ether7 | -0.133 | 3.868 | 49 | 43 |
| switch2 | bridge | -0.133 | 3.868 | 0 | 3 |
| switch2 | host1 | -0.133 | 3.868 | 11 | 5 |
| switch2 | host2 | -0.133 | 3.868 | 10 | 6 |
| switch2 | host3 | -0.133 | 3.868 | 11 | 5 |
| switch2 | host4 | -0.133 | 3.868 | 49 | 43 |
| switch2 | host5 | -0.133 | 3.868 | 49 | 43 |
| switch2 | lo | -0.133 | 3.868 | 1 | 1 |
| switch2 | mgmt | -0.133 | 3.868 | 175 | 123 |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.867 | 13.867 | 187 | 138 |
| switch1 | ether2 | 3.867 | 13.867 | 28 | 25 |
| switch1 | ether3 | 3.867 | 13.867 | 110 | 108 |
| switch1 | ether4 | 3.867 | 13.867 | 14 | 10 |
| switch1 | ether5 | 3.867 | 13.867 | 109 | 108 |
| switch1 | ether6 | 3.867 | 13.867 | 109 | 107 |
| switch1 | ether7 | 3.867 | 13.867 | 109 | 107 |
| switch1 | host1 | 3.867 | 13.867 | 110 | 108 |
| switch1 | host2 | 3.867 | 13.867 | 14 | 10 |
| switch1 | host3 | 3.867 | 13.867 | 109 | 108 |
| switch1 | host4 | 3.867 | 13.867 | 109 | 107 |
| switch1 | host5 | 3.867 | 13.867 | 109 | 107 |
| switch1 | mgmt | 3.867 | 13.867 | 186 | 137 |
| switch2 | ether1 | 3.868 | 13.868 | 178 | 132 |
| switch2 | ether2 | 3.868 | 13.868 | 25 | 28 |
| switch2 | ether3 | 3.868 | 13.868 | 11 | 10 |
| switch2 | ether4 | 3.868 | 13.868 | 10 | 11 |
| switch2 | ether5 | 3.868 | 13.868 | 10 | 10 |
| switch2 | ether6 | 3.868 | 13.868 | 107 | 106 |
| switch2 | ether7 | 3.868 | 13.868 | 107 | 106 |
| switch2 | host1 | 3.868 | 13.868 | 11 | 10 |
| switch2 | host2 | 3.868 | 13.868 | 10 | 11 |
| switch2 | host3 | 3.868 | 13.868 | 10 | 10 |
| switch2 | host4 | 3.868 | 13.868 | 107 | 106 |
| switch2 | host5 | 3.868 | 13.868 | 107 | 106 |
| switch2 | mgmt | 3.868 | 13.868 | 178 | 131 |

**Host2 sends 96 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.867 | 24.867 | 204 | 148 |
| switch1 | ether2 | 13.867 | 24.867 | 65 | 63 |
| switch1 | ether3 | 13.867 | 24.867 | 119 | 117 |
| switch1 | ether4 | 13.867 | 24.867 | 12 | 106 |
| switch1 | ether5 | 13.867 | 24.867 | 215 | 118 |
| switch1 | ether6 | 13.867 | 24.867 | 117 | 117 |
| switch1 | ether7 | 13.867 | 24.867 | 117 | 117 |
| switch1 | host1 | 13.867 | 24.867 | 119 | 117 |
| switch1 | host2 | 13.867 | 24.867 | 12 | 106 |
| switch1 | host3 | 13.867 | 24.867 | 215 | 118 |
| switch1 | host4 | 13.867 | 24.867 | 117 | 117 |
| switch1 | host5 | 13.867 | 24.867 | 117 | 117 |
| switch1 | mgmt | 13.867 | 24.867 | 204 | 148 |
| switch2 | ether1 | 13.868 | 24.868 | 200 | 141 |
| switch2 | ether2 | 13.868 | 24.868 | 63 | 65 |
| switch2 | ether3 | 13.868 | 24.868 | 10 | 10 |
| switch2 | ether4 | 13.868 | 24.868 | 9 | 11 |
| switch2 | ether5 | 13.868 | 24.868 | 11 | 10 |
| switch2 | ether6 | 13.868 | 24.868 | 116 | 116 |
| switch2 | ether7 | 13.868 | 24.868 | 116 | 116 |
| switch2 | host1 | 13.868 | 24.868 | 10 | 10 |
| switch2 | host2 | 13.868 | 24.868 | 9 | 11 |
| switch2 | host3 | 13.868 | 24.868 | 11 | 10 |
| switch2 | host4 | 13.868 | 24.868 | 116 | 116 |
| switch2 | host5 | 13.868 | 24.868 | 116 | 116 |
| switch2 | mgmt | 13.868 | 24.868 | 200 | 141 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.867 | 144.867 | 2196 | 1554 |
| switch1 | ether2 | 24.867 | 144.867 | 313 | 306 |
| switch1 | ether3 | 24.867 | 144.867 | 1298 | 1281 |
| switch1 | ether4 | 24.867 | 144.867 | 139 | 116 |
| switch1 | ether5 | 24.867 | 144.867 | 1298 | 1280 |
| switch1 | ether6 | 24.867 | 144.867 | 1291 | 1272 |
| switch1 | ether7 | 24.867 | 144.867 | 1291 | 1272 |
| switch1 | bridge | 24.867 | 144.867 | 0 | 12 |
| switch1 | host1 | 24.867 | 144.867 | 1298 | 1281 |
| switch1 | host2 | 24.867 | 144.867 | 139 | 116 |
| switch1 | host3 | 24.867 | 144.867 | 1298 | 1280 |
| switch1 | host4 | 24.867 | 144.867 | 1291 | 1272 |
| switch1 | host5 | 24.867 | 144.867 | 1291 | 1272 |
| switch1 | lo | 24.867 | 144.867 | 4 | 4 |
| switch1 | mgmt | 24.867 | 144.867 | 2204 | 1561 |
| switch2 | ether1 | 24.868 | 144.868 | 2193 | 1557 |
| switch2 | ether2 | 24.868 | 144.868 | 306 | 313 |
| switch2 | ether3 | 24.868 | 144.868 | 132 | 116 |
| switch2 | ether4 | 24.868 | 144.868 | 130 | 118 |
| switch2 | ether5 | 24.868 | 144.868 | 131 | 116 |
| switch2 | ether6 | 24.868 | 144.868 | 1286 | 1270 |
| switch2 | ether7 | 24.868 | 144.868 | 1286 | 1270 |
| switch2 | bridge | 24.868 | 144.868 | 0 | 12 |
| switch2 | host1 | 24.868 | 144.868 | 132 | 116 |
| switch2 | host2 | 24.868 | 144.868 | 130 | 118 |
| switch2 | host3 | 24.868 | 144.868 | 131 | 116 |
| switch2 | host4 | 24.868 | 144.868 | 1286 | 1270 |
| switch2 | host5 | 24.868 | 144.868 | 1286 | 1270 |
| switch2 | lo | 24.868 | 144.868 | 4 | 4 |
| switch2 | mgmt | 24.868 | 144.868 | 2201 | 1564 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.867 | 174.867 | 537 | 381 |
| switch1 | ether2 | 144.867 | 174.867 | 76 | 76 |
| switch1 | ether3 | 144.867 | 174.867 | 322 | 319 |
| switch1 | ether4 | 144.867 | 174.867 | 32 | 29 |
| switch1 | ether5 | 144.867 | 174.867 | 322 | 318 |
| switch1 | ether6 | 144.867 | 174.867 | 320 | 317 |
| switch1 | ether7 | 144.867 | 174.867 | 320 | 317 |
| switch1 | bridge | 144.867 | 174.867 | 0 | 3 |
| switch1 | host1 | 144.867 | 174.867 | 322 | 319 |
| switch1 | host2 | 144.867 | 174.867 | 32 | 29 |
| switch1 | host3 | 144.867 | 174.867 | 322 | 318 |
| switch1 | host4 | 144.867 | 174.867 | 320 | 317 |
| switch1 | host5 | 144.867 | 174.867 | 320 | 317 |
| switch1 | lo | 144.867 | 174.867 | 1 | 1 |
| switch1 | mgmt | 144.867 | 174.867 | 539 | 383 |
| switch2 | ether1 | 144.868 | 174.868 | 538 | 377 |
| switch2 | ether2 | 144.868 | 174.868 | 76 | 76 |
| switch2 | ether3 | 144.868 | 174.868 | 32 | 29 |
| switch2 | ether4 | 144.868 | 174.868 | 32 | 29 |
| switch2 | ether5 | 144.868 | 174.868 | 33 | 28 |
| switch2 | ether6 | 144.868 | 174.868 | 320 | 317 |
| switch2 | ether7 | 144.868 | 174.868 | 320 | 317 |
| switch2 | bridge | 144.868 | 174.868 | 0 | 3 |
| switch2 | host1 | 144.868 | 174.868 | 32 | 29 |
| switch2 | host2 | 144.868 | 174.868 | 32 | 29 |
| switch2 | host3 | 144.868 | 174.868 | 33 | 28 |
| switch2 | host4 | 144.868 | 174.868 | 320 | 317 |
| switch2 | host5 | 144.868 | 174.868 | 320 | 317 |
| switch2 | lo | 144.868 | 174.868 | 1 | 1 |
| switch2 | mgmt | 144.868 | 174.868 | 540 | 379 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 877 samples, 0 unreachable, longest interval 0.200656 s.
- host5 · 877 samples, 0 unreachable, longest interval 0.201047 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.132 | 4.070 | 44 | 51 |
| host4 | eth2 | -0.132 | 4.070 | 44 | 49 |
| host5 | eth1 | -0.132 | 4.071 | 44 | 51 |
| host5 | eth2 | -0.132 | 4.071 | 44 | 49 |

**Baseline with one sender on the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 4.070 | 14.075 | 107 | 108 |
| host4 | eth2 | 4.070 | 14.075 | 106 | 106 |
| host5 | eth1 | 4.071 | 14.075 | 107 | 108 |
| host5 | eth2 | 4.071 | 14.075 | 106 | 106 |

**Host2 sends 96 datagrams through the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 14.075 | 25.080 | 118 | 118 |
| host4 | eth2 | 14.075 | 25.080 | 117 | 117 |
| host5 | eth1 | 14.075 | 25.080 | 118 | 118 |
| host5 | eth2 | 14.075 | 25.080 | 117 | 117 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 25.080 | 145.136 | 1272 | 1291 |
| host4 | eth2 | 25.080 | 145.136 | 1270 | 1286 |
| host5 | eth1 | 25.080 | 145.135 | 1272 | 1291 |
| host5 | eth2 | 25.080 | 145.135 | 1270 | 1286 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 145.136 | 175.150 | 317 | 320 |
| host4 | eth2 | 145.136 | 175.150 | 317 | 320 |
| host5 | eth1 | 145.135 | 175.149 | 317 | 320 |
| host5 | eth2 | 145.135 | 175.149 | 317 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.112 | test | duplicate-burst-primary-short started in lab small-shared-mac-bystanders |
| -0.455 | state | lab state before the test, try 1: pass |
| -0.433 | switch1 log | script,info networka duplicate-burst-primary-short start |
| -0.399 | switch2 log | script,info networka duplicate-burst-primary-short start |
| -0.389 | switch log | marker 'networka duplicate-burst-primary-short start' written on switch1, switch2 |
| -0.134 | state | check before the steps: pass |
| -0.134 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.134 | state | Both switches run with spanning tree off. pass |
| -0.134 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.134 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.134 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.133 | state | watching MLAG state on switch1, switch2 |
| -0.133 | state | watching host bonds on host4, host5 |
| -0.133 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.133 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.132 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9c:ca:05 |
| -0.132 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9c:ca:05 |
| -0.132 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9c:ca:06 |
| -0.132 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:9c:ca:06 |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host2:shared-mac |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at host4:bond0 |
| -0.064 | capture | started at host4:eth1 |
| -0.064 | capture | started at host4:eth2 |
| -0.064 | capture | started at host5:bond0 |
| -0.064 | capture | started at host5:eth1 |
| -0.064 | capture | started at host5:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch1:eth2 |
| -0.064 | capture | started at switch1:eth3 |
| -0.064 | capture | started at switch2:eth1 |
| -0.064 | capture | started at switch2:eth3 |
| -0.009 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.006 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.131 | quiet window | clean |
| 4.131 | step | Baseline with one sender on the MLAG primary |
| 14.132 | step | Host2 sends 96 datagrams through the MLAG primary |
| 25.162 | step | Only host1 sends from the shared MAC |
| 145.162 | step | Only host1 sends from the shared MAC, last 30 s |
| 175.163 | state | MLAG-state sampling stopped |
| 175.203 | state | host-bond sampling stopped |
| 175.204 | steps | last step ended |
| 176.081 | state | check after the steps: pass |
| 176.081 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 176.081 | state | Both switches run with spanning tree off. pass |
| 176.081 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 176.081 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 176.081 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 176.081 | streams | measurement ended; captures wait for final replies |
| 176.594 | stopped | captures and streams stopped |
| 176.630 | switch1 log | script,info networka duplicate-burst-primary-short end |
| 176.669 | switch2 log | script,info networka duplicate-burst-primary-short end |
| 176.670 | switch log | marker 'networka duplicate-burst-primary-short end' written on switch1, switch2 |
