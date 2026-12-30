# FAIL — duplicate-burst-secondary-long-silent

Measure whether the sync exchange or an interruption between independent hosts persists after both senders using the same MAC stop.

- Frame-rate check peer-link-sync: switch1:eth1: 11693 frames in 10 s, above the limit of 300, switch2:eth1: 11693 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both hosts send the shared MAC through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both hosts send the shared MAC through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Both hosts send the shared MAC through the MLAG secondary

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth3 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth3 · 175 flows, 1400 packets, 15400 UDP payload bytes, 100%.

## Path check · Baseline before either shared MAC sender starts

**pass**
- host4-to-host5-via-switch1 requests at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 96 of 96 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 96 of 96 delivered pings.

## Frame counts · Baseline before either shared MAC sender starts

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.201847 | 13.201376 | 13.201376 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.201852 | 13.201383 | 13.201383 | pass |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 137 | 13.81147 | 27.954584 | 27.954584 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 13.812233 | 13.812233 | 13.812233 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.830102 | 27.976102 | 27.976102 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 13.81238 | 13.81238 | 13.81238 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 12347 | 13.811773 | 28.995522 | 28.995522 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 12347 | 13.811769 | 28.995523 | 28.995523 | pass |

## Frame counts · Both shared MAC senders are silent, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 5590 | 29.014082 | 38.985714 | 38.985714 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 5590 | 29.014073 | 38.985738 | 38.985738 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.812233 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.81238 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.954584 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.976102 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.976241 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 67212 | 39.004149 | 158.987976 | 158.987976 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 67212 | 39.004146 | 158.987982 | 158.987982 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.812233 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.81238 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.954584 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.976102 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.976241 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 16804 | 159.004711 | 188.994833 | 188.994833 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 16804 | 159.004704 | 188.994827 | 188.994827 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.812233 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.81238 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.954584 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.976102 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.976241 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 102797 frames (51402 from 52:54:00:3c:49:01, 51395 from 52:54:00:83:6a:01), most in 10 s: 11693, from 18.4909 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5269 · fail: 11693 frames in 10 s, above the limit of 300.
- switch2:eth1 · 102797 frames (51402 from 52:54:00:3c:49:01, 51395 from 52:54:00:83:6a:01), most in 10 s: 11693, from 18.4909 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5269 · fail: 11693 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500197 s.
- switch2 · 379 samples, 1 unreachable, longest interval 0.500594 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.272 | 3.728 | 194 | 134 |
| switch1 | ether2 | -0.272 | 3.728 | 20 | 17 |
| switch1 | ether3 | -0.272 | 3.728 | 14 | 5 |
| switch1 | ether4 | -0.272 | 3.728 | 13 | 6 |
| switch1 | ether5 | -0.272 | 3.728 | 13 | 6 |
| switch1 | ether6 | -0.272 | 3.728 | 49 | 42 |
| switch1 | ether7 | -0.272 | 3.728 | 49 | 42 |
| switch1 | bridge | -0.272 | 3.728 | 0 | 3 |
| switch1 | host1 | -0.272 | 3.728 | 14 | 5 |
| switch1 | host2 | -0.272 | 3.728 | 13 | 6 |
| switch1 | host3 | -0.272 | 3.728 | 13 | 6 |
| switch1 | host4 | -0.272 | 3.728 | 49 | 42 |
| switch1 | host5 | -0.272 | 3.728 | 49 | 42 |
| switch1 | lo | -0.272 | 3.728 | 1 | 1 |
| switch1 | mgmt | -0.272 | 3.728 | 196 | 131 |
| switch2 | ether1 | -0.272 | 3.728 | 189 | 130 |
| switch2 | ether2 | -0.272 | 3.728 | 17 | 20 |
| switch2 | ether3 | -0.272 | 3.728 | 10 | 6 |
| switch2 | ether4 | -0.272 | 3.728 | 11 | 5 |
| switch2 | ether5 | -0.272 | 3.728 | 11 | 5 |
| switch2 | ether6 | -0.272 | 3.728 | 47 | 41 |
| switch2 | ether7 | -0.272 | 3.728 | 47 | 41 |
| switch2 | bridge | -0.272 | 3.728 | 0 | 3 |
| switch2 | host1 | -0.272 | 3.728 | 10 | 6 |
| switch2 | host2 | -0.272 | 3.728 | 11 | 5 |
| switch2 | host3 | -0.272 | 3.728 | 11 | 5 |
| switch2 | host4 | -0.272 | 3.728 | 47 | 41 |
| switch2 | host5 | -0.272 | 3.728 | 47 | 41 |
| switch2 | lo | -0.272 | 3.728 | 1 | 1 |
| switch2 | mgmt | -0.272 | 3.728 | 191 | 127 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.728 | 13.728 | 180 | 127 |
| switch1 | ether2 | 3.728 | 13.728 | 28 | 25 |
| switch1 | ether3 | 3.728 | 13.728 | 14 | 10 |
| switch1 | ether4 | 3.728 | 13.728 | 12 | 11 |
| switch1 | ether5 | 3.728 | 13.728 | 13 | 11 |
| switch1 | ether6 | 3.728 | 13.728 | 109 | 107 |
| switch1 | ether7 | 3.728 | 13.728 | 109 | 107 |
| switch1 | host1 | 3.728 | 13.728 | 14 | 10 |
| switch1 | host2 | 3.728 | 13.728 | 12 | 11 |
| switch1 | host3 | 3.728 | 13.728 | 13 | 11 |
| switch1 | host4 | 3.728 | 13.728 | 109 | 107 |
| switch1 | host5 | 3.728 | 13.728 | 109 | 107 |
| switch1 | mgmt | 3.728 | 13.728 | 180 | 126 |
| switch2 | ether1 | 3.728 | 13.728 | 182 | 129 |
| switch2 | ether2 | 3.728 | 13.728 | 25 | 28 |
| switch2 | ether3 | 3.728 | 13.728 | 9 | 11 |
| switch2 | ether4 | 3.728 | 13.728 | 10 | 10 |
| switch2 | ether5 | 3.728 | 13.728 | 10 | 10 |
| switch2 | ether6 | 3.728 | 13.728 | 106 | 106 |
| switch2 | ether7 | 3.728 | 13.728 | 106 | 106 |
| switch2 | host1 | 3.728 | 13.728 | 9 | 11 |
| switch2 | host2 | 3.728 | 13.728 | 10 | 10 |
| switch2 | host3 | 3.728 | 13.728 | 10 | 10 |
| switch2 | host4 | 3.728 | 13.728 | 106 | 106 |
| switch2 | host5 | 3.728 | 13.728 | 106 | 106 |
| switch2 | mgmt | 3.728 | 13.728 | 182 | 128 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.728 | 28.728 | 244 | 188 |
| switch1 | ether2 | 13.728 | 28.728 | 6105 | 6089 |
| switch1 | ether3 | 13.728 | 28.728 | 156 | 16 |
| switch1 | ether4 | 13.728 | 28.728 | 105 | 102 |
| switch1 | ether5 | 13.728 | 28.728 | 17 | 152 |
| switch1 | ether6 | 13.728 | 28.728 | 163 | 160 |
| switch1 | ether7 | 13.728 | 28.728 | 163 | 160 |
| switch1 | host1 | 13.728 | 28.728 | 156 | 16 |
| switch1 | host2 | 13.728 | 28.728 | 105 | 102 |
| switch1 | host3 | 13.728 | 28.728 | 17 | 152 |
| switch1 | host4 | 13.728 | 28.728 | 163 | 160 |
| switch1 | host5 | 13.728 | 28.728 | 163 | 160 |
| switch1 | mgmt | 13.728 | 28.728 | 244 | 188 |
| switch2 | ether1 | 13.728 | 28.728 | 247 | 193 |
| switch2 | ether2 | 13.728 | 28.728 | 6089 | 6105 |
| switch2 | ether3 | 13.728 | 28.728 | 14 | 152 |
| switch2 | ether4 | 13.728 | 28.728 | 15 | 1414 |
| switch2 | ether5 | 13.728 | 28.728 | 1552 | 14 |
| switch2 | ether6 | 13.728 | 28.728 | 160 | 159 |
| switch2 | ether7 | 13.728 | 28.728 | 160 | 159 |
| switch2 | host1 | 13.728 | 28.728 | 14 | 152 |
| switch2 | host2 | 13.728 | 28.728 | 15 | 1414 |
| switch2 | host3 | 13.728 | 28.728 | 1552 | 14 |
| switch2 | host4 | 13.728 | 28.728 | 160 | 159 |
| switch2 | host5 | 13.728 | 28.728 | 160 | 159 |
| switch2 | mgmt | 13.728 | 28.728 | 247 | 193 |

**Both shared MAC senders are silent, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.728 | 38.728 | 152 | 126 |
| switch1 | ether2 | 28.728 | 38.728 | 2805 | 2805 |
| switch1 | ether3 | 28.728 | 38.728 | 14 | 10 |
| switch1 | ether4 | 28.728 | 38.728 | 14 | 10 |
| switch1 | ether5 | 28.728 | 38.728 | 14 | 10 |
| switch1 | ether6 | 28.728 | 38.728 | 110 | 106 |
| switch1 | ether7 | 28.728 | 38.728 | 110 | 106 |
| switch1 | bridge | 28.728 | 38.728 | 0 | 3 |
| switch1 | host1 | 28.728 | 38.728 | 14 | 10 |
| switch1 | host2 | 28.728 | 38.728 | 14 | 10 |
| switch1 | host3 | 28.728 | 38.728 | 14 | 10 |
| switch1 | host4 | 28.728 | 38.728 | 110 | 106 |
| switch1 | host5 | 28.728 | 38.728 | 110 | 106 |
| switch1 | lo | 28.728 | 38.728 | 1 | 1 |
| switch1 | mgmt | 28.728 | 38.728 | 154 | 128 |
| switch2 | ether1 | 28.728 | 38.728 | 164 | 136 |
| switch2 | ether2 | 28.728 | 38.728 | 2805 | 2805 |
| switch2 | ether3 | 28.728 | 38.728 | 14 | 10 |
| switch2 | ether4 | 28.728 | 38.728 | 14 | 10 |
| switch2 | ether5 | 28.728 | 38.728 | 14 | 10 |
| switch2 | ether6 | 28.728 | 38.728 | 110 | 106 |
| switch2 | ether7 | 28.728 | 38.728 | 110 | 106 |
| switch2 | bridge | 28.728 | 38.728 | 0 | 3 |
| switch2 | host1 | 28.728 | 38.728 | 14 | 10 |
| switch2 | host2 | 28.728 | 38.728 | 14 | 10 |
| switch2 | host3 | 28.728 | 38.728 | 14 | 10 |
| switch2 | host4 | 28.728 | 38.728 | 110 | 106 |
| switch2 | host5 | 28.728 | 38.728 | 110 | 106 |
| switch2 | lo | 28.728 | 38.728 | 1 | 1 |
| switch2 | mgmt | 28.728 | 38.728 | 166 | 138 |

**Both shared MAC senders are silent, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.728 | 158.728 | 1929 | 1564 |
| switch1 | ether2 | 38.728 | 158.728 | 33629 | 33627 |
| switch1 | ether3 | 38.728 | 158.728 | 137 | 115 |
| switch1 | ether4 | 38.728 | 158.728 | 135 | 117 |
| switch1 | ether5 | 38.728 | 158.728 | 135 | 117 |
| switch1 | ether6 | 38.728 | 158.728 | 1289 | 1271 |
| switch1 | ether7 | 38.728 | 158.728 | 1289 | 1271 |
| switch1 | bridge | 38.728 | 158.728 | 0 | 12 |
| switch1 | host1 | 38.728 | 158.728 | 137 | 115 |
| switch1 | host2 | 38.728 | 158.728 | 135 | 117 |
| switch1 | host3 | 38.728 | 158.728 | 135 | 117 |
| switch1 | host4 | 38.728 | 158.728 | 1289 | 1271 |
| switch1 | host5 | 38.728 | 158.728 | 1289 | 1271 |
| switch1 | lo | 38.728 | 158.728 | 4 | 4 |
| switch1 | mgmt | 38.728 | 158.728 | 1937 | 1571 |
| switch2 | ether1 | 38.728 | 158.728 | 1878 | 1593 |
| switch2 | ether2 | 38.728 | 158.728 | 33627 | 33629 |
| switch2 | ether3 | 38.728 | 158.728 | 129 | 117 |
| switch2 | ether4 | 38.728 | 158.728 | 131 | 115 |
| switch2 | ether5 | 38.728 | 158.728 | 131 | 115 |
| switch2 | ether6 | 38.728 | 158.728 | 1285 | 1269 |
| switch2 | ether7 | 38.728 | 158.728 | 1285 | 1269 |
| switch2 | bridge | 38.728 | 158.728 | 0 | 12 |
| switch2 | host1 | 38.728 | 158.728 | 129 | 117 |
| switch2 | host2 | 38.728 | 158.728 | 131 | 115 |
| switch2 | host3 | 38.728 | 158.728 | 131 | 115 |
| switch2 | host4 | 38.728 | 158.728 | 1285 | 1269 |
| switch2 | host5 | 38.728 | 158.728 | 1285 | 1269 |
| switch2 | lo | 38.728 | 158.728 | 4 | 4 |
| switch2 | mgmt | 38.728 | 158.728 | 1886 | 1600 |

**Both shared MAC senders are silent, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.728 | 188.728 | 475 | 403 |
| switch1 | ether2 | 158.728 | 188.728 | 8409 | 8405 |
| switch1 | ether3 | 158.728 | 188.728 | 33 | 29 |
| switch1 | ether4 | 158.728 | 188.728 | 32 | 29 |
| switch1 | ether5 | 158.728 | 188.728 | 33 | 29 |
| switch1 | ether6 | 158.728 | 188.728 | 321 | 317 |
| switch1 | ether7 | 158.728 | 188.728 | 321 | 317 |
| switch1 | bridge | 158.728 | 188.728 | 0 | 3 |
| switch1 | host1 | 158.728 | 188.728 | 33 | 29 |
| switch1 | host2 | 158.728 | 188.728 | 32 | 29 |
| switch1 | host3 | 158.728 | 188.728 | 33 | 29 |
| switch1 | host4 | 158.728 | 188.728 | 321 | 317 |
| switch1 | host5 | 158.728 | 188.728 | 321 | 317 |
| switch1 | lo | 158.728 | 188.728 | 1 | 1 |
| switch1 | mgmt | 158.728 | 188.728 | 478 | 405 |
| switch2 | ether1 | 158.728 | 188.728 | 481 | 410 |
| switch2 | ether2 | 158.728 | 188.728 | 8405 | 8409 |
| switch2 | ether3 | 158.728 | 188.728 | 32 | 29 |
| switch2 | ether4 | 158.728 | 188.728 | 32 | 29 |
| switch2 | ether5 | 158.728 | 188.728 | 32 | 29 |
| switch2 | ether6 | 158.728 | 188.728 | 320 | 317 |
| switch2 | ether7 | 158.728 | 188.728 | 320 | 317 |
| switch2 | bridge | 158.728 | 188.728 | 0 | 3 |
| switch2 | host1 | 158.728 | 188.728 | 32 | 29 |
| switch2 | host2 | 158.728 | 188.728 | 32 | 29 |
| switch2 | host3 | 158.728 | 188.728 | 32 | 29 |
| switch2 | host4 | 158.728 | 188.728 | 320 | 317 |
| switch2 | host5 | 158.728 | 188.728 | 320 | 317 |
| switch2 | lo | 158.728 | 188.728 | 1 | 1 |
| switch2 | mgmt | 158.728 | 188.728 | 483 | 412 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 946 samples, 0 unreachable, longest interval 0.201082 s.
- host2 · 946 samples, 0 unreachable, longest interval 0.200674 s.
- host4 · 946 samples, 0 unreachable, longest interval 0.20023 s.
- host5 · 946 samples, 0 unreachable, longest interval 0.200855 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.072 | 3.730 | 3 | 8 |
| host1 | eth2 | -0.072 | 3.730 | 3 | 8 |
| host2 | eth1 | -0.071 | 3.730 | 4 | 8 |
| host2 | eth2 | -0.071 | 3.730 | 4 | 8 |
| host4 | eth1 | -0.071 | 3.731 | 40 | 45 |
| host4 | eth2 | -0.071 | 3.731 | 40 | 45 |
| host5 | eth1 | -0.070 | 3.731 | 40 | 45 |
| host5 | eth2 | -0.070 | 3.731 | 40 | 45 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.730 | 13.735 | 11 | 9 |
| host1 | eth2 | 3.730 | 13.735 | 10 | 14 |
| host2 | eth1 | 3.730 | 13.734 | 10 | 10 |
| host2 | eth2 | 3.730 | 13.734 | 11 | 12 |
| host4 | eth1 | 3.731 | 13.735 | 107 | 109 |
| host4 | eth2 | 3.731 | 13.735 | 106 | 106 |
| host5 | eth1 | 3.731 | 13.735 | 107 | 109 |
| host5 | eth2 | 3.731 | 13.735 | 106 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.735 | 28.941 | 152 | 14 |
| host1 | eth2 | 13.735 | 28.941 | 16 | 156 |
| host2 | eth1 | 13.734 | 28.940 | 1414 | 15 |
| host2 | eth2 | 13.734 | 28.940 | 102 | 105 |
| host4 | eth1 | 13.735 | 28.941 | 161 | 164 |
| host4 | eth2 | 13.735 | 28.941 | 160 | 161 |
| host5 | eth1 | 13.735 | 28.941 | 161 | 164 |
| host5 | eth2 | 13.735 | 28.941 | 160 | 161 |

**Both shared MAC senders are silent, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.941 | 38.945 | 10 | 14 |
| host1 | eth2 | 28.941 | 38.945 | 10 | 14 |
| host2 | eth1 | 28.940 | 38.945 | 10 | 14 |
| host2 | eth2 | 28.940 | 38.945 | 10 | 14 |
| host4 | eth1 | 28.941 | 38.945 | 106 | 110 |
| host4 | eth2 | 28.941 | 38.945 | 106 | 110 |
| host5 | eth1 | 28.941 | 38.945 | 106 | 110 |
| host5 | eth2 | 28.941 | 38.945 | 106 | 110 |

**Both shared MAC senders are silent, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.945 | 158.997 | 117 | 129 |
| host1 | eth2 | 38.945 | 158.997 | 115 | 138 |
| host2 | eth1 | 38.945 | 158.997 | 115 | 131 |
| host2 | eth2 | 38.945 | 158.997 | 117 | 135 |
| host4 | eth1 | 38.945 | 158.996 | 1273 | 1291 |
| host4 | eth2 | 38.945 | 158.996 | 1271 | 1286 |
| host5 | eth1 | 38.945 | 158.997 | 1273 | 1291 |
| host5 | eth2 | 38.945 | 158.997 | 1271 | 1286 |

**Both shared MAC senders are silent, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 158.997 | 188.810 | 29 | 33 |
| host1 | eth2 | 158.997 | 188.810 | 29 | 32 |
| host2 | eth1 | 158.997 | 188.810 | 29 | 33 |
| host2 | eth2 | 158.997 | 188.810 | 29 | 32 |
| host4 | eth1 | 158.996 | 188.809 | 314 | 318 |
| host4 | eth2 | 158.996 | 188.809 | 314 | 319 |
| host5 | eth1 | 158.997 | 188.811 | 314 | 318 |
| host5 | eth2 | 158.997 | 188.811 | 314 | 319 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.143 | test | duplicate-burst-secondary-long-silent started in lab small-shared-mac-bystanders |
| -0.587 | state | lab state before the test, try 1: pass |
| -0.562 | switch1 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.517 | switch2 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.517 | switch log | marker 'networka duplicate-burst-secondary-long-silent start' written on switch1, switch2 |
| -0.273 | state | check before the steps: pass |
| -0.273 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.273 | state | Both switches run with spanning tree off. pass |
| -0.273 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.273 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.273 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.273 | state | watching MLAG state on switch1, switch2 |
| -0.273 | state | watching host bonds on host1, host2, host4, host5 |
| -0.272 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.272 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.272 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:3c:49:02 |
| -0.272 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:3c:49:02 |
| -0.271 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:49:03 |
| -0.271 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:49:03 |
| -0.271 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:49:05 |
| -0.271 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:49:05 |
| -0.270 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:49:06 |
| -0.270 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:3c:49:06 |
| -0.056 | capture | started at host1:shared-mac |
| -0.056 | capture | started at host2:shared-mac |
| -0.056 | capture | started at host3:bond0 |
| -0.056 | capture | started at host4:bond0 |
| -0.056 | capture | started at host4:eth1 |
| -0.056 | capture | started at host4:eth2 |
| -0.056 | capture | started at host5:bond0 |
| -0.056 | capture | started at host5:eth1 |
| -0.056 | capture | started at host5:eth2 |
| -0.056 | capture | started at switch1:eth1 |
| -0.056 | capture | started at switch1:eth2 |
| -0.056 | capture | started at switch1:eth3 |
| -0.056 | capture | started at switch1:eth4 |
| -0.056 | capture | started at switch1:eth5 |
| -0.056 | capture | started at switch1:eth6 |
| -0.056 | capture | started at switch2:eth1 |
| -0.056 | capture | started at switch2:eth2 |
| -0.056 | capture | started at switch2:eth3 |
| -0.056 | capture | started at switch2:eth4 |
| -0.056 | capture | started at switch2:eth5 |
| -0.056 | capture | started at switch2:eth6 |
| -0.003 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.001 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.793 | quiet window | clean |
| 3.793 | step | Baseline before either shared MAC sender starts |
| 13.794 | step | Both hosts send the shared MAC through the MLAG secondary |
| 28.996 | step | Both shared MAC senders are silent, first 10 s |
| 38.997 | step | Both shared MAC senders are silent, next 120 s |
| 78.228 | switch2 MLAG | unreachable: the joined read returned 4 lines for 3 commands |
| 78.728 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 158.997 | step | Both shared MAC senders are silent, last 30 s |
| 188.998 | state | MLAG-state sampling stopped |
| 188.998 | state | host-bond sampling stopped |
| 188.998 | steps | last step ended |
| 189.874 | state | check after the steps: pass |
| 189.874 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.874 | state | Both switches run with spanning tree off. pass |
| 189.874 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.874 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.874 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.874 | streams | measurement ended; captures wait for final replies |
| 190.388 | stopped | captures and streams stopped |
| 190.409 | switch1 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.445 | switch2 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.454 | switch log | marker 'networka duplicate-burst-secondary-long-silent end' written on switch1, switch2 |
