# FAIL — duplicate-burst-secondary-long-continuing

Measure how long the sync exchange and any interruption between independent hosts last when host1 continues sending after host2's burst stops.

- Frame-rate check peer-link-sync: switch1:eth1: 11651 frames in 10 s, above the limit of 300, switch2:eth1: 11651 frames in 10 s, above the limit of 300.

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
| Only host1 sends from the shared MAC, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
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
| switch1:eth1 | eth.type == 0x88b5 | 46 | 4.785641 | 13.786455 | 13.786455 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 46 | 4.785645 | 13.78646 | 13.78646 | pass |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 146 | 13.834118 | 28.912856 | 28.912856 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 13.835849 | 13.835849 | 13.835849 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.853573 | 27.97063 | 27.97063 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 13.835945 | 13.835945 | 13.835945 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 12079 | 13.834441 | 28.986394 | 28.986394 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 12079 | 13.834436 | 28.986409 | 28.986409 | pass |

## Frame counts · Only host1 sends from the shared MAC, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 5598 | 29.005017 | 38.976389 | 38.976389 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 5598 | 29.005012 | 38.976392 | 38.976392 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.835849 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.835945 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 29.016858 | 38.896859 | 38.896859 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.97063 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 96 | 29.017071 | 38.897044 | 38.897044 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.970624 | pass |

## Frame counts · Only host1 sends from the shared MAC, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 67222 | 38.995096 | 158.981704 | 158.981704 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 67222 | 38.995091 | 158.981707 | 158.981707 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.835849 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.835945 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 1154 | 39.000857 | 158.912872 | 158.912872 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.97063 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 1154 | 39.001099 | 158.913108 | 158.913108 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.970624 | pass |

## Frame counts · Only host1 sends from the shared MAC, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 16808 | 158.995926 | 188.99359 | 188.99359 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 16808 | 158.995922 | 188.993585 | 188.993585 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.835849 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.835945 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 289 | 159.016868 | 188.969875 | 188.969875 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.97063 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 289 | 159.017081 | 188.970007 | 188.970007 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.970624 | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 102545 frames (51287 from 52:54:00:41:3a:01, 51258 from 52:54:00:db:c8:01), most in 10 s: 11651, from 18.9293 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5406 · fail: 11651 frames in 10 s, above the limit of 300.
- switch2:eth1 · 102545 frames (51287 from 52:54:00:41:3a:01, 51258 from 52:54:00:db:c8:01), most in 10 s: 11651, from 18.9293 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5406 · fail: 11651 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500248 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.500627 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.227 | 3.773 | 174 | 124 |
| switch1 | ether2 | -0.227 | 3.773 | 24 | 21 |
| switch1 | ether3 | -0.227 | 3.773 | 15 | 7 |
| switch1 | ether4 | -0.227 | 3.773 | 14 | 8 |
| switch1 | ether5 | -0.227 | 3.773 | 14 | 8 |
| switch1 | ether6 | -0.227 | 3.773 | 51 | 45 |
| switch1 | ether7 | -0.227 | 3.773 | 51 | 45 |
| switch1 | bridge | -0.227 | 3.773 | 0 | 3 |
| switch1 | host1 | -0.227 | 3.773 | 15 | 7 |
| switch1 | host2 | -0.227 | 3.773 | 14 | 8 |
| switch1 | host3 | -0.227 | 3.773 | 14 | 8 |
| switch1 | host4 | -0.227 | 3.773 | 51 | 45 |
| switch1 | host5 | -0.227 | 3.773 | 51 | 45 |
| switch1 | lo | -0.227 | 3.773 | 1 | 1 |
| switch1 | mgmt | -0.227 | 3.773 | 176 | 121 |
| switch2 | ether1 | -0.227 | 3.773 | 193 | 136 |
| switch2 | ether2 | -0.227 | 3.773 | 21 | 24 |
| switch2 | ether3 | -0.227 | 3.773 | 11 | 8 |
| switch2 | ether4 | -0.227 | 3.773 | 12 | 7 |
| switch2 | ether5 | -0.227 | 3.773 | 12 | 7 |
| switch2 | ether6 | -0.227 | 3.773 | 49 | 44 |
| switch2 | ether7 | -0.227 | 3.773 | 49 | 44 |
| switch2 | bridge | -0.227 | 3.773 | 0 | 3 |
| switch2 | host1 | -0.227 | 3.773 | 11 | 8 |
| switch2 | host2 | -0.227 | 3.773 | 12 | 7 |
| switch2 | host3 | -0.227 | 3.773 | 12 | 7 |
| switch2 | host4 | -0.227 | 3.773 | 49 | 44 |
| switch2 | host5 | -0.227 | 3.773 | 49 | 44 |
| switch2 | lo | -0.227 | 3.773 | 1 | 1 |
| switch2 | mgmt | -0.227 | 3.773 | 195 | 133 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.773 | 13.773 | 174 | 122 |
| switch1 | ether2 | 3.773 | 13.773 | 27 | 24 |
| switch1 | ether3 | 3.773 | 13.773 | 13 | 10 |
| switch1 | ether4 | 3.773 | 13.773 | 12 | 11 |
| switch1 | ether5 | 3.773 | 13.773 | 12 | 11 |
| switch1 | ether6 | 3.773 | 13.773 | 108 | 107 |
| switch1 | ether7 | 3.773 | 13.773 | 108 | 107 |
| switch1 | host1 | 3.773 | 13.773 | 13 | 10 |
| switch1 | host2 | 3.773 | 13.773 | 12 | 11 |
| switch1 | host3 | 3.773 | 13.773 | 12 | 11 |
| switch1 | host4 | 3.773 | 13.773 | 108 | 107 |
| switch1 | host5 | 3.773 | 13.773 | 108 | 107 |
| switch1 | mgmt | 3.773 | 13.773 | 174 | 122 |
| switch2 | ether1 | 3.773 | 13.773 | 162 | 118 |
| switch2 | ether2 | 3.773 | 13.773 | 22 | 25 |
| switch2 | ether3 | 3.773 | 13.773 | 8 | 10 |
| switch2 | ether4 | 3.773 | 13.773 | 9 | 9 |
| switch2 | ether5 | 3.773 | 13.773 | 9 | 9 |
| switch2 | ether6 | 3.773 | 13.773 | 95 | 95 |
| switch2 | ether7 | 3.773 | 13.773 | 96 | 95 |
| switch2 | host1 | 3.773 | 13.773 | 8 | 10 |
| switch2 | host2 | 3.773 | 13.773 | 9 | 9 |
| switch2 | host3 | 3.773 | 13.773 | 9 | 9 |
| switch2 | host4 | 3.773 | 13.773 | 95 | 95 |
| switch2 | host5 | 3.773 | 13.773 | 96 | 95 |
| switch2 | mgmt | 3.773 | 13.773 | 162 | 118 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.773 | 28.773 | 234 | 173 |
| switch1 | ether2 | 13.773 | 28.773 | 5972 | 5996 |
| switch1 | ether3 | 13.773 | 28.773 | 164 | 16 |
| switch1 | ether4 | 13.773 | 28.773 | 102 | 99 |
| switch1 | ether5 | 13.773 | 28.773 | 18 | 159 |
| switch1 | ether6 | 13.773 | 28.773 | 163 | 159 |
| switch1 | ether7 | 13.773 | 28.773 | 163 | 159 |
| switch1 | host1 | 13.773 | 28.773 | 164 | 16 |
| switch1 | host2 | 13.773 | 28.773 | 102 | 99 |
| switch1 | host3 | 13.773 | 28.773 | 18 | 159 |
| switch1 | host4 | 13.773 | 28.773 | 163 | 159 |
| switch1 | host5 | 13.773 | 28.773 | 163 | 159 |
| switch1 | mgmt | 13.773 | 28.773 | 234 | 172 |
| switch2 | ether1 | 13.773 | 28.773 | 265 | 193 |
| switch2 | ether2 | 13.773 | 28.773 | 5998 | 5974 |
| switch2 | ether3 | 13.773 | 28.773 | 15 | 160 |
| switch2 | ether4 | 13.773 | 28.773 | 16 | 1415 |
| switch2 | ether5 | 13.773 | 28.773 | 1560 | 15 |
| switch2 | ether6 | 13.773 | 28.773 | 170 | 169 |
| switch2 | ether7 | 13.773 | 28.773 | 169 | 169 |
| switch2 | host1 | 13.773 | 28.773 | 15 | 160 |
| switch2 | host2 | 13.773 | 28.773 | 16 | 1415 |
| switch2 | host3 | 13.773 | 28.773 | 1560 | 15 |
| switch2 | host4 | 13.773 | 28.773 | 170 | 169 |
| switch2 | host5 | 13.773 | 28.773 | 169 | 169 |
| switch2 | mgmt | 13.773 | 28.773 | 265 | 192 |

**Only host1 sends from the shared MAC, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.773 | 38.773 | 145 | 114 |
| switch1 | ether2 | 28.773 | 38.773 | 2804 | 2804 |
| switch1 | ether3 | 28.773 | 38.773 | 110 | 10 |
| switch1 | ether4 | 28.773 | 38.773 | 57 | 53 |
| switch1 | ether5 | 28.773 | 38.773 | 14 | 106 |
| switch1 | ether6 | 28.773 | 38.773 | 110 | 106 |
| switch1 | ether7 | 28.773 | 38.773 | 110 | 106 |
| switch1 | bridge | 28.773 | 38.773 | 0 | 3 |
| switch1 | host1 | 28.773 | 38.773 | 110 | 10 |
| switch1 | host2 | 28.773 | 38.773 | 57 | 53 |
| switch1 | host3 | 28.773 | 38.773 | 14 | 106 |
| switch1 | host4 | 28.773 | 38.773 | 110 | 106 |
| switch1 | host5 | 28.773 | 38.773 | 110 | 106 |
| switch1 | lo | 28.773 | 38.773 | 1 | 1 |
| switch1 | mgmt | 28.773 | 38.773 | 147 | 116 |
| switch2 | ether1 | 28.773 | 38.773 | 155 | 124 |
| switch2 | ether2 | 28.773 | 38.773 | 2809 | 2805 |
| switch2 | ether3 | 28.773 | 38.773 | 14 | 106 |
| switch2 | ether4 | 28.773 | 38.773 | 14 | 10 |
| switch2 | ether5 | 28.773 | 38.773 | 110 | 10 |
| switch2 | ether6 | 28.773 | 38.773 | 110 | 106 |
| switch2 | ether7 | 28.773 | 38.773 | 110 | 106 |
| switch2 | bridge | 28.773 | 38.773 | 0 | 3 |
| switch2 | host1 | 28.773 | 38.773 | 14 | 106 |
| switch2 | host2 | 28.773 | 38.773 | 14 | 10 |
| switch2 | host3 | 28.773 | 38.773 | 110 | 10 |
| switch2 | host4 | 28.773 | 38.773 | 110 | 106 |
| switch2 | host5 | 28.773 | 38.773 | 110 | 106 |
| switch2 | lo | 28.773 | 38.773 | 1 | 1 |
| switch2 | mgmt | 28.773 | 38.773 | 157 | 126 |

**Only host1 sends from the shared MAC, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.773 | 158.773 | 1725 | 1379 |
| switch1 | ether2 | 38.773 | 158.773 | 33355 | 33349 |
| switch1 | ether3 | 38.773 | 158.773 | 1285 | 118 |
| switch1 | ether4 | 38.773 | 158.773 | 700 | 682 |
| switch1 | ether5 | 38.773 | 158.773 | 134 | 1261 |
| switch1 | ether6 | 38.773 | 158.773 | 1279 | 1261 |
| switch1 | ether7 | 38.773 | 158.773 | 1279 | 1261 |
| switch1 | bridge | 38.773 | 158.773 | 0 | 12 |
| switch1 | host1 | 38.773 | 158.773 | 1295 | 119 |
| switch1 | host2 | 38.773 | 158.773 | 703 | 685 |
| switch1 | host3 | 38.773 | 158.773 | 135 | 1271 |
| switch1 | host4 | 38.773 | 158.773 | 1289 | 1271 |
| switch1 | host5 | 38.773 | 158.773 | 1289 | 1271 |
| switch1 | lo | 38.773 | 158.773 | 4 | 4 |
| switch1 | mgmt | 38.773 | 158.773 | 1745 | 1398 |
| switch2 | ether1 | 38.773 | 158.773 | 1806 | 1469 |
| switch2 | ether2 | 38.773 | 158.773 | 33348 | 33354 |
| switch2 | ether3 | 38.773 | 158.773 | 128 | 1261 |
| switch2 | ether4 | 38.773 | 158.773 | 130 | 114 |
| switch2 | ether5 | 38.773 | 158.773 | 1275 | 114 |
| switch2 | ether6 | 38.773 | 158.773 | 1275 | 1259 |
| switch2 | ether7 | 38.773 | 158.773 | 1275 | 1259 |
| switch2 | bridge | 38.773 | 158.773 | 0 | 12 |
| switch2 | host1 | 38.773 | 158.773 | 128 | 1261 |
| switch2 | host2 | 38.773 | 158.773 | 130 | 114 |
| switch2 | host3 | 38.773 | 158.773 | 1275 | 114 |
| switch2 | host4 | 38.773 | 158.773 | 1275 | 1259 |
| switch2 | host5 | 38.773 | 158.773 | 1275 | 1259 |
| switch2 | lo | 38.773 | 158.773 | 4 | 4 |
| switch2 | mgmt | 38.773 | 158.773 | 1814 | 1476 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.773 | 188.773 | 467 | 371 |
| switch1 | ether2 | 158.773 | 188.773 | 8685 | 8689 |
| switch1 | ether3 | 158.773 | 188.773 | 332 | 31 |
| switch1 | ether4 | 158.773 | 188.773 | 175 | 172 |
| switch1 | ether5 | 158.773 | 188.773 | 33 | 328 |
| switch1 | ether6 | 158.773 | 188.773 | 331 | 328 |
| switch1 | ether7 | 158.773 | 188.773 | 331 | 328 |
| switch1 | bridge | 158.773 | 188.773 | 0 | 3 |
| switch1 | host1 | 158.773 | 188.773 | 322 | 30 |
| switch1 | host2 | 158.773 | 188.773 | 172 | 169 |
| switch1 | host3 | 158.773 | 188.773 | 32 | 318 |
| switch1 | host4 | 158.773 | 188.773 | 321 | 318 |
| switch1 | host5 | 158.773 | 188.773 | 321 | 318 |
| switch1 | lo | 158.773 | 188.773 | 1 | 1 |
| switch1 | mgmt | 158.773 | 188.773 | 457 | 361 |
| switch2 | ether1 | 158.773 | 188.773 | 456 | 376 |
| switch2 | ether2 | 158.773 | 188.773 | 8405 | 8409 |
| switch2 | ether3 | 158.773 | 188.773 | 32 | 317 |
| switch2 | ether4 | 158.773 | 188.773 | 32 | 29 |
| switch2 | ether5 | 158.773 | 188.773 | 320 | 29 |
| switch2 | ether6 | 158.773 | 188.773 | 320 | 317 |
| switch2 | ether7 | 158.773 | 188.773 | 321 | 317 |
| switch2 | bridge | 158.773 | 188.773 | 0 | 3 |
| switch2 | host1 | 158.773 | 188.773 | 32 | 317 |
| switch2 | host2 | 158.773 | 188.773 | 32 | 29 |
| switch2 | host3 | 158.773 | 188.773 | 320 | 29 |
| switch2 | host4 | 158.773 | 188.773 | 320 | 317 |
| switch2 | host5 | 158.773 | 188.773 | 321 | 317 |
| switch2 | lo | 158.773 | 188.773 | 1 | 1 |
| switch2 | mgmt | 158.773 | 188.773 | 458 | 378 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 946 samples, 0 unreachable, longest interval 0.200809 s.
- host2 · 946 samples, 0 unreachable, longest interval 0.202624 s.
- host4 · 946 samples, 0 unreachable, longest interval 0.200798 s.
- host5 · 946 samples, 0 unreachable, longest interval 0.201019 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.027 | 3.775 | 4 | 8 |
| host1 | eth2 | -0.027 | 3.775 | 4 | 9 |
| host2 | eth1 | -0.026 | 3.775 | 3 | 8 |
| host2 | eth2 | -0.026 | 3.775 | 3 | 9 |
| host4 | eth1 | -0.026 | 3.776 | 40 | 44 |
| host4 | eth2 | -0.026 | 3.776 | 39 | 44 |
| host5 | eth1 | -0.026 | 3.775 | 39 | 45 |
| host5 | eth2 | -0.026 | 3.775 | 39 | 44 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.775 | 13.779 | 12 | 9 |
| host1 | eth2 | 3.775 | 13.779 | 12 | 16 |
| host2 | eth1 | 3.775 | 13.779 | 10 | 10 |
| host2 | eth2 | 3.775 | 13.779 | 13 | 15 |
| host4 | eth1 | 3.776 | 13.780 | 108 | 111 |
| host4 | eth2 | 3.776 | 13.780 | 107 | 107 |
| host5 | eth1 | 3.775 | 13.779 | 107 | 108 |
| host5 | eth2 | 3.775 | 13.779 | 106 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.779 | 28.985 | 161 | 14 |
| host1 | eth2 | 13.779 | 28.985 | 14 | 164 |
| host2 | eth1 | 13.779 | 28.986 | 1414 | 15 |
| host2 | eth2 | 13.779 | 28.986 | 98 | 100 |
| host4 | eth1 | 13.780 | 28.986 | 161 | 163 |
| host4 | eth2 | 13.780 | 28.986 | 160 | 161 |
| host5 | eth1 | 13.779 | 28.985 | 162 | 166 |
| host5 | eth2 | 13.779 | 28.985 | 161 | 162 |

**Only host1 sends from the shared MAC, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.985 | 38.989 | 106 | 14 |
| host1 | eth2 | 28.985 | 38.989 | 10 | 110 |
| host2 | eth1 | 28.986 | 38.990 | 10 | 14 |
| host2 | eth2 | 28.986 | 38.990 | 54 | 58 |
| host4 | eth1 | 28.986 | 38.990 | 106 | 110 |
| host4 | eth2 | 28.986 | 38.990 | 106 | 110 |
| host5 | eth1 | 28.985 | 38.990 | 106 | 110 |
| host5 | eth2 | 28.985 | 38.990 | 106 | 111 |

**Only host1 sends from the shared MAC, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.989 | 158.848 | 1269 | 129 |
| host1 | eth2 | 38.989 | 158.848 | 119 | 1293 |
| host2 | eth1 | 38.990 | 158.850 | 115 | 131 |
| host2 | eth2 | 38.990 | 158.850 | 683 | 701 |
| host4 | eth1 | 38.990 | 158.847 | 1269 | 1287 |
| host4 | eth2 | 38.990 | 158.847 | 1267 | 1283 |
| host5 | eth1 | 38.990 | 158.847 | 1269 | 1287 |
| host5 | eth2 | 38.990 | 158.847 | 1267 | 1282 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 158.848 | 188.863 | 318 | 33 |
| host1 | eth2 | 158.848 | 188.863 | 30 | 323 |
| host2 | eth1 | 158.850 | 188.863 | 29 | 33 |
| host2 | eth2 | 158.850 | 188.863 | 170 | 174 |
| host4 | eth1 | 158.847 | 188.863 | 318 | 322 |
| host4 | eth2 | 158.847 | 188.863 | 318 | 322 |
| host5 | eth1 | 158.847 | 188.863 | 318 | 322 |
| host5 | eth2 | 158.847 | 188.863 | 318 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.131 | test | duplicate-burst-secondary-long-continuing started in lab small-shared-mac-bystanders |
| -0.544 | state | lab state before the test, try 1: pass |
| -0.509 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.480 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.479 | switch log | marker 'networka duplicate-burst-secondary-long-continuing start' written on switch1, switch2 |
| -0.228 | state | check before the steps: pass |
| -0.228 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.228 | state | Both switches run with spanning tree off. pass |
| -0.228 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.228 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.228 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.228 | state | watching MLAG state on switch1, switch2 |
| -0.228 | state | watching host bonds on host1, host2, host4, host5 |
| -0.227 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.227 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:db:c8:02 |
| -0.227 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:db:c8:02 |
| -0.227 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.227 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:db:c8:03 |
| -0.227 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:db:c8:03 |
| -0.226 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:db:c8:06 |
| -0.226 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:db:c8:06 |
| -0.226 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:db:c8:05 |
| -0.226 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:db:c8:05 |
| -0.059 | capture | started at host1:shared-mac |
| -0.059 | capture | started at host2:shared-mac |
| -0.059 | capture | started at host3:bond0 |
| -0.059 | capture | started at host4:bond0 |
| -0.059 | capture | started at host4:eth1 |
| -0.059 | capture | started at host4:eth2 |
| -0.059 | capture | started at host5:bond0 |
| -0.059 | capture | started at host5:eth1 |
| -0.059 | capture | started at host5:eth2 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch1:eth2 |
| -0.059 | capture | started at switch1:eth3 |
| -0.058 | capture | started at switch1:eth4 |
| -0.058 | capture | started at switch1:eth5 |
| -0.058 | capture | started at switch1:eth6 |
| -0.058 | capture | started at switch2:eth1 |
| -0.058 | capture | started at switch2:eth2 |
| -0.058 | capture | started at switch2:eth3 |
| -0.058 | capture | started at switch2:eth4 |
| -0.058 | capture | started at switch2:eth5 |
| -0.058 | capture | started at switch2:eth6 |
| -0.004 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.001 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.814 | quiet window | clean |
| 3.814 | step | Baseline before either shared MAC sender starts |
| 13.814 | step | Both hosts send the shared MAC through the MLAG secondary |
| 28.991 | step | Only host1 sends from the shared MAC, first 10 s |
| 38.991 | step | Only host1 sends from the shared MAC, next 120 s |
| 158.991 | step | Only host1 sends from the shared MAC, last 30 s |
| 188.994 | state | MLAG-state sampling stopped |
| 188.994 | state | host-bond sampling stopped |
| 188.994 | steps | last step ended |
| 189.860 | state | check after the steps: pass |
| 189.860 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.860 | state | Both switches run with spanning tree off. pass |
| 189.860 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.860 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.860 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.860 | streams | measurement ended; captures wait for final replies |
| 190.377 | stopped | captures and streams stopped |
| 190.413 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.451 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.453 | switch log | marker 'networka duplicate-burst-secondary-long-continuing end' written on switch1, switch2 |
