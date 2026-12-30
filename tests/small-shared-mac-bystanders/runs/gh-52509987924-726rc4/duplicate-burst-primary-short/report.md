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
- switch1:eth1 · 928 frames (464 from 52:54:00:a0:a0:01, 464 from 52:54:00:ef:6c:01), most in 10 s: 136, from 7.57605 s (Baseline with one sender on the MLAG primary), most in 1 s: 84 · pass.
- switch2:eth1 · 928 frames (464 from 52:54:00:a0:a0:01, 464 from 52:54:00:ef:6c:01), most in 10 s: 136, from 7.57606 s (Baseline with one sender on the MLAG primary), most in 1 s: 84 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 351 samples, 0 unreachable, longest interval 0.500251 s.
- switch2 · 351 samples, 0 unreachable, longest interval 0.500587 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.189 | 3.812 | 174 | 129 |
| switch1 | ether2 | -0.189 | 3.812 | 19 | 16 |
| switch1 | ether3 | -0.189 | 3.812 | 49 | 44 |
| switch1 | ether4 | -0.189 | 3.812 | 13 | 5 |
| switch1 | ether5 | -0.189 | 3.812 | 50 | 43 |
| switch1 | ether6 | -0.189 | 3.812 | 50 | 42 |
| switch1 | ether7 | -0.189 | 3.812 | 49 | 43 |
| switch1 | bridge | -0.189 | 3.812 | 0 | 3 |
| switch1 | host1 | -0.189 | 3.812 | 49 | 44 |
| switch1 | host2 | -0.189 | 3.812 | 13 | 5 |
| switch1 | host3 | -0.189 | 3.812 | 50 | 43 |
| switch1 | host4 | -0.189 | 3.812 | 50 | 42 |
| switch1 | host5 | -0.189 | 3.812 | 49 | 43 |
| switch1 | lo | -0.189 | 3.812 | 1 | 1 |
| switch1 | mgmt | -0.189 | 3.812 | 176 | 126 |
| switch2 | ether1 | -0.188 | 3.812 | 181 | 121 |
| switch2 | ether2 | -0.188 | 3.812 | 16 | 19 |
| switch2 | ether3 | -0.188 | 3.812 | 9 | 4 |
| switch2 | ether4 | -0.188 | 3.812 | 10 | 5 |
| switch2 | ether5 | -0.188 | 3.812 | 10 | 5 |
| switch2 | ether6 | -0.188 | 3.812 | 47 | 42 |
| switch2 | ether7 | -0.188 | 3.812 | 47 | 42 |
| switch2 | bridge | -0.188 | 3.812 | 0 | 3 |
| switch2 | host1 | -0.188 | 3.812 | 9 | 4 |
| switch2 | host2 | -0.188 | 3.812 | 10 | 5 |
| switch2 | host3 | -0.188 | 3.812 | 10 | 5 |
| switch2 | host4 | -0.188 | 3.812 | 47 | 42 |
| switch2 | host5 | -0.188 | 3.812 | 47 | 42 |
| switch2 | lo | -0.188 | 3.812 | 1 | 1 |
| switch2 | mgmt | -0.188 | 3.812 | 183 | 123 |

**Baseline with one sender on the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.812 | 13.812 | 178 | 120 |
| switch1 | ether2 | 3.812 | 13.812 | 28 | 25 |
| switch1 | ether3 | 3.812 | 13.812 | 109 | 108 |
| switch1 | ether4 | 3.812 | 13.812 | 13 | 9 |
| switch1 | ether5 | 3.812 | 13.812 | 109 | 107 |
| switch1 | ether6 | 3.812 | 13.812 | 108 | 106 |
| switch1 | ether7 | 3.812 | 13.812 | 108 | 106 |
| switch1 | host1 | 3.812 | 13.812 | 109 | 108 |
| switch1 | host2 | 3.812 | 13.812 | 13 | 9 |
| switch1 | host3 | 3.812 | 13.812 | 109 | 107 |
| switch1 | host4 | 3.812 | 13.812 | 108 | 106 |
| switch1 | host5 | 3.812 | 13.812 | 108 | 106 |
| switch1 | mgmt | 3.812 | 13.812 | 178 | 120 |
| switch2 | ether1 | 3.812 | 13.812 | 176 | 125 |
| switch2 | ether2 | 3.812 | 13.812 | 25 | 28 |
| switch2 | ether3 | 3.812 | 13.812 | 11 | 10 |
| switch2 | ether4 | 3.812 | 13.812 | 9 | 10 |
| switch2 | ether5 | 3.812 | 13.812 | 10 | 9 |
| switch2 | ether6 | 3.812 | 13.812 | 106 | 105 |
| switch2 | ether7 | 3.812 | 13.812 | 106 | 105 |
| switch2 | host1 | 3.812 | 13.812 | 11 | 10 |
| switch2 | host2 | 3.812 | 13.812 | 9 | 10 |
| switch2 | host3 | 3.812 | 13.812 | 10 | 9 |
| switch2 | host4 | 3.812 | 13.812 | 106 | 105 |
| switch2 | host5 | 3.812 | 13.812 | 106 | 105 |
| switch2 | mgmt | 3.812 | 13.812 | 176 | 124 |

**Host2 sends 96 datagrams through the MLAG primary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.812 | 24.812 | 195 | 132 |
| switch1 | ether2 | 13.812 | 24.812 | 70 | 67 |
| switch1 | ether3 | 13.812 | 24.812 | 118 | 118 |
| switch1 | ether4 | 13.812 | 24.812 | 14 | 107 |
| switch1 | ether5 | 13.812 | 24.812 | 215 | 118 |
| switch1 | ether6 | 13.812 | 24.812 | 119 | 118 |
| switch1 | ether7 | 13.812 | 24.812 | 119 | 118 |
| switch1 | host1 | 13.812 | 24.812 | 118 | 118 |
| switch1 | host2 | 13.812 | 24.812 | 14 | 107 |
| switch1 | host3 | 13.812 | 24.812 | 215 | 118 |
| switch1 | host4 | 13.812 | 24.812 | 119 | 118 |
| switch1 | host5 | 13.812 | 24.812 | 119 | 118 |
| switch1 | mgmt | 13.812 | 24.812 | 195 | 131 |
| switch2 | ether1 | 13.812 | 24.812 | 192 | 128 |
| switch2 | ether2 | 13.812 | 24.812 | 67 | 70 |
| switch2 | ether3 | 13.812 | 24.812 | 11 | 11 |
| switch2 | ether4 | 13.812 | 24.812 | 10 | 12 |
| switch2 | ether5 | 13.812 | 24.812 | 11 | 11 |
| switch2 | ether6 | 13.812 | 24.812 | 117 | 117 |
| switch2 | ether7 | 13.812 | 24.812 | 117 | 117 |
| switch2 | host1 | 13.812 | 24.812 | 11 | 11 |
| switch2 | host2 | 13.812 | 24.812 | 10 | 12 |
| switch2 | host3 | 13.812 | 24.812 | 11 | 11 |
| switch2 | host4 | 13.812 | 24.812 | 117 | 117 |
| switch2 | host5 | 13.812 | 24.812 | 117 | 117 |
| switch2 | mgmt | 13.812 | 24.812 | 192 | 128 |

**Only host1 sends from the shared MAC**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 24.812 | 144.812 | 2126 | 1436 |
| switch1 | ether2 | 24.812 | 144.812 | 312 | 306 |
| switch1 | ether3 | 24.812 | 144.812 | 1295 | 1276 |
| switch1 | ether4 | 24.812 | 144.812 | 137 | 115 |
| switch1 | ether5 | 24.812 | 144.812 | 1294 | 1276 |
| switch1 | ether6 | 24.812 | 144.812 | 1289 | 1271 |
| switch1 | ether7 | 24.812 | 144.812 | 1289 | 1271 |
| switch1 | bridge | 24.812 | 144.812 | 0 | 12 |
| switch1 | host1 | 24.812 | 144.812 | 1295 | 1276 |
| switch1 | host2 | 24.812 | 144.812 | 137 | 115 |
| switch1 | host3 | 24.812 | 144.812 | 1294 | 1276 |
| switch1 | host4 | 24.812 | 144.812 | 1289 | 1271 |
| switch1 | host5 | 24.812 | 144.812 | 1289 | 1271 |
| switch1 | lo | 24.812 | 144.812 | 4 | 4 |
| switch1 | mgmt | 24.812 | 144.812 | 2134 | 1443 |
| switch2 | ether1 | 24.812 | 144.812 | 2135 | 1466 |
| switch2 | ether2 | 24.812 | 144.812 | 306 | 312 |
| switch2 | ether3 | 24.812 | 144.812 | 131 | 115 |
| switch2 | ether4 | 24.812 | 144.812 | 129 | 117 |
| switch2 | ether5 | 24.812 | 144.812 | 131 | 115 |
| switch2 | ether6 | 24.812 | 144.812 | 1285 | 1269 |
| switch2 | ether7 | 24.812 | 144.812 | 1285 | 1269 |
| switch2 | bridge | 24.812 | 144.812 | 0 | 12 |
| switch2 | host1 | 24.812 | 144.812 | 131 | 115 |
| switch2 | host2 | 24.812 | 144.812 | 129 | 117 |
| switch2 | host3 | 24.812 | 144.812 | 131 | 115 |
| switch2 | host4 | 24.812 | 144.812 | 1285 | 1269 |
| switch2 | host5 | 24.812 | 144.812 | 1285 | 1269 |
| switch2 | lo | 24.812 | 144.812 | 4 | 4 |
| switch2 | mgmt | 24.812 | 144.812 | 2143 | 1473 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 144.812 | 174.812 | 518 | 357 |
| switch1 | ether2 | 144.812 | 174.812 | 76 | 76 |
| switch1 | ether3 | 144.812 | 174.812 | 322 | 319 |
| switch1 | ether4 | 144.812 | 174.812 | 32 | 29 |
| switch1 | ether5 | 144.812 | 174.812 | 322 | 319 |
| switch1 | ether6 | 144.812 | 174.812 | 320 | 317 |
| switch1 | ether7 | 144.812 | 174.812 | 320 | 317 |
| switch1 | bridge | 144.812 | 174.812 | 0 | 3 |
| switch1 | host1 | 144.812 | 174.812 | 322 | 319 |
| switch1 | host2 | 144.812 | 174.812 | 32 | 29 |
| switch1 | host3 | 144.812 | 174.812 | 322 | 319 |
| switch1 | host4 | 144.812 | 174.812 | 320 | 317 |
| switch1 | host5 | 144.812 | 174.812 | 320 | 317 |
| switch1 | lo | 144.812 | 174.812 | 1 | 1 |
| switch1 | mgmt | 144.812 | 174.812 | 520 | 359 |
| switch2 | ether1 | 144.812 | 174.812 | 531 | 365 |
| switch2 | ether2 | 144.812 | 174.812 | 76 | 76 |
| switch2 | ether3 | 144.812 | 174.812 | 32 | 29 |
| switch2 | ether4 | 144.812 | 174.812 | 32 | 29 |
| switch2 | ether5 | 144.812 | 174.812 | 32 | 29 |
| switch2 | ether6 | 144.812 | 174.812 | 320 | 317 |
| switch2 | ether7 | 144.812 | 174.812 | 320 | 317 |
| switch2 | bridge | 144.812 | 174.812 | 0 | 3 |
| switch2 | host1 | 144.812 | 174.812 | 32 | 29 |
| switch2 | host2 | 144.812 | 174.812 | 32 | 29 |
| switch2 | host3 | 144.812 | 174.812 | 32 | 29 |
| switch2 | host4 | 144.812 | 174.812 | 320 | 317 |
| switch2 | host5 | 144.812 | 174.812 | 320 | 317 |
| switch2 | lo | 144.812 | 174.812 | 1 | 1 |
| switch2 | mgmt | 144.812 | 174.812 | 533 | 367 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 877 samples, 0 unreachable, longest interval 0.200642 s.
- host5 · 877 samples, 0 unreachable, longest interval 0.200779 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | -0.188 | 4.015 | 44 | 50 |
| host4 | eth2 | -0.188 | 4.015 | 44 | 49 |
| host5 | eth1 | -0.187 | 4.015 | 44 | 50 |
| host5 | eth2 | -0.187 | 4.015 | 44 | 49 |

**Baseline with one sender on the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 4.015 | 14.019 | 106 | 108 |
| host4 | eth2 | 4.015 | 14.019 | 105 | 106 |
| host5 | eth1 | 4.015 | 14.020 | 106 | 108 |
| host5 | eth2 | 4.015 | 14.020 | 105 | 106 |

**Host2 sends 96 datagrams through the MLAG primary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 14.019 | 25.024 | 118 | 119 |
| host4 | eth2 | 14.019 | 25.024 | 117 | 117 |
| host5 | eth1 | 14.020 | 25.025 | 118 | 119 |
| host5 | eth2 | 14.020 | 25.025 | 117 | 117 |

**Only host1 sends from the shared MAC**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 25.024 | 145.086 | 1271 | 1289 |
| host4 | eth2 | 25.024 | 145.086 | 1269 | 1285 |
| host5 | eth1 | 25.025 | 145.086 | 1271 | 1289 |
| host5 | eth2 | 25.025 | 145.086 | 1269 | 1285 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host4 | eth1 | 145.086 | 175.102 | 318 | 321 |
| host4 | eth2 | 145.086 | 175.102 | 318 | 321 |
| host5 | eth1 | 145.086 | 175.102 | 318 | 321 |
| host5 | eth2 | 145.086 | 175.102 | 318 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.124 | test | duplicate-burst-primary-short started in lab small-shared-mac-bystanders |
| -0.497 | state | lab state before the test, try 1: pass |
| -0.474 | switch1 log | script,info networka duplicate-burst-primary-short start |
| -0.449 | switch2 log | script,info networka duplicate-burst-primary-short start |
| -0.434 | switch log | marker 'networka duplicate-burst-primary-short start' written on switch1, switch2 |
| -0.189 | state | check before the steps: pass |
| -0.189 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.189 | state | Both switches run with spanning tree off. pass |
| -0.189 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| -0.189 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.189 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.189 | state | watching MLAG state on switch1, switch2 |
| -0.189 | state | watching host bonds on host4, host5 |
| -0.189 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.188 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.188 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a0:a0:05 |
| -0.188 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a0:a0:05 |
| -0.187 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a0:a0:06 |
| -0.187 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:a0:a0:06 |
| -0.068 | capture | started at host1:bond0 |
| -0.068 | capture | started at host1:eth1 |
| -0.068 | capture | started at host2:shared-mac |
| -0.068 | capture | started at host3:bond0 |
| -0.067 | capture | started at host4:bond0 |
| -0.067 | capture | started at host4:eth1 |
| -0.067 | capture | started at host4:eth2 |
| -0.067 | capture | started at host5:bond0 |
| -0.067 | capture | started at host5:eth1 |
| -0.067 | capture | started at host5:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch1:eth2 |
| -0.067 | capture | started at switch1:eth3 |
| -0.067 | capture | started at switch2:eth1 |
| -0.067 | capture | started at switch2:eth3 |
| -0.011 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.007 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.003 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.189 | quiet window | clean |
| 4.189 | step | Baseline with one sender on the MLAG primary |
| 14.189 | step | Host2 sends 96 datagrams through the MLAG primary |
| 25.223 | step | Only host1 sends from the shared MAC |
| 145.223 | step | Only host1 sends from the shared MAC, last 30 s |
| 175.224 | state | MLAG-state sampling stopped |
| 175.224 | state | host-bond sampling stopped |
| 175.224 | steps | last step ended |
| 176.102 | state | check after the steps: pass |
| 176.102 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 176.102 | state | Both switches run with spanning tree off. pass |
| 176.102 | state | Both bridges have mlag-lacp-fallback set to no. pass |
| 176.102 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 176.102 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 176.102 | streams | measurement ended; captures wait for final replies |
| 176.615 | stopped | captures and streams stopped |
| 176.653 | switch1 log | script,info networka duplicate-burst-primary-short end |
| 176.691 | switch2 log | script,info networka duplicate-burst-primary-short end |
| 176.691 | switch log | marker 'networka duplicate-burst-primary-short end' written on switch1, switch2 |
