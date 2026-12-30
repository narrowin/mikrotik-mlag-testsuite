# FAIL — duplicate-burst-secondary-long-silent

Measure whether the sync exchange or an interruption between independent hosts persists after both senders using the same MAC stop.

- Step Both shared MAC senders are silent, next 120 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 16754 frames in 10 s, above the limit of 300, switch2:eth1: 16754 frames in 10 s, above the limit of 300.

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
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 2 at one ping every 100 ms | 0 to 0.208008 s | fail |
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
- host4-to-host5-via-switch1 requests at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 requests at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host5:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch1 replies at host4:eth1 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host4:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 97 of 97 delivered pings.

## Frame counts · Baseline before either shared MAC sender starts

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.177418 | 13.178212 | 13.178212 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.177412 | 13.178216 | 13.178216 | pass |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 137 | 13.858721 | 28.005678 | 28.005678 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 13.859589 | 13.859589 | 13.859589 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.876403 | 27.99283 | 27.99283 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 13.859812 | 13.859812 | 13.859812 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 18506 | 13.858971 | 28.525159 | 28.525159 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 18506 | 13.858965 | 28.525156 | 28.525156 | pass |

## Frame counts · Both shared MAC senders are silent, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 12670 | 29.509746 | 38.765512 | 38.765512 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 12670 | 29.509754 | 38.765511 | 38.765511 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.859589 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.859812 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.005678 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.99283 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.005772 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 112643 | 39.749587 | 158.208476 | 158.208476 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 112643 | 39.749592 | 158.20848 | 158.20848 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.859589 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.859812 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.005678 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.99283 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.005772 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 159.208339 | 188.208914 | 188.208914 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 159.208332 | 188.208912 | 188.208912 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.859589 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.859812 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.005678 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.99283 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.005772 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 144039 frames (69151 from 52:54:00:2f:23:01, 74888 from 52:54:00:5b:8c:01), most in 10 s: 16754, from 17.3979 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5469 · fail: 16754 frames in 10 s, above the limit of 300.
- switch2:eth1 · 144039 frames (69151 from 52:54:00:2f:23:01, 74888 from 52:54:00:5b:8c:01), most in 10 s: 16754, from 17.3979 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5469 · fail: 16754 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500632 s.
- switch2 · 379 samples, 2 unreachable, longest interval 0.500462 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.324 | 3.676 | 170 | 130 |
| switch1 | ether2 | -0.324 | 3.676 | 22 | 19 |
| switch1 | ether3 | -0.324 | 3.676 | 15 | 6 |
| switch1 | ether4 | -0.324 | 3.676 | 13 | 7 |
| switch1 | ether5 | -0.324 | 3.676 | 13 | 7 |
| switch1 | ether6 | -0.324 | 3.676 | 50 | 43 |
| switch1 | ether7 | -0.324 | 3.676 | 49 | 43 |
| switch1 | bridge | -0.324 | 3.676 | 0 | 3 |
| switch1 | host1 | -0.324 | 3.676 | 15 | 6 |
| switch1 | host2 | -0.324 | 3.676 | 13 | 7 |
| switch1 | host3 | -0.324 | 3.676 | 13 | 7 |
| switch1 | host4 | -0.324 | 3.676 | 50 | 43 |
| switch1 | host5 | -0.324 | 3.676 | 49 | 43 |
| switch1 | lo | -0.324 | 3.676 | 1 | 1 |
| switch1 | mgmt | -0.324 | 3.676 | 172 | 127 |
| switch2 | ether1 | -0.325 | 3.676 | 193 | 134 |
| switch2 | ether2 | -0.325 | 3.676 | 21 | 24 |
| switch2 | ether3 | -0.325 | 3.676 | 11 | 7 |
| switch2 | ether4 | -0.325 | 3.676 | 12 | 6 |
| switch2 | ether5 | -0.325 | 3.676 | 12 | 6 |
| switch2 | ether6 | -0.325 | 3.676 | 48 | 42 |
| switch2 | ether7 | -0.325 | 3.676 | 48 | 42 |
| switch2 | bridge | -0.325 | 3.676 | 0 | 3 |
| switch2 | host1 | -0.325 | 3.676 | 11 | 7 |
| switch2 | host2 | -0.325 | 3.676 | 12 | 6 |
| switch2 | host3 | -0.325 | 3.676 | 12 | 6 |
| switch2 | host4 | -0.325 | 3.676 | 48 | 42 |
| switch2 | host5 | -0.325 | 3.676 | 48 | 42 |
| switch2 | lo | -0.325 | 3.676 | 1 | 1 |
| switch2 | mgmt | -0.325 | 3.676 | 195 | 131 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.676 | 13.676 | 171 | 118 |
| switch1 | ether2 | 3.676 | 13.676 | 28 | 25 |
| switch1 | ether3 | 3.676 | 13.676 | 13 | 10 |
| switch1 | ether4 | 3.676 | 13.676 | 12 | 11 |
| switch1 | ether5 | 3.676 | 13.676 | 12 | 11 |
| switch1 | ether6 | 3.676 | 13.676 | 108 | 107 |
| switch1 | ether7 | 3.676 | 13.676 | 108 | 107 |
| switch1 | host1 | 3.676 | 13.676 | 13 | 10 |
| switch1 | host2 | 3.676 | 13.676 | 12 | 11 |
| switch1 | host3 | 3.676 | 13.676 | 12 | 11 |
| switch1 | host4 | 3.676 | 13.676 | 108 | 107 |
| switch1 | host5 | 3.676 | 13.676 | 108 | 107 |
| switch1 | mgmt | 3.676 | 13.676 | 171 | 117 |
| switch2 | ether1 | 3.676 | 13.676 | 170 | 127 |
| switch2 | ether2 | 3.676 | 13.676 | 25 | 28 |
| switch2 | ether3 | 3.676 | 13.676 | 9 | 11 |
| switch2 | ether4 | 3.676 | 13.676 | 10 | 10 |
| switch2 | ether5 | 3.676 | 13.676 | 10 | 10 |
| switch2 | ether6 | 3.676 | 13.676 | 106 | 106 |
| switch2 | ether7 | 3.676 | 13.676 | 106 | 106 |
| switch2 | host1 | 3.676 | 13.676 | 9 | 11 |
| switch2 | host2 | 3.676 | 13.676 | 10 | 10 |
| switch2 | host3 | 3.676 | 13.676 | 10 | 10 |
| switch2 | host4 | 3.676 | 13.676 | 106 | 106 |
| switch2 | host5 | 3.676 | 13.676 | 106 | 106 |
| switch2 | mgmt | 3.676 | 13.676 | 170 | 126 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.676 | 28.676 | 234 | 173 |
| switch1 | ether2 | 13.676 | 28.676 | 9548 | 8965 |
| switch1 | ether3 | 13.676 | 28.676 | 157 | 16 |
| switch1 | ether4 | 13.676 | 28.676 | 122 | 119 |
| switch1 | ether5 | 13.676 | 28.676 | 18 | 152 |
| switch1 | ether6 | 13.676 | 28.676 | 163 | 159 |
| switch1 | ether7 | 13.676 | 28.676 | 163 | 159 |
| switch1 | host1 | 13.676 | 28.676 | 157 | 16 |
| switch1 | host2 | 13.676 | 28.676 | 122 | 119 |
| switch1 | host3 | 13.676 | 28.676 | 18 | 152 |
| switch1 | host4 | 13.676 | 28.676 | 163 | 159 |
| switch1 | host5 | 13.676 | 28.676 | 163 | 159 |
| switch1 | mgmt | 13.676 | 28.676 | 234 | 173 |
| switch2 | ether1 | 13.676 | 28.676 | 230 | 177 |
| switch2 | ether2 | 13.676 | 28.676 | 8965 | 9548 |
| switch2 | ether3 | 13.676 | 28.676 | 14 | 152 |
| switch2 | ether4 | 13.676 | 28.676 | 15 | 1414 |
| switch2 | ether5 | 13.676 | 28.676 | 1552 | 14 |
| switch2 | ether6 | 13.676 | 28.676 | 159 | 158 |
| switch2 | ether7 | 13.676 | 28.676 | 159 | 158 |
| switch2 | host1 | 13.676 | 28.676 | 14 | 152 |
| switch2 | host2 | 13.676 | 28.676 | 15 | 1414 |
| switch2 | host3 | 13.676 | 28.676 | 1552 | 14 |
| switch2 | host4 | 13.676 | 28.676 | 159 | 158 |
| switch2 | host5 | 13.676 | 28.676 | 159 | 158 |
| switch2 | mgmt | 13.676 | 28.676 | 230 | 177 |

**Both shared MAC senders are silent, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.676 | 38.676 | 151 | 115 |
| switch1 | ether2 | 28.676 | 38.676 | 6465 | 5938 |
| switch1 | ether3 | 28.676 | 38.676 | 14 | 10 |
| switch1 | ether4 | 28.676 | 38.676 | 14 | 10 |
| switch1 | ether5 | 28.676 | 38.676 | 14 | 10 |
| switch1 | ether6 | 28.676 | 38.676 | 110 | 106 |
| switch1 | ether7 | 28.676 | 38.676 | 110 | 106 |
| switch1 | bridge | 28.676 | 38.676 | 0 | 3 |
| switch1 | host1 | 28.676 | 38.676 | 14 | 10 |
| switch1 | host2 | 28.676 | 38.676 | 14 | 10 |
| switch1 | host3 | 28.676 | 38.676 | 14 | 10 |
| switch1 | host4 | 28.676 | 38.676 | 110 | 106 |
| switch1 | host5 | 28.676 | 38.676 | 110 | 106 |
| switch1 | lo | 28.676 | 38.676 | 1 | 1 |
| switch1 | mgmt | 28.676 | 38.676 | 153 | 117 |
| switch2 | ether1 | 28.676 | 38.676 | 147 | 118 |
| switch2 | ether2 | 28.676 | 38.676 | 5945 | 6470 |
| switch2 | ether3 | 28.676 | 38.676 | 14 | 10 |
| switch2 | ether4 | 28.676 | 38.676 | 14 | 10 |
| switch2 | ether5 | 28.676 | 38.676 | 14 | 10 |
| switch2 | ether6 | 28.676 | 38.676 | 110 | 106 |
| switch2 | ether7 | 28.676 | 38.676 | 110 | 106 |
| switch2 | bridge | 28.676 | 38.676 | 0 | 3 |
| switch2 | host1 | 28.676 | 38.676 | 14 | 10 |
| switch2 | host2 | 28.676 | 38.676 | 14 | 10 |
| switch2 | host3 | 28.676 | 38.676 | 14 | 10 |
| switch2 | host4 | 28.676 | 38.676 | 110 | 106 |
| switch2 | host5 | 28.676 | 38.676 | 110 | 106 |
| switch2 | lo | 28.676 | 38.676 | 1 | 1 |
| switch2 | mgmt | 28.676 | 38.676 | 149 | 120 |

**Both shared MAC senders are silent, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.676 | 158.676 | 1933 | 1471 |
| switch1 | ether2 | 38.676 | 158.676 | 58802 | 54165 |
| switch1 | ether3 | 38.676 | 158.676 | 138 | 115 |
| switch1 | ether4 | 38.676 | 158.676 | 135 | 117 |
| switch1 | ether5 | 38.676 | 158.676 | 135 | 117 |
| switch1 | ether6 | 38.676 | 158.676 | 1300 | 1281 |
| switch1 | ether7 | 38.676 | 158.676 | 1299 | 1280 |
| switch1 | bridge | 38.676 | 158.676 | 4 | 16 |
| switch1 | host1 | 38.676 | 158.676 | 138 | 115 |
| switch1 | host2 | 38.676 | 158.676 | 135 | 117 |
| switch1 | host3 | 38.676 | 158.676 | 135 | 117 |
| switch1 | host4 | 38.676 | 158.676 | 1300 | 1281 |
| switch1 | host5 | 38.676 | 158.676 | 1299 | 1280 |
| switch1 | lo | 38.676 | 158.676 | 4 | 4 |
| switch1 | mgmt | 38.676 | 158.676 | 1940 | 1477 |
| switch2 | ether1 | 38.676 | 158.676 | 1825 | 1420 |
| switch2 | ether2 | 38.676 | 158.676 | 54158 | 58797 |
| switch2 | ether3 | 38.676 | 158.676 | 131 | 119 |
| switch2 | ether4 | 38.676 | 158.676 | 133 | 117 |
| switch2 | ether5 | 38.676 | 158.676 | 133 | 117 |
| switch2 | ether6 | 38.676 | 158.676 | 1277 | 1261 |
| switch2 | ether7 | 38.676 | 158.676 | 1276 | 1261 |
| switch2 | bridge | 38.676 | 158.676 | 4 | 16 |
| switch2 | host1 | 38.676 | 158.676 | 131 | 119 |
| switch2 | host2 | 38.676 | 158.676 | 133 | 117 |
| switch2 | host3 | 38.676 | 158.676 | 133 | 117 |
| switch2 | host4 | 38.676 | 158.676 | 1277 | 1261 |
| switch2 | host5 | 38.676 | 158.676 | 1276 | 1261 |
| switch2 | lo | 38.676 | 158.676 | 4 | 4 |
| switch2 | mgmt | 38.676 | 158.676 | 1832 | 1426 |

**Both shared MAC senders are silent, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.676 | 188.676 | 519 | 358 |
| switch1 | ether2 | 158.676 | 188.676 | 76 | 76 |
| switch1 | ether3 | 158.676 | 188.676 | 32 | 29 |
| switch1 | ether4 | 158.676 | 188.676 | 33 | 29 |
| switch1 | ether5 | 158.676 | 188.676 | 33 | 29 |
| switch1 | ether6 | 158.676 | 188.676 | 321 | 318 |
| switch1 | ether7 | 158.676 | 188.676 | 322 | 318 |
| switch1 | bridge | 158.676 | 188.676 | 0 | 3 |
| switch1 | host1 | 158.676 | 188.676 | 32 | 29 |
| switch1 | host2 | 158.676 | 188.676 | 33 | 29 |
| switch1 | host3 | 158.676 | 188.676 | 33 | 29 |
| switch1 | host4 | 158.676 | 188.676 | 321 | 318 |
| switch1 | host5 | 158.676 | 188.676 | 322 | 318 |
| switch1 | lo | 158.676 | 188.676 | 1 | 1 |
| switch1 | mgmt | 158.676 | 188.676 | 521 | 360 |
| switch2 | ether1 | 158.676 | 188.676 | 520 | 352 |
| switch2 | ether2 | 158.676 | 188.676 | 76 | 76 |
| switch2 | ether3 | 158.676 | 188.676 | 32 | 29 |
| switch2 | ether4 | 158.676 | 188.676 | 33 | 29 |
| switch2 | ether5 | 158.676 | 188.676 | 33 | 29 |
| switch2 | ether6 | 158.676 | 188.676 | 321 | 318 |
| switch2 | ether7 | 158.676 | 188.676 | 322 | 318 |
| switch2 | bridge | 158.676 | 188.676 | 0 | 3 |
| switch2 | host1 | 158.676 | 188.676 | 32 | 29 |
| switch2 | host2 | 158.676 | 188.676 | 33 | 29 |
| switch2 | host3 | 158.676 | 188.676 | 33 | 29 |
| switch2 | host4 | 158.676 | 188.676 | 321 | 318 |
| switch2 | host5 | 158.676 | 188.676 | 322 | 318 |
| switch2 | lo | 158.676 | 188.676 | 1 | 1 |
| switch2 | mgmt | 158.676 | 188.676 | 522 | 353 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 947 samples, 0 unreachable, longest interval 0.200281 s.
- host2 · 947 samples, 0 unreachable, longest interval 0.201211 s.
- host4 · 947 samples, 0 unreachable, longest interval 0.201084 s.
- host5 · 947 samples, 0 unreachable, longest interval 0.200978 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.125 | 3.677 | 3 | 8 |
| host1 | eth2 | -0.125 | 3.677 | 3 | 8 |
| host2 | eth1 | -0.124 | 3.677 | 3 | 8 |
| host2 | eth2 | -0.124 | 3.677 | 3 | 8 |
| host4 | eth1 | -0.124 | 3.678 | 40 | 44 |
| host4 | eth2 | -0.124 | 3.678 | 40 | 44 |
| host5 | eth1 | -0.123 | 3.679 | 39 | 44 |
| host5 | eth2 | -0.123 | 3.679 | 39 | 44 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.677 | 13.681 | 11 | 9 |
| host1 | eth2 | 3.677 | 13.681 | 10 | 13 |
| host2 | eth1 | 3.677 | 13.682 | 10 | 11 |
| host2 | eth2 | 3.677 | 13.682 | 11 | 13 |
| host4 | eth1 | 3.678 | 13.682 | 108 | 109 |
| host4 | eth2 | 3.678 | 13.682 | 107 | 107 |
| host5 | eth1 | 3.679 | 13.682 | 108 | 110 |
| host5 | eth2 | 3.679 | 13.682 | 107 | 108 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.681 | 28.888 | 152 | 14 |
| host1 | eth2 | 13.681 | 28.888 | 16 | 157 |
| host2 | eth1 | 13.682 | 28.888 | 1414 | 14 |
| host2 | eth2 | 13.682 | 28.888 | 119 | 121 |
| host4 | eth1 | 13.682 | 28.889 | 161 | 165 |
| host4 | eth2 | 13.682 | 28.889 | 160 | 161 |
| host5 | eth1 | 13.682 | 28.889 | 161 | 164 |
| host5 | eth2 | 13.682 | 28.889 | 160 | 160 |

**Both shared MAC senders are silent, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.888 | 38.892 | 10 | 14 |
| host1 | eth2 | 28.888 | 38.892 | 10 | 14 |
| host2 | eth1 | 28.888 | 38.892 | 10 | 14 |
| host2 | eth2 | 28.888 | 38.892 | 10 | 14 |
| host4 | eth1 | 28.889 | 38.892 | 106 | 110 |
| host4 | eth2 | 28.889 | 38.892 | 106 | 110 |
| host5 | eth1 | 28.889 | 38.892 | 106 | 110 |
| host5 | eth2 | 28.889 | 38.892 | 106 | 110 |

**Both shared MAC senders are silent, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.892 | 158.948 | 119 | 131 |
| host1 | eth2 | 38.892 | 158.948 | 115 | 138 |
| host2 | eth1 | 38.892 | 158.949 | 117 | 134 |
| host2 | eth2 | 38.892 | 158.949 | 117 | 136 |
| host4 | eth1 | 38.892 | 158.948 | 1281 | 1300 |
| host4 | eth2 | 38.892 | 158.948 | 1261 | 1277 |
| host5 | eth1 | 38.892 | 158.949 | 1281 | 1301 |
| host5 | eth2 | 38.892 | 158.949 | 1261 | 1277 |

**Both shared MAC senders are silent, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 158.948 | 188.961 | 29 | 33 |
| host1 | eth2 | 158.948 | 188.961 | 29 | 33 |
| host2 | eth1 | 158.949 | 188.962 | 29 | 32 |
| host2 | eth2 | 158.949 | 188.962 | 29 | 32 |
| host4 | eth1 | 158.948 | 188.962 | 318 | 322 |
| host4 | eth2 | 158.948 | 188.962 | 318 | 322 |
| host5 | eth1 | 158.949 | 188.962 | 317 | 320 |
| host5 | eth2 | 158.949 | 188.962 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.228 | test | duplicate-burst-secondary-long-silent started in lab small-shared-mac-bystanders |
| -0.675 | state | lab state before the test, try 1: pass |
| -0.641 | switch1 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.600 | switch2 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.590 | switch log | marker 'networka duplicate-burst-secondary-long-silent start' written on switch1, switch2 |
| -0.325 | state | check before the steps: pass |
| -0.325 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.325 | state | Both switches run with spanning tree off. pass |
| -0.325 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.325 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.325 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.325 | state | watching MLAG state on switch1, switch2 |
| -0.325 | state | watching host bonds on host1, host2, host4, host5 |
| -0.325 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:02 |
| -0.325 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:02 |
| -0.325 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.324 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.324 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:03 |
| -0.324 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:03 |
| -0.324 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:05 |
| -0.324 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:05 |
| -0.323 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:06 |
| -0.323 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5b:8c:06 |
| -0.058 | capture | started at host1:shared-mac |
| -0.058 | capture | started at host2:shared-mac |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at host4:bond0 |
| -0.058 | capture | started at host4:eth1 |
| -0.058 | capture | started at host4:eth2 |
| -0.058 | capture | started at host5:bond0 |
| -0.058 | capture | started at host5:eth1 |
| -0.058 | capture | started at host5:eth2 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch1:eth2 |
| -0.058 | capture | started at switch1:eth3 |
| -0.058 | capture | started at switch1:eth4 |
| -0.058 | capture | started at switch1:eth5 |
| -0.058 | capture | started at switch1:eth6 |
| -0.058 | capture | started at switch2:eth1 |
| -0.058 | capture | started at switch2:eth2 |
| -0.057 | capture | started at switch2:eth3 |
| -0.057 | capture | started at switch2:eth4 |
| -0.057 | capture | started at switch2:eth5 |
| -0.057 | capture | started at switch2:eth6 |
| -0.004 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.001 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.840 | quiet window | clean |
| 3.840 | step | Baseline before either shared MAC sender starts |
| 13.841 | step | Both hosts send the shared MAC through the MLAG secondary |
| 29.013 | step | Both shared MAC senders are silent, first 10 s |
| 39.013 | step | Both shared MAC senders are silent, next 120 s |
| 63.176 | switch2 MLAG | unreachable: the joined read returned 4 lines for 3 commands |
| 63.676 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 70.676 | switch2 MLAG | unreachable: the joined read returned 4 lines for 3 commands |
| 71.176 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 131.176 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 131.179 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 131.180 | switch2 log | bridge,warning "bridge" peer link down |
| 131.202 | switch1 log | bridge,warning "bridge" peer disconnected |
| 131.202 | switch1 log | bridge,warning "bridge" peer link down |
| 131.535 | host1 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:5b:8c:02 → 52:54:00:2f:23:02; between 131.335 and 131.581 s |
| 131.536 | host4 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:5b:8c:05 → 52:54:00:2f:23:05; between 131.335 and 131.582 s |
| 131.536 | host2 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:5b:8c:03 → 52:54:00:2f:23:03; between 131.335 and 131.600 s |
| 131.536 | host5 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:5b:8c:06 → 52:54:00:2f:23:06; between 131.335 and 131.585 s |
| 131.558 | host4-to-host5-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host4:eth1 1 of 1, host4:eth2 0 of 1, host5:eth1 1 of 1, host5:eth2 0 of 1; lost replies seen at host4:eth1 0 of 1, host4:eth2 1 of 1, host5:eth1 0 of 1, host5:eth2 1 of 1 |
| 131.676 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 132.536 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:2f:23:02 → 52:54:00:5b:8c:02; between 132.335 and 132.590 s |
| 132.536 | host4 eth2 | aggregator 2 → 1, partner system 52:54:00:2f:23:05 → 52:54:00:5b:8c:05; between 132.336 and 132.590 s |
| 132.536 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:2f:23:03 → 52:54:00:5b:8c:03; between 132.336 and 132.590 s |
| 132.536 | host5 eth2 | aggregator 2 → 1, partner system 52:54:00:2f:23:06 → 52:54:00:5b:8c:06; between 132.336 and 132.585 s |
| 132.599 | host4-to-host5-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host4:eth1 0 of 1, host4:eth2 1 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1 |
| 132.676 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 132.676 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 132.936 | host1 eth1 | eligible no → yes; between 132.735 and 133.000 s |
| 132.936 | host4 eth2 | eligible no → yes; between 132.736 and 132.990 s |
| 132.936 | host2 eth1 | eligible no → yes; between 132.736 and 132.991 s |
| 132.937 | host5 eth2 | eligible no → yes; between 132.737 and 133.001 s |
| 159.013 | step | Both shared MAC senders are silent, last 30 s |
| 189.013 | state | MLAG-state sampling stopped |
| 189.026 | state | host-bond sampling stopped |
| 189.026 | steps | last step ended |
| 189.887 | state | check after the steps: pass |
| 189.887 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.887 | state | Both switches run with spanning tree off. pass |
| 189.887 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.887 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.887 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.887 | streams | measurement ended; captures wait for final replies |
| 190.403 | stopped | captures and streams stopped |
| 190.430 | switch1 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.466 | switch2 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.469 | switch log | marker 'networka duplicate-burst-secondary-long-silent end' written on switch1, switch2 |
