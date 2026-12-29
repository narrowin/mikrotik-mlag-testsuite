# FAIL — duplicate-burst-secondary-long-silent

Measure whether the sync exchange or an interruption between independent hosts persists after both senders using the same MAC stop.

- Step Both shared MAC senders are silent, next 120 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 18084 frames in 10 s, above the limit of 300, switch2:eth1: 18084 frames in 10 s, above the limit of 300.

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
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 4 at one ping every 100 ms | 0.20805 to 0.416031 s | fail |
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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.527561 | 13.528489 | 13.528489 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.52757 | 13.528487 | 13.528487 | pass |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 137 | 13.898351 | 28.044763 | 28.044763 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 14.005587 | 14.005587 | 14.005587 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.924355 | 28.089071 | 28.089071 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 14.00621 | 14.00621 | 14.00621 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 14270 | 13.924659 | 28.728436 | 28.728436 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 14270 | 13.924651 | 28.728435 | 28.728435 | pass |

## Frame counts · Both shared MAC senders are silent, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 13729 | 29.709443 | 39.110597 | 39.110597 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 13729 | 29.70943 | 39.11059 | 39.11059 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.005587 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.00621 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.044763 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.089071 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.089193 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 42845 | 39.111454 | 158.548538 | 158.548538 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 42845 | 39.11146 | 158.548546 | 158.548546 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.005587 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.00621 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.044763 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.089071 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.089193 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 159.548338 | 188.549208 | 188.549208 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 159.548345 | 188.549215 | 188.549215 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.005587 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.00621 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.044763 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.089071 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.089193 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 71060 frames (34349 from 52:54:00:50:11:01, 36711 from 52:54:00:de:ac:01), most in 10 s: 18084, from 21.909 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 4574 · fail: 18084 frames in 10 s, above the limit of 300.
- switch2:eth1 · 71060 frames (34349 from 52:54:00:50:11:01, 36711 from 52:54:00:de:ac:01), most in 10 s: 18084, from 21.909 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 4574 · fail: 18084 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 1 unreachable, longest interval 0.500746 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.502656 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.237 | 3.763 | 179 | 134 |
| switch1 | ether2 | -0.237 | 3.763 | 24 | 21 |
| switch1 | ether3 | -0.237 | 3.763 | 15 | 6 |
| switch1 | ether4 | -0.237 | 3.763 | 14 | 7 |
| switch1 | ether5 | -0.237 | 3.763 | 14 | 7 |
| switch1 | ether6 | -0.237 | 3.763 | 51 | 44 |
| switch1 | ether7 | -0.237 | 3.763 | 51 | 44 |
| switch1 | bridge | -0.237 | 3.763 | 0 | 3 |
| switch1 | host1 | -0.237 | 3.763 | 15 | 6 |
| switch1 | host2 | -0.237 | 3.763 | 14 | 7 |
| switch1 | host3 | -0.237 | 3.763 | 14 | 7 |
| switch1 | host4 | -0.237 | 3.763 | 51 | 44 |
| switch1 | host5 | -0.237 | 3.763 | 51 | 44 |
| switch1 | lo | -0.237 | 3.763 | 1 | 1 |
| switch1 | mgmt | -0.237 | 3.763 | 181 | 130 |
| switch2 | ether1 | -0.236 | 3.764 | 175 | 128 |
| switch2 | ether2 | -0.236 | 3.764 | 19 | 22 |
| switch2 | ether3 | -0.236 | 3.764 | 11 | 7 |
| switch2 | ether4 | -0.236 | 3.764 | 11 | 6 |
| switch2 | ether5 | -0.236 | 3.764 | 11 | 6 |
| switch2 | ether6 | -0.236 | 3.764 | 48 | 43 |
| switch2 | ether7 | -0.236 | 3.764 | 49 | 43 |
| switch2 | bridge | -0.236 | 3.764 | 0 | 3 |
| switch2 | host1 | -0.236 | 3.764 | 11 | 7 |
| switch2 | host2 | -0.236 | 3.764 | 11 | 6 |
| switch2 | host3 | -0.236 | 3.764 | 11 | 6 |
| switch2 | host4 | -0.236 | 3.764 | 48 | 43 |
| switch2 | host5 | -0.236 | 3.764 | 49 | 43 |
| switch2 | lo | -0.236 | 3.764 | 1 | 1 |
| switch2 | mgmt | -0.236 | 3.764 | 177 | 124 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.763 | 13.763 | 177 | 127 |
| switch1 | ether2 | 3.763 | 13.763 | 28 | 25 |
| switch1 | ether3 | 3.763 | 13.763 | 14 | 10 |
| switch1 | ether4 | 3.763 | 13.763 | 13 | 11 |
| switch1 | ether5 | 3.763 | 13.763 | 13 | 11 |
| switch1 | ether6 | 3.763 | 13.763 | 109 | 107 |
| switch1 | ether7 | 3.763 | 13.763 | 109 | 107 |
| switch1 | host1 | 3.763 | 13.763 | 14 | 10 |
| switch1 | host2 | 3.763 | 13.763 | 13 | 11 |
| switch1 | host3 | 3.763 | 13.763 | 13 | 11 |
| switch1 | host4 | 3.763 | 13.763 | 109 | 107 |
| switch1 | host5 | 3.763 | 13.763 | 109 | 107 |
| switch1 | mgmt | 3.763 | 13.763 | 177 | 127 |
| switch2 | ether1 | 3.764 | 13.764 | 182 | 129 |
| switch2 | ether2 | 3.764 | 13.764 | 25 | 28 |
| switch2 | ether3 | 3.764 | 13.764 | 9 | 11 |
| switch2 | ether4 | 3.764 | 13.764 | 10 | 10 |
| switch2 | ether5 | 3.764 | 13.764 | 10 | 10 |
| switch2 | ether6 | 3.764 | 13.764 | 106 | 106 |
| switch2 | ether7 | 3.764 | 13.764 | 106 | 106 |
| switch2 | host1 | 3.764 | 13.764 | 9 | 11 |
| switch2 | host2 | 3.764 | 13.764 | 10 | 10 |
| switch2 | host3 | 3.764 | 13.764 | 10 | 10 |
| switch2 | host4 | 3.764 | 13.764 | 106 | 106 |
| switch2 | host5 | 3.764 | 13.764 | 106 | 106 |
| switch2 | mgmt | 3.764 | 13.764 | 182 | 129 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.763 | 28.763 | 255 | 188 |
| switch1 | ether2 | 13.763 | 28.763 | 7336 | 6940 |
| switch1 | ether3 | 13.763 | 28.763 | 155 | 16 |
| switch1 | ether4 | 13.763 | 28.763 | 129 | 127 |
| switch1 | ether5 | 13.763 | 28.763 | 17 | 152 |
| switch1 | ether6 | 13.763 | 28.763 | 161 | 159 |
| switch1 | ether7 | 13.763 | 28.763 | 161 | 159 |
| switch1 | host1 | 13.763 | 28.763 | 155 | 16 |
| switch1 | host2 | 13.763 | 28.763 | 129 | 127 |
| switch1 | host3 | 13.763 | 28.763 | 17 | 152 |
| switch1 | host4 | 13.763 | 28.763 | 161 | 159 |
| switch1 | host5 | 13.763 | 28.763 | 161 | 159 |
| switch1 | mgmt | 13.763 | 28.763 | 255 | 188 |
| switch2 | ether1 | 13.764 | 28.764 | 269 | 192 |
| switch2 | ether2 | 13.764 | 28.764 | 6940 | 7336 |
| switch2 | ether3 | 13.764 | 28.764 | 13 | 152 |
| switch2 | ether4 | 13.764 | 28.764 | 15 | 1414 |
| switch2 | ether5 | 13.764 | 28.764 | 1552 | 14 |
| switch2 | ether6 | 13.764 | 28.764 | 159 | 158 |
| switch2 | ether7 | 13.764 | 28.764 | 158 | 158 |
| switch2 | host1 | 13.764 | 28.764 | 13 | 152 |
| switch2 | host2 | 13.764 | 28.764 | 15 | 1414 |
| switch2 | host3 | 13.764 | 28.764 | 1552 | 14 |
| switch2 | host4 | 13.764 | 28.764 | 159 | 158 |
| switch2 | host5 | 13.764 | 28.764 | 158 | 158 |
| switch2 | mgmt | 13.764 | 28.764 | 269 | 191 |

**Both shared MAC senders are silent, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.763 | 38.763 | 167 | 123 |
| switch1 | ether2 | 28.763 | 38.763 | 6670 | 6213 |
| switch1 | ether3 | 28.763 | 38.763 | 14 | 10 |
| switch1 | ether4 | 28.763 | 38.763 | 14 | 10 |
| switch1 | ether5 | 28.763 | 38.763 | 14 | 10 |
| switch1 | ether6 | 28.763 | 38.763 | 110 | 106 |
| switch1 | ether7 | 28.763 | 38.763 | 110 | 106 |
| switch1 | bridge | 28.763 | 38.763 | 0 | 3 |
| switch1 | host1 | 28.763 | 38.763 | 14 | 10 |
| switch1 | host2 | 28.763 | 38.763 | 14 | 10 |
| switch1 | host3 | 28.763 | 38.763 | 14 | 10 |
| switch1 | host4 | 28.763 | 38.763 | 110 | 106 |
| switch1 | host5 | 28.763 | 38.763 | 110 | 106 |
| switch1 | lo | 28.763 | 38.763 | 1 | 1 |
| switch1 | mgmt | 28.763 | 38.763 | 169 | 125 |
| switch2 | ether1 | 28.764 | 38.764 | 165 | 126 |
| switch2 | ether2 | 28.764 | 38.764 | 6216 | 6672 |
| switch2 | ether3 | 28.764 | 38.764 | 14 | 10 |
| switch2 | ether4 | 28.764 | 38.764 | 14 | 10 |
| switch2 | ether5 | 28.764 | 38.764 | 14 | 10 |
| switch2 | ether6 | 28.764 | 38.764 | 110 | 106 |
| switch2 | ether7 | 28.764 | 38.764 | 110 | 106 |
| switch2 | bridge | 28.764 | 38.764 | 0 | 3 |
| switch2 | host1 | 28.764 | 38.764 | 14 | 10 |
| switch2 | host2 | 28.764 | 38.764 | 14 | 10 |
| switch2 | host3 | 28.764 | 38.764 | 14 | 10 |
| switch2 | host4 | 28.764 | 38.764 | 110 | 106 |
| switch2 | host5 | 28.764 | 38.764 | 110 | 106 |
| switch2 | lo | 28.764 | 38.764 | 1 | 1 |
| switch2 | mgmt | 28.764 | 38.764 | 167 | 128 |

**Both shared MAC senders are silent, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.763 | 158.763 | 2129 | 1525 |
| switch1 | ether2 | 38.763 | 158.763 | 22634 | 21114 |
| switch1 | ether3 | 38.763 | 158.763 | 138 | 115 |
| switch1 | ether4 | 38.763 | 158.763 | 137 | 117 |
| switch1 | ether5 | 38.763 | 158.763 | 137 | 117 |
| switch1 | ether6 | 38.763 | 158.763 | 1299 | 1281 |
| switch1 | ether7 | 38.763 | 158.763 | 1300 | 1279 |
| switch1 | bridge | 38.763 | 158.763 | 4 | 15 |
| switch1 | host1 | 38.763 | 158.763 | 138 | 115 |
| switch1 | host2 | 38.763 | 158.763 | 137 | 117 |
| switch1 | host3 | 38.763 | 158.763 | 137 | 117 |
| switch1 | host4 | 38.763 | 158.763 | 1299 | 1281 |
| switch1 | host5 | 38.763 | 158.763 | 1300 | 1279 |
| switch1 | lo | 38.763 | 158.763 | 4 | 4 |
| switch1 | mgmt | 38.763 | 158.763 | 2136 | 1531 |
| switch2 | ether1 | 38.764 | 158.764 | 2086 | 1549 |
| switch2 | ether2 | 38.764 | 158.764 | 21111 | 22632 |
| switch2 | ether3 | 38.764 | 158.764 | 132 | 119 |
| switch2 | ether4 | 38.764 | 158.764 | 134 | 117 |
| switch2 | ether5 | 38.764 | 158.764 | 134 | 117 |
| switch2 | ether6 | 38.764 | 158.764 | 1278 | 1261 |
| switch2 | ether7 | 38.764 | 158.764 | 1276 | 1261 |
| switch2 | bridge | 38.764 | 158.764 | 3 | 16 |
| switch2 | host1 | 38.764 | 158.764 | 132 | 119 |
| switch2 | host2 | 38.764 | 158.764 | 134 | 117 |
| switch2 | host3 | 38.764 | 158.764 | 134 | 117 |
| switch2 | host4 | 38.764 | 158.764 | 1278 | 1261 |
| switch2 | host5 | 38.764 | 158.764 | 1276 | 1261 |
| switch2 | lo | 38.764 | 158.764 | 4 | 4 |
| switch2 | mgmt | 38.764 | 158.764 | 2093 | 1555 |

**Both shared MAC senders are silent, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.763 | 188.763 | 530 | 381 |
| switch1 | ether2 | 158.763 | 188.763 | 76 | 76 |
| switch1 | ether3 | 158.763 | 188.763 | 33 | 29 |
| switch1 | ether4 | 158.763 | 188.763 | 33 | 29 |
| switch1 | ether5 | 158.763 | 188.763 | 33 | 29 |
| switch1 | ether6 | 158.763 | 188.763 | 322 | 318 |
| switch1 | ether7 | 158.763 | 188.763 | 322 | 318 |
| switch1 | bridge | 158.763 | 188.763 | 0 | 3 |
| switch1 | host1 | 158.763 | 188.763 | 33 | 29 |
| switch1 | host2 | 158.763 | 188.763 | 33 | 29 |
| switch1 | host3 | 158.763 | 188.763 | 33 | 29 |
| switch1 | host4 | 158.763 | 188.763 | 322 | 318 |
| switch1 | host5 | 158.763 | 188.763 | 322 | 318 |
| switch1 | lo | 158.763 | 188.763 | 1 | 1 |
| switch1 | mgmt | 158.763 | 188.763 | 532 | 382 |
| switch2 | ether1 | 158.764 | 188.764 | 538 | 381 |
| switch2 | ether2 | 158.764 | 188.764 | 76 | 76 |
| switch2 | ether3 | 158.764 | 188.764 | 32 | 29 |
| switch2 | ether4 | 158.764 | 188.764 | 33 | 29 |
| switch2 | ether5 | 158.764 | 188.764 | 33 | 29 |
| switch2 | ether6 | 158.764 | 188.764 | 322 | 318 |
| switch2 | ether7 | 158.764 | 188.764 | 321 | 318 |
| switch2 | bridge | 158.764 | 188.764 | 0 | 3 |
| switch2 | host1 | 158.764 | 188.764 | 32 | 29 |
| switch2 | host2 | 158.764 | 188.764 | 33 | 29 |
| switch2 | host3 | 158.764 | 188.764 | 33 | 29 |
| switch2 | host4 | 158.764 | 188.764 | 322 | 318 |
| switch2 | host5 | 158.764 | 188.764 | 321 | 318 |
| switch2 | lo | 158.764 | 188.764 | 1 | 1 |
| switch2 | mgmt | 158.764 | 188.764 | 540 | 383 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 947 samples, 0 unreachable, longest interval 0.200245 s.
- host2 · 947 samples, 0 unreachable, longest interval 0.2018 s.
- host4 · 947 samples, 0 unreachable, longest interval 0.202302 s.
- host5 · 947 samples, 0 unreachable, longest interval 0.202292 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.036 | 3.766 | 3 | 9 |
| host1 | eth2 | -0.036 | 3.766 | 3 | 9 |
| host2 | eth1 | -0.036 | 3.767 | 3 | 8 |
| host2 | eth2 | -0.036 | 3.767 | 3 | 9 |
| host4 | eth1 | -0.035 | 3.768 | 39 | 45 |
| host4 | eth2 | -0.035 | 3.768 | 39 | 44 |
| host5 | eth1 | -0.035 | 3.767 | 39 | 45 |
| host5 | eth2 | -0.035 | 3.767 | 39 | 45 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.766 | 13.770 | 11 | 9 |
| host1 | eth2 | 3.766 | 13.770 | 10 | 13 |
| host2 | eth1 | 3.767 | 13.771 | 10 | 11 |
| host2 | eth2 | 3.767 | 13.771 | 11 | 12 |
| host4 | eth1 | 3.768 | 13.773 | 107 | 108 |
| host4 | eth2 | 3.768 | 13.773 | 106 | 106 |
| host5 | eth1 | 3.767 | 13.771 | 107 | 108 |
| host5 | eth2 | 3.767 | 13.771 | 106 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.770 | 28.977 | 153 | 14 |
| host1 | eth2 | 13.770 | 28.977 | 17 | 156 |
| host2 | eth1 | 13.771 | 28.980 | 1415 | 15 |
| host2 | eth2 | 13.771 | 28.980 | 128 | 129 |
| host4 | eth1 | 13.773 | 28.979 | 163 | 164 |
| host4 | eth2 | 13.773 | 28.979 | 162 | 162 |
| host5 | eth1 | 13.771 | 28.978 | 163 | 165 |
| host5 | eth2 | 13.771 | 28.978 | 162 | 162 |

**Both shared MAC senders are silent, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.977 | 38.982 | 9 | 14 |
| host1 | eth2 | 28.977 | 38.982 | 9 | 14 |
| host2 | eth1 | 28.980 | 38.984 | 9 | 14 |
| host2 | eth2 | 28.980 | 38.984 | 9 | 14 |
| host4 | eth1 | 28.979 | 38.983 | 105 | 110 |
| host4 | eth2 | 28.979 | 38.983 | 105 | 110 |
| host5 | eth1 | 28.978 | 38.982 | 105 | 110 |
| host5 | eth2 | 28.978 | 38.982 | 105 | 110 |

**Both shared MAC senders are silent, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.982 | 159.041 | 120 | 131 |
| host1 | eth2 | 38.982 | 159.041 | 116 | 138 |
| host2 | eth1 | 38.984 | 159.041 | 118 | 134 |
| host2 | eth2 | 38.984 | 159.041 | 118 | 138 |
| host4 | eth1 | 38.983 | 159.041 | 1282 | 1300 |
| host4 | eth2 | 38.983 | 159.041 | 1262 | 1279 |
| host5 | eth1 | 38.982 | 159.042 | 1280 | 1300 |
| host5 | eth2 | 38.982 | 159.042 | 1262 | 1275 |

**Both shared MAC senders are silent, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 159.041 | 189.055 | 29 | 32 |
| host1 | eth2 | 159.041 | 189.055 | 29 | 32 |
| host2 | eth1 | 159.041 | 189.055 | 29 | 32 |
| host2 | eth2 | 159.041 | 189.055 | 29 | 32 |
| host4 | eth1 | 159.041 | 189.056 | 317 | 321 |
| host4 | eth2 | 159.041 | 189.056 | 317 | 321 |
| host5 | eth1 | 159.042 | 189.056 | 318 | 321 |
| host5 | eth2 | 159.042 | 189.056 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.205 | test | duplicate-burst-secondary-long-silent started in lab small-shared-mac-bystanders |
| -0.551 | state | lab state before the test, try 1: pass |
| -0.526 | switch1 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.496 | switch2 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.493 | switch log | marker 'networka duplicate-burst-secondary-long-silent start' written on switch1, switch2 |
| -0.238 | state | check before the steps: pass |
| -0.238 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.238 | state | Both switches run with spanning tree off. pass |
| -0.238 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.238 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.238 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.237 | state | watching MLAG state on switch1, switch2 |
| -0.237 | state | watching host bonds on host1, host2, host4, host5 |
| -0.237 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.236 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:de:ac:02 |
| -0.236 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:de:ac:02 |
| -0.236 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.236 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:de:ac:03 |
| -0.236 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:de:ac:03 |
| -0.235 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:de:ac:05 |
| -0.235 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:de:ac:05 |
| -0.235 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:de:ac:06 |
| -0.235 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:de:ac:06 |
| -0.061 | capture | started at host1:shared-mac |
| -0.061 | capture | started at host2:shared-mac |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host4:bond0 |
| -0.061 | capture | started at host4:eth1 |
| -0.061 | capture | started at host4:eth2 |
| -0.061 | capture | started at host5:bond0 |
| -0.061 | capture | started at host5:eth1 |
| -0.060 | capture | started at host5:eth2 |
| -0.060 | capture | started at switch1:eth1 |
| -0.060 | capture | started at switch1:eth2 |
| -0.060 | capture | started at switch1:eth3 |
| -0.060 | capture | started at switch1:eth4 |
| -0.060 | capture | started at switch1:eth5 |
| -0.060 | capture | started at switch1:eth6 |
| -0.060 | capture | started at switch2:eth1 |
| -0.060 | capture | started at switch2:eth2 |
| -0.060 | capture | started at switch2:eth3 |
| -0.060 | capture | started at switch2:eth4 |
| -0.060 | capture | started at switch2:eth5 |
| -0.060 | capture | started at switch2:eth6 |
| -0.005 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.872 | quiet window | clean |
| 3.872 | step | Baseline before either shared MAC sender starts |
| 13.872 | step | Both hosts send the shared MAC through the MLAG secondary |
| 29.111 | step | Both shared MAC senders are silent, first 10 s |
| 39.111 | step | Both shared MAC senders are silent, next 120 s |
| 71.527 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 71.528 | switch2 log | bridge,warning "bridge" peer link down |
| 71.547 | switch1 log | bridge,warning "bridge" peer disconnected |
| 71.548 | switch1 log | bridge,warning "bridge" peer link down |
| 71.598 | host1 eth1 | partner system 52:54:00:de:ac:02 → 52:54:00:50:11:02; between 71.397 and 71.649 s |
| 71.598 | host5 eth2 | partner system 52:54:00:de:ac:06 → 52:54:00:50:11:06; between 71.398 and 71.645 s |
| 71.599 | host2 eth1 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:de:ac:03 → 52:54:00:50:11:03; between 71.398 and 71.664 s |
| 71.599 | host4 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:de:ac:05 → 52:54:00:50:11:05; between 71.398 and 71.664 s |
| 71.645 | host4-to-host5-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host4:eth1 1 of 1, host4:eth2 0 of 1, host5:eth1 1 of 1, host5:eth2 0 of 1; lost replies seen at host4:eth1 0 of 1, host4:eth2 1 of 1, host5:eth1 0 of 1, host5:eth2 1 of 1 |
| 71.763 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 71.764 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 71.798 | host1 eth1 | aggregator 1 → 2, eligible yes → no; between 71.597 and 71.849 s |
| 71.798 | host5 eth2 | aggregator 2 → 1, eligible yes → no; between 71.598 and 71.853 s |
| 72.581 | host4-to-host5-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source, request absent at destination; lost requests seen at host4:eth1 1 of 3, host4:eth2 2 of 3, host5:eth1 1 of 3, host5:eth2 0 of 3; lost replies seen at host4:eth1 0 of 3, host4:eth2 0 of 3, host5:eth1 0 of 3, host5:eth2 1 of 3 |
| 72.599 | host5 eth2 | aggregator 1 → 2, partner system 52:54:00:50:11:06 → 52:54:00:de:ac:06; between 72.398 and 72.664 s |
| 72.599 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:50:11:03 → 52:54:00:de:ac:03; between 72.398 and 72.649 s |
| 72.599 | host4 eth2 | aggregator 2 → 1, partner system 52:54:00:50:11:05 → 52:54:00:de:ac:05; between 72.399 and 72.649 s |
| 72.763 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 72.764 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 72.999 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:50:11:02 → 52:54:00:de:ac:02; between 72.798 and 73.049 s |
| 72.999 | host5 eth2 | eligible no → yes; between 72.798 and 73.054 s |
| 72.999 | host2 eth1 | eligible no → yes; between 72.799 and 73.054 s |
| 73.000 | host4 eth2 | eligible no → yes; between 72.799 and 73.048 s |
| 73.199 | host1 eth1 | eligible no → yes; between 72.998 and 73.266 s |
| 87.263 | switch1 MLAG | unreachable: the joined read returned 4 lines for 3 commands |
| 87.763 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 159.111 | step | Both shared MAC senders are silent, last 30 s |
| 189.112 | state | MLAG-state sampling stopped |
| 189.120 | state | host-bond sampling stopped |
| 189.121 | steps | last step ended |
| 189.997 | state | check after the steps: pass |
| 189.997 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.997 | state | Both switches run with spanning tree off. pass |
| 189.997 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.997 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.997 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.997 | streams | measurement ended; captures wait for final replies |
| 190.515 | stopped | captures and streams stopped |
| 190.551 | switch1 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.581 | switch2 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.583 | switch log | marker 'networka duplicate-burst-secondary-long-silent end' written on switch1, switch2 |
