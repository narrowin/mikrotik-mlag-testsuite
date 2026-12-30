# FAIL — duplicate-burst-secondary-long-continuing

Measure how long the sync exchange and any interruption between independent hosts last when host1 continues sending after host2's burst stops.

- Step Only host1 sends from the shared MAC, next 120 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 17482 frames in 10 s, above the limit of 300, switch2:eth1: 17482 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both hosts send the shared MAC through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both hosts send the shared MAC through the MLAG secondary | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, next 120 s | host4:bond0 → host5:bond0 | 0 s | 1 at one ping every 100 ms | 0 to 0.208019 s | fail |
| Only host1 sends from the shared MAC, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Only host1 sends from the shared MAC, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.310061 | 13.310339 | 13.310339 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.310071 | 13.310345 | 13.310345 | pass |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 147 | 13.888499 | 29.071676 | 29.071676 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 13.993499 | 13.993499 | 13.993499 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.914053 | 28.059993 | 28.059993 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 13.993766 | 13.993766 | 13.993766 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 8519 | 13.914389 | 28.4268 | 28.4268 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 8519 | 13.914379 | 28.426793 | 28.426793 | pass |

## Frame counts · Only host1 sends from the shared MAC, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 14768 | 29.420284 | 39.053058 | 39.053058 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 14768 | 29.420295 | 39.053055 | 39.053055 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.993499 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.993766 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 29.175675 | 39.055659 | 39.055659 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.059993 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 96 | 29.17581 | 39.055782 | 39.055782 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.059986 | pass |

## Frame counts · Only host1 sends from the shared MAC, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 62413 | 40.02035 | 158.340799 | 158.340799 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 62413 | 40.020357 | 158.340806 | 158.340806 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 9 | 92.719729 | 93.551681 | 93.551681 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.993766 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 9 | 92.719908 | 93.551862 | 93.551862 | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 1145 | 39.159653 | 159.071665 | 159.071665 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.059993 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 1144 | 39.15978 | 159.07178 | 159.07178 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.059986 | pass |

## Frame counts · Only host1 sends from the shared MAC, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 159.340238 | 188.341349 | 188.341349 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 159.340231 | 188.341348 | 188.341348 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 93.551681 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.993766 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 93.551862 | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 288 | 159.175654 | 189.023671 | 189.023671 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.059993 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 288 | 159.175801 | 189.023782 | 189.023782 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.059986 | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 85920 frames (41512 from 52:54:00:06:8d:01, 44408 from 52:54:00:32:01:01), most in 10 s: 17482, from 25.5359 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 4283 · fail: 17482 frames in 10 s, above the limit of 300.
- switch2:eth1 · 85920 frames (41512 from 52:54:00:06:8d:01, 44408 from 52:54:00:32:01:01), most in 10 s: 17482, from 25.5359 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 4283 · fail: 17482 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500143 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.500802 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.284 | 3.716 | 190 | 134 |
| switch1 | ether2 | -0.284 | 3.716 | 22 | 19 |
| switch1 | ether3 | -0.284 | 3.716 | 14 | 5 |
| switch1 | ether4 | -0.284 | 3.716 | 13 | 6 |
| switch1 | ether5 | -0.284 | 3.716 | 13 | 6 |
| switch1 | ether6 | -0.284 | 3.716 | 49 | 42 |
| switch1 | ether7 | -0.284 | 3.716 | 49 | 42 |
| switch1 | bridge | -0.284 | 3.716 | 0 | 3 |
| switch1 | host1 | -0.284 | 3.716 | 14 | 5 |
| switch1 | host2 | -0.284 | 3.716 | 13 | 6 |
| switch1 | host3 | -0.284 | 3.716 | 13 | 6 |
| switch1 | host4 | -0.284 | 3.716 | 49 | 42 |
| switch1 | host5 | -0.284 | 3.716 | 49 | 42 |
| switch1 | lo | -0.284 | 3.716 | 1 | 1 |
| switch1 | mgmt | -0.284 | 3.716 | 192 | 131 |
| switch2 | ether1 | -0.284 | 3.716 | 177 | 132 |
| switch2 | ether2 | -0.284 | 3.716 | 19 | 22 |
| switch2 | ether3 | -0.284 | 3.716 | 10 | 6 |
| switch2 | ether4 | -0.284 | 3.716 | 11 | 5 |
| switch2 | ether5 | -0.284 | 3.716 | 11 | 5 |
| switch2 | ether6 | -0.284 | 3.716 | 47 | 41 |
| switch2 | ether7 | -0.284 | 3.716 | 47 | 41 |
| switch2 | bridge | -0.284 | 3.716 | 0 | 3 |
| switch2 | host1 | -0.284 | 3.716 | 10 | 6 |
| switch2 | host2 | -0.284 | 3.716 | 11 | 5 |
| switch2 | host3 | -0.284 | 3.716 | 11 | 5 |
| switch2 | host4 | -0.284 | 3.716 | 47 | 41 |
| switch2 | host5 | -0.284 | 3.716 | 47 | 41 |
| switch2 | lo | -0.284 | 3.716 | 1 | 1 |
| switch2 | mgmt | -0.284 | 3.716 | 179 | 129 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.716 | 13.716 | 182 | 133 |
| switch1 | ether2 | 3.716 | 13.716 | 28 | 25 |
| switch1 | ether3 | 3.716 | 13.716 | 13 | 10 |
| switch1 | ether4 | 3.716 | 13.716 | 12 | 11 |
| switch1 | ether5 | 3.716 | 13.716 | 12 | 11 |
| switch1 | ether6 | 3.716 | 13.716 | 108 | 107 |
| switch1 | ether7 | 3.716 | 13.716 | 108 | 107 |
| switch1 | host1 | 3.716 | 13.716 | 13 | 10 |
| switch1 | host2 | 3.716 | 13.716 | 12 | 11 |
| switch1 | host3 | 3.716 | 13.716 | 12 | 11 |
| switch1 | host4 | 3.716 | 13.716 | 108 | 107 |
| switch1 | host5 | 3.716 | 13.716 | 108 | 107 |
| switch1 | mgmt | 3.716 | 13.716 | 182 | 132 |
| switch2 | ether1 | 3.716 | 13.716 | 179 | 129 |
| switch2 | ether2 | 3.716 | 13.716 | 25 | 28 |
| switch2 | ether3 | 3.716 | 13.716 | 9 | 11 |
| switch2 | ether4 | 3.716 | 13.716 | 10 | 10 |
| switch2 | ether5 | 3.716 | 13.716 | 10 | 10 |
| switch2 | ether6 | 3.716 | 13.716 | 106 | 106 |
| switch2 | ether7 | 3.716 | 13.716 | 106 | 106 |
| switch2 | host1 | 3.716 | 13.716 | 9 | 11 |
| switch2 | host2 | 3.716 | 13.716 | 10 | 10 |
| switch2 | host3 | 3.716 | 13.716 | 10 | 10 |
| switch2 | host4 | 3.716 | 13.716 | 106 | 106 |
| switch2 | host5 | 3.716 | 13.716 | 106 | 106 |
| switch2 | mgmt | 3.716 | 13.716 | 179 | 128 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.716 | 28.716 | 264 | 188 |
| switch1 | ether2 | 13.716 | 28.716 | 4355 | 4170 |
| switch1 | ether3 | 13.716 | 28.716 | 162 | 16 |
| switch1 | ether4 | 13.716 | 28.716 | 151 | 148 |
| switch1 | ether5 | 13.716 | 28.716 | 18 | 158 |
| switch1 | ether6 | 13.716 | 28.716 | 163 | 160 |
| switch1 | ether7 | 13.716 | 28.716 | 163 | 160 |
| switch1 | host1 | 13.716 | 28.716 | 162 | 16 |
| switch1 | host2 | 13.716 | 28.716 | 151 | 148 |
| switch1 | host3 | 13.716 | 28.716 | 18 | 158 |
| switch1 | host4 | 13.716 | 28.716 | 163 | 160 |
| switch1 | host5 | 13.716 | 28.716 | 163 | 160 |
| switch1 | mgmt | 13.716 | 28.716 | 264 | 188 |
| switch2 | ether1 | 13.716 | 28.716 | 272 | 192 |
| switch2 | ether2 | 13.716 | 28.716 | 4170 | 4355 |
| switch2 | ether3 | 13.716 | 28.716 | 14 | 158 |
| switch2 | ether4 | 13.716 | 28.716 | 15 | 1414 |
| switch2 | ether5 | 13.716 | 28.716 | 1558 | 14 |
| switch2 | ether6 | 13.716 | 28.716 | 160 | 159 |
| switch2 | ether7 | 13.716 | 28.716 | 160 | 159 |
| switch2 | host1 | 13.716 | 28.716 | 14 | 158 |
| switch2 | host2 | 13.716 | 28.716 | 15 | 1414 |
| switch2 | host3 | 13.716 | 28.716 | 1558 | 14 |
| switch2 | host4 | 13.716 | 28.716 | 160 | 159 |
| switch2 | host5 | 13.716 | 28.716 | 160 | 159 |
| switch2 | mgmt | 13.716 | 28.716 | 272 | 192 |

**Only host1 sends from the shared MAC, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.716 | 38.716 | 169 | 124 |
| switch1 | ether2 | 28.716 | 38.716 | 7200 | 6697 |
| switch1 | ether3 | 28.716 | 38.716 | 111 | 11 |
| switch1 | ether4 | 28.716 | 38.716 | 66 | 62 |
| switch1 | ether5 | 28.716 | 38.716 | 14 | 106 |
| switch1 | ether6 | 28.716 | 38.716 | 110 | 106 |
| switch1 | ether7 | 28.716 | 38.716 | 110 | 106 |
| switch1 | bridge | 28.716 | 38.716 | 0 | 3 |
| switch1 | host1 | 28.716 | 38.716 | 111 | 11 |
| switch1 | host2 | 28.716 | 38.716 | 66 | 62 |
| switch1 | host3 | 28.716 | 38.716 | 14 | 106 |
| switch1 | host4 | 28.716 | 38.716 | 110 | 106 |
| switch1 | host5 | 28.716 | 38.716 | 110 | 106 |
| switch1 | lo | 28.716 | 38.716 | 1 | 1 |
| switch1 | mgmt | 28.716 | 38.716 | 171 | 126 |
| switch2 | ether1 | 28.716 | 38.716 | 158 | 115 |
| switch2 | ether2 | 28.716 | 38.716 | 6691 | 7194 |
| switch2 | ether3 | 28.716 | 38.716 | 14 | 106 |
| switch2 | ether4 | 28.716 | 38.716 | 14 | 10 |
| switch2 | ether5 | 28.716 | 38.716 | 110 | 10 |
| switch2 | ether6 | 28.716 | 38.716 | 110 | 106 |
| switch2 | ether7 | 28.716 | 38.716 | 110 | 106 |
| switch2 | bridge | 28.716 | 38.716 | 0 | 3 |
| switch2 | host1 | 28.716 | 38.716 | 14 | 106 |
| switch2 | host2 | 28.716 | 38.716 | 14 | 10 |
| switch2 | host3 | 28.716 | 38.716 | 110 | 10 |
| switch2 | host4 | 28.716 | 38.716 | 110 | 106 |
| switch2 | host5 | 28.716 | 38.716 | 110 | 106 |
| switch2 | lo | 28.716 | 38.716 | 1 | 1 |
| switch2 | mgmt | 28.716 | 38.716 | 160 | 117 |

**Only host1 sends from the shared MAC, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.716 | 158.716 | 2179 | 1574 |
| switch1 | ether2 | 38.716 | 158.716 | 32780 | 30561 |
| switch1 | ether3 | 38.716 | 158.716 | 1291 | 126 |
| switch1 | ether4 | 38.716 | 158.716 | 407 | 387 |
| switch1 | ether5 | 38.716 | 158.716 | 146 | 1267 |
| switch1 | ether6 | 38.716 | 158.716 | 1304 | 1284 |
| switch1 | ether7 | 38.716 | 158.716 | 1304 | 1284 |
| switch1 | bridge | 38.716 | 158.716 | 4 | 15 |
| switch1 | host1 | 38.716 | 158.716 | 1291 | 126 |
| switch1 | host2 | 38.716 | 158.716 | 407 | 387 |
| switch1 | host3 | 38.716 | 158.716 | 146 | 1267 |
| switch1 | host4 | 38.716 | 158.716 | 1304 | 1284 |
| switch1 | host5 | 38.716 | 158.716 | 1304 | 1284 |
| switch1 | lo | 38.716 | 158.716 | 4 | 4 |
| switch1 | mgmt | 38.716 | 158.716 | 2186 | 1580 |
| switch2 | ether1 | 38.716 | 158.716 | 2053 | 1576 |
| switch2 | ether2 | 38.716 | 158.716 | 30567 | 32786 |
| switch2 | ether3 | 38.716 | 158.716 | 131 | 1264 |
| switch2 | ether4 | 38.716 | 158.716 | 134 | 117 |
| switch2 | ether5 | 38.716 | 158.716 | 1278 | 117 |
| switch2 | ether6 | 38.716 | 158.716 | 1275 | 1258 |
| switch2 | ether7 | 38.716 | 158.716 | 1274 | 1257 |
| switch2 | bridge | 38.716 | 158.716 | 3 | 16 |
| switch2 | host1 | 38.716 | 158.716 | 131 | 1264 |
| switch2 | host2 | 38.716 | 158.716 | 134 | 117 |
| switch2 | host3 | 38.716 | 158.716 | 1278 | 117 |
| switch2 | host4 | 38.716 | 158.716 | 1275 | 1258 |
| switch2 | host5 | 38.716 | 158.716 | 1274 | 1257 |
| switch2 | lo | 38.716 | 158.716 | 4 | 4 |
| switch2 | mgmt | 38.716 | 158.716 | 2060 | 1582 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.716 | 188.716 | 546 | 392 |
| switch1 | ether2 | 158.716 | 188.716 | 76 | 76 |
| switch1 | ether3 | 158.716 | 188.716 | 322 | 29 |
| switch1 | ether4 | 158.716 | 188.716 | 33 | 29 |
| switch1 | ether5 | 158.716 | 188.716 | 33 | 318 |
| switch1 | ether6 | 158.716 | 188.716 | 321 | 317 |
| switch1 | ether7 | 158.716 | 188.716 | 321 | 317 |
| switch1 | bridge | 158.716 | 188.716 | 0 | 3 |
| switch1 | host1 | 158.716 | 188.716 | 322 | 29 |
| switch1 | host2 | 158.716 | 188.716 | 33 | 29 |
| switch1 | host3 | 158.716 | 188.716 | 33 | 318 |
| switch1 | host4 | 158.716 | 188.716 | 321 | 317 |
| switch1 | host5 | 158.716 | 188.716 | 321 | 317 |
| switch1 | lo | 158.716 | 188.716 | 1 | 1 |
| switch1 | mgmt | 158.716 | 188.716 | 548 | 394 |
| switch2 | ether1 | 158.716 | 188.716 | 543 | 389 |
| switch2 | ether2 | 158.716 | 188.716 | 76 | 76 |
| switch2 | ether3 | 158.716 | 188.716 | 33 | 318 |
| switch2 | ether4 | 158.716 | 188.716 | 33 | 29 |
| switch2 | ether5 | 158.716 | 188.716 | 322 | 29 |
| switch2 | ether6 | 158.716 | 188.716 | 321 | 317 |
| switch2 | ether7 | 158.716 | 188.716 | 321 | 317 |
| switch2 | bridge | 158.716 | 188.716 | 0 | 3 |
| switch2 | host1 | 158.716 | 188.716 | 33 | 318 |
| switch2 | host2 | 158.716 | 188.716 | 33 | 29 |
| switch2 | host3 | 158.716 | 188.716 | 322 | 29 |
| switch2 | host4 | 158.716 | 188.716 | 321 | 317 |
| switch2 | host5 | 158.716 | 188.716 | 321 | 317 |
| switch2 | lo | 158.716 | 188.716 | 1 | 1 |
| switch2 | mgmt | 158.716 | 188.716 | 545 | 391 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 947 samples, 0 unreachable, longest interval 0.202461 s.
- host2 · 947 samples, 0 unreachable, longest interval 0.200988 s.
- host4 · 947 samples, 0 unreachable, longest interval 0.200561 s.
- host5 · 947 samples, 0 unreachable, longest interval 0.202517 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.081 | 3.721 | 3 | 8 |
| host1 | eth2 | -0.081 | 3.721 | 3 | 8 |
| host2 | eth1 | -0.081 | 3.721 | 3 | 8 |
| host2 | eth2 | -0.081 | 3.721 | 3 | 8 |
| host4 | eth1 | -0.082 | 3.720 | 40 | 45 |
| host4 | eth2 | -0.082 | 3.720 | 40 | 45 |
| host5 | eth1 | -0.081 | 3.721 | 40 | 45 |
| host5 | eth2 | -0.081 | 3.721 | 40 | 45 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.721 | 13.726 | 11 | 10 |
| host1 | eth2 | 3.721 | 13.726 | 10 | 14 |
| host2 | eth1 | 3.721 | 13.726 | 10 | 11 |
| host2 | eth2 | 3.721 | 13.726 | 11 | 13 |
| host4 | eth1 | 3.720 | 13.723 | 107 | 109 |
| host4 | eth2 | 3.720 | 13.723 | 106 | 106 |
| host5 | eth1 | 3.721 | 13.725 | 107 | 108 |
| host5 | eth2 | 3.721 | 13.725 | 106 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.726 | 28.932 | 162 | 14 |
| host1 | eth2 | 13.726 | 28.932 | 17 | 165 |
| host2 | eth1 | 13.726 | 28.933 | 1415 | 15 |
| host2 | eth2 | 13.726 | 28.933 | 152 | 154 |
| host4 | eth1 | 13.723 | 28.929 | 161 | 163 |
| host4 | eth2 | 13.723 | 28.929 | 160 | 161 |
| host5 | eth1 | 13.725 | 28.930 | 162 | 165 |
| host5 | eth2 | 13.725 | 28.930 | 161 | 162 |

**Only host1 sends from the shared MAC, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.932 | 38.936 | 105 | 14 |
| host1 | eth2 | 28.932 | 38.936 | 10 | 111 |
| host2 | eth1 | 28.933 | 38.937 | 9 | 14 |
| host2 | eth2 | 28.933 | 38.937 | 61 | 66 |
| host4 | eth1 | 28.929 | 38.933 | 106 | 110 |
| host4 | eth2 | 28.929 | 38.933 | 106 | 110 |
| host5 | eth1 | 28.930 | 38.935 | 105 | 110 |
| host5 | eth2 | 28.930 | 38.935 | 105 | 110 |

**Only host1 sends from the shared MAC, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.936 | 158.985 | 1265 | 131 |
| host1 | eth2 | 38.936 | 158.985 | 127 | 1291 |
| host2 | eth1 | 38.937 | 158.985 | 118 | 134 |
| host2 | eth2 | 38.937 | 158.985 | 385 | 404 |
| host4 | eth1 | 38.933 | 158.984 | 1285 | 1306 |
| host4 | eth2 | 38.933 | 158.984 | 1259 | 1277 |
| host5 | eth1 | 38.935 | 158.985 | 1286 | 1305 |
| host5 | eth2 | 38.935 | 158.985 | 1259 | 1275 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 158.985 | 188.997 | 318 | 32 |
| host1 | eth2 | 158.985 | 188.997 | 29 | 321 |
| host2 | eth1 | 158.985 | 188.998 | 29 | 32 |
| host2 | eth2 | 158.985 | 188.998 | 29 | 32 |
| host4 | eth1 | 158.984 | 188.997 | 317 | 320 |
| host4 | eth2 | 158.984 | 188.997 | 317 | 320 |
| host5 | eth1 | 158.985 | 188.998 | 317 | 320 |
| host5 | eth2 | 158.985 | 188.998 | 317 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.255 | test | duplicate-burst-secondary-long-continuing started in lab small-shared-mac-bystanders |
| -0.609 | state | lab state before the test, try 1: pass |
| -0.570 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.544 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.541 | switch log | marker 'networka duplicate-burst-secondary-long-continuing start' written on switch1, switch2 |
| -0.285 | state | check before the steps: pass |
| -0.285 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.285 | state | Both switches run with spanning tree off. pass |
| -0.285 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.285 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.285 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.285 | state | watching MLAG state on switch1, switch2 |
| -0.285 | state | watching host bonds on host1, host2, host4, host5 |
| -0.284 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.284 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.284 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:02 |
| -0.284 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:02 |
| -0.283 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:05 |
| -0.283 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:05 |
| -0.281 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:03 |
| -0.281 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:03 |
| -0.281 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:06 |
| -0.281 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:32:01:06 |
| -0.060 | capture | started at host1:shared-mac |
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
| -0.059 | capture | started at switch1:eth3 |
| -0.059 | capture | started at switch1:eth4 |
| -0.059 | capture | started at switch1:eth5 |
| -0.059 | capture | started at switch1:eth6 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at switch2:eth2 |
| -0.059 | capture | started at switch2:eth3 |
| -0.059 | capture | started at switch2:eth4 |
| -0.059 | capture | started at switch2:eth5 |
| -0.059 | capture | started at switch2:eth6 |
| -0.005 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.863 | quiet window | clean |
| 3.863 | step | Baseline before either shared MAC sender starts |
| 13.863 | step | Both hosts send the shared MAC through the MLAG secondary |
| 29.080 | step | Only host1 sends from the shared MAC, first 10 s |
| 39.081 | step | Only host1 sends from the shared MAC, next 120 s |
| 92.305 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 92.306 | switch2 log | bridge,warning "bridge" peer link down |
| 92.335 | switch1 log | bridge,warning "bridge" peer disconnected |
| 92.336 | switch1 log | bridge,warning "bridge" peer link down |
| 92.357 | host4 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:32:01:05 → 52:54:00:06:8d:05; between 92.156 and 92.411 s |
| 92.359 | host2 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:32:01:03 → 52:54:00:06:8d:03; between 92.158 and 92.413 s |
| 92.359 | host5 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:32:01:06 → 52:54:00:06:8d:06; between 92.159 and 92.409 s |
| 92.559 | host1 eth1 | partner system 52:54:00:32:01:02 → 52:54:00:06:8d:02; between 92.359 and 92.624 s |
| 92.716 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 92.716 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 92.759 | host1 eth1 | aggregator 1 → 2, eligible yes → no; between 92.559 and 92.805 s |
| 93.560 | host1 eth1 | partner system 52:54:00:06:8d:02 → 52:54:00:32:01:02; between 93.359 and 93.624 s |
| 93.716 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 93.716 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 93.757 | host4 eth2 | aggregator 2 → 1, partner system 52:54:00:06:8d:05 → 52:54:00:32:01:05; between 93.557 and 93.812 s |
| 93.759 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:06:8d:03 → 52:54:00:32:01:03; between 93.559 and 93.806 s |
| 93.760 | host1 eth1 | aggregator 2 → 1; between 93.559 and 93.825 s |
| 93.760 | host5 eth2 | aggregator 2 → 1, partner system 52:54:00:06:8d:06 → 52:54:00:32:01:06; between 93.559 and 93.825 s |
| 93.800 | host4-to-host5-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host4:eth1 0 of 1, host4:eth2 1 of 1, host5:eth1 0 of 1, host5:eth2 0 of 1 |
| 93.957 | host4 eth2 | eligible no → yes; between 93.757 and 94.004 s |
| 93.959 | host2 eth1 | eligible no → yes; between 93.759 and 94.005 s |
| 93.960 | host1 eth1 | eligible no → yes; between 93.759 and 94.009 s |
| 93.960 | host5 eth2 | eligible no → yes; between 93.759 and 94.009 s |
| 159.081 | step | Only host1 sends from the shared MAC, last 30 s |
| 189.082 | state | MLAG-state sampling stopped |
| 189.082 | state | host-bond sampling stopped |
| 189.082 | steps | last step ended |
| 189.959 | state | check after the steps: pass |
| 189.959 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.959 | state | Both switches run with spanning tree off. pass |
| 189.959 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.959 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.959 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.959 | streams | measurement ended; captures wait for final replies |
| 190.475 | stopped | captures and streams stopped |
| 190.504 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.540 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.541 | switch log | marker 'networka duplicate-burst-secondary-long-continuing end' written on switch1, switch2 |
