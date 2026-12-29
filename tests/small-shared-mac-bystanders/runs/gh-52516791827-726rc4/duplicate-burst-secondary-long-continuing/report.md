# FAIL — duplicate-burst-secondary-long-continuing

Measure how long the sync exchange and any interruption between independent hosts last when host1 continues sending after host2's burst stops.

- Step Only host1 sends from the shared MAC, next 120 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 16141 frames in 10 s, above the limit of 300, switch2:eth1: 16141 frames in 10 s, above the limit of 300.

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
| Only host1 sends from the shared MAC, next 120 s | host4:bond0 → host5:bond0 | 0 s | 4 at one ping every 100 ms | 0.104039 to 0.312011 s | fail |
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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.702924 | 13.703946 | 13.703946 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.702936 | 13.703953 | 13.703953 | pass |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 147 | 13.942166 | 29.128117 | 29.128117 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 14.048829 | 14.048829 | 14.048829 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.969016 | 28.137683 | 28.137683 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 14.049088 | 14.049088 | 14.049088 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 8733 | 13.969424 | 28.652005 | 28.652005 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 8733 | 13.969415 | 28.652003 | 28.652003 | pass |

## Frame counts · Only host1 sends from the shared MAC, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 11955 | 29.633645 | 39.000963 | 39.000963 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 11955 | 29.633654 | 39.00096 | 39.00096 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.048829 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.049088 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 29.2321 | 39.112104 | 39.112104 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.137683 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 96 | 29.232227 | 39.112246 | 39.112246 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.137675 | pass |

## Frame counts · Only host1 sends from the shared MAC, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 106982 | 39.983368 | 158.734014 | 158.734014 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 106982 | 39.98338 | 158.73402 | 158.73402 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 10 | 137.080087 | 138.017104 | 138.017104 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.049088 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 10 | 137.080261 | 138.017245 | 138.017245 | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 1144 | 39.216116 | 159.128091 | 159.128091 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.137683 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 1141 | 39.216257 | 159.12822 | 159.12822 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.137675 | pass |

## Frame counts · Only host1 sends from the shared MAC, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 159.732931 | 188.73436 | 188.73436 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 159.732942 | 188.734371 | 188.734371 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 138.017104 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.049088 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 138.017245 | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 288 | 159.232099 | 189.080116 | 189.080116 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.137683 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 288 | 159.232239 | 189.080268 | 189.080268 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.137675 | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 127886 frames (61227 from 52:54:00:1c:e8:01, 66659 from 52:54:00:97:3e:01), most in 10 s: 16141, from 26.0131 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5164 · fail: 16141 frames in 10 s, above the limit of 300.
- switch2:eth1 · 127886 frames (61227 from 52:54:00:1c:e8:01, 66659 from 52:54:00:97:3e:01), most in 10 s: 16141, from 26.0131 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5164 · fail: 16141 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500559 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.501198 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.192 | 3.808 | 183 | 138 |
| switch1 | ether2 | -0.192 | 3.808 | 22 | 19 |
| switch1 | ether3 | -0.192 | 3.808 | 15 | 6 |
| switch1 | ether4 | -0.192 | 3.808 | 14 | 7 |
| switch1 | ether5 | -0.192 | 3.808 | 14 | 7 |
| switch1 | ether6 | -0.192 | 3.808 | 50 | 43 |
| switch1 | ether7 | -0.192 | 3.808 | 51 | 44 |
| switch1 | bridge | -0.192 | 3.808 | 0 | 3 |
| switch1 | host1 | -0.192 | 3.808 | 15 | 6 |
| switch1 | host2 | -0.192 | 3.808 | 14 | 7 |
| switch1 | host3 | -0.192 | 3.808 | 14 | 7 |
| switch1 | host4 | -0.192 | 3.808 | 50 | 43 |
| switch1 | host5 | -0.192 | 3.808 | 51 | 44 |
| switch1 | lo | -0.192 | 3.808 | 1 | 1 |
| switch1 | mgmt | -0.192 | 3.808 | 185 | 135 |
| switch2 | ether1 | -0.191 | 3.809 | 193 | 136 |
| switch2 | ether2 | -0.191 | 3.809 | 21 | 24 |
| switch2 | ether3 | -0.191 | 3.809 | 11 | 8 |
| switch2 | ether4 | -0.191 | 3.809 | 12 | 7 |
| switch2 | ether5 | -0.191 | 3.809 | 12 | 7 |
| switch2 | ether6 | -0.191 | 3.809 | 49 | 43 |
| switch2 | ether7 | -0.191 | 3.809 | 49 | 44 |
| switch2 | bridge | -0.191 | 3.809 | 0 | 3 |
| switch2 | host1 | -0.191 | 3.809 | 11 | 8 |
| switch2 | host2 | -0.191 | 3.809 | 12 | 7 |
| switch2 | host3 | -0.191 | 3.809 | 12 | 7 |
| switch2 | host4 | -0.191 | 3.809 | 49 | 43 |
| switch2 | host5 | -0.191 | 3.809 | 49 | 44 |
| switch2 | lo | -0.191 | 3.809 | 1 | 1 |
| switch2 | mgmt | -0.191 | 3.809 | 195 | 133 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.808 | 13.808 | 177 | 127 |
| switch1 | ether2 | 3.808 | 13.808 | 28 | 25 |
| switch1 | ether3 | 3.808 | 13.808 | 13 | 9 |
| switch1 | ether4 | 3.808 | 13.808 | 12 | 10 |
| switch1 | ether5 | 3.808 | 13.808 | 12 | 10 |
| switch1 | ether6 | 3.808 | 13.808 | 109 | 107 |
| switch1 | ether7 | 3.808 | 13.808 | 108 | 106 |
| switch1 | host1 | 3.808 | 13.808 | 13 | 9 |
| switch1 | host2 | 3.808 | 13.808 | 12 | 10 |
| switch1 | host3 | 3.808 | 13.808 | 12 | 10 |
| switch1 | host4 | 3.808 | 13.808 | 109 | 107 |
| switch1 | host5 | 3.808 | 13.808 | 108 | 106 |
| switch1 | mgmt | 3.808 | 13.808 | 177 | 126 |
| switch2 | ether1 | 3.809 | 13.809 | 179 | 128 |
| switch2 | ether2 | 3.809 | 13.809 | 25 | 28 |
| switch2 | ether3 | 3.809 | 13.809 | 9 | 10 |
| switch2 | ether4 | 3.809 | 13.809 | 10 | 9 |
| switch2 | ether5 | 3.809 | 13.809 | 10 | 9 |
| switch2 | ether6 | 3.809 | 13.809 | 106 | 106 |
| switch2 | ether7 | 3.809 | 13.809 | 106 | 105 |
| switch2 | host1 | 3.809 | 13.809 | 9 | 10 |
| switch2 | host2 | 3.809 | 13.809 | 10 | 9 |
| switch2 | host3 | 3.809 | 13.809 | 10 | 9 |
| switch2 | host4 | 3.809 | 13.809 | 106 | 106 |
| switch2 | host5 | 3.809 | 13.809 | 106 | 105 |
| switch2 | mgmt | 3.809 | 13.809 | 179 | 128 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.808 | 28.808 | 265 | 196 |
| switch1 | ether2 | 13.808 | 28.808 | 4448 | 4291 |
| switch1 | ether3 | 13.808 | 28.808 | 161 | 17 |
| switch1 | ether4 | 13.808 | 28.808 | 147 | 146 |
| switch1 | ether5 | 13.808 | 28.808 | 17 | 159 |
| switch1 | ether6 | 13.808 | 28.808 | 162 | 160 |
| switch1 | ether7 | 13.808 | 28.808 | 162 | 161 |
| switch1 | host1 | 13.808 | 28.808 | 161 | 17 |
| switch1 | host2 | 13.808 | 28.808 | 147 | 146 |
| switch1 | host3 | 13.808 | 28.808 | 17 | 159 |
| switch1 | host4 | 13.808 | 28.808 | 162 | 160 |
| switch1 | host5 | 13.808 | 28.808 | 162 | 161 |
| switch1 | mgmt | 13.808 | 28.808 | 265 | 196 |
| switch2 | ether1 | 13.809 | 28.809 | 269 | 195 |
| switch2 | ether2 | 13.809 | 28.809 | 4291 | 4448 |
| switch2 | ether3 | 13.809 | 28.809 | 13 | 159 |
| switch2 | ether4 | 13.809 | 28.809 | 14 | 1415 |
| switch2 | ether5 | 13.809 | 28.809 | 1557 | 15 |
| switch2 | ether6 | 13.809 | 28.809 | 159 | 159 |
| switch2 | ether7 | 13.809 | 28.809 | 160 | 160 |
| switch2 | host1 | 13.809 | 28.809 | 13 | 159 |
| switch2 | host2 | 13.809 | 28.809 | 14 | 1415 |
| switch2 | host3 | 13.809 | 28.809 | 1557 | 15 |
| switch2 | host4 | 13.809 | 28.809 | 159 | 159 |
| switch2 | host5 | 13.809 | 28.809 | 160 | 160 |
| switch2 | mgmt | 13.809 | 28.809 | 269 | 194 |

**Only host1 sends from the shared MAC, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.808 | 38.808 | 163 | 124 |
| switch1 | ether2 | 28.808 | 38.808 | 5959 | 5446 |
| switch1 | ether3 | 28.808 | 38.808 | 112 | 9 |
| switch1 | ether4 | 28.808 | 38.808 | 56 | 50 |
| switch1 | ether5 | 28.808 | 38.808 | 15 | 106 |
| switch1 | ether6 | 28.808 | 38.808 | 110 | 106 |
| switch1 | ether7 | 28.808 | 38.808 | 111 | 105 |
| switch1 | bridge | 28.808 | 38.808 | 0 | 3 |
| switch1 | host1 | 28.808 | 38.808 | 112 | 9 |
| switch1 | host2 | 28.808 | 38.808 | 56 | 50 |
| switch1 | host3 | 28.808 | 38.808 | 15 | 106 |
| switch1 | host4 | 28.808 | 38.808 | 110 | 106 |
| switch1 | host5 | 28.808 | 38.808 | 111 | 105 |
| switch1 | lo | 28.808 | 38.808 | 1 | 1 |
| switch1 | mgmt | 28.808 | 38.808 | 165 | 126 |
| switch2 | ether1 | 28.809 | 38.809 | 160 | 122 |
| switch2 | ether2 | 28.809 | 38.809 | 5446 | 5959 |
| switch2 | ether3 | 28.809 | 38.809 | 14 | 106 |
| switch2 | ether4 | 28.809 | 38.809 | 14 | 9 |
| switch2 | ether5 | 28.809 | 38.809 | 111 | 9 |
| switch2 | ether6 | 28.809 | 38.809 | 110 | 106 |
| switch2 | ether7 | 28.809 | 38.809 | 110 | 105 |
| switch2 | bridge | 28.809 | 38.809 | 0 | 3 |
| switch2 | host1 | 28.809 | 38.809 | 14 | 106 |
| switch2 | host2 | 28.809 | 38.809 | 14 | 9 |
| switch2 | host3 | 28.809 | 38.809 | 111 | 9 |
| switch2 | host4 | 28.809 | 38.809 | 110 | 106 |
| switch2 | host5 | 28.809 | 38.809 | 110 | 105 |
| switch2 | lo | 28.809 | 38.809 | 1 | 1 |
| switch2 | mgmt | 28.809 | 38.809 | 162 | 124 |

**Only host1 sends from the shared MAC, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.808 | 158.808 | 2097 | 1542 |
| switch1 | ether2 | 38.808 | 158.808 | 56181 | 51409 |
| switch1 | ether3 | 38.808 | 158.808 | 1290 | 130 |
| switch1 | ether4 | 38.808 | 158.808 | 624 | 607 |
| switch1 | ether5 | 38.808 | 158.808 | 145 | 1268 |
| switch1 | ether6 | 38.808 | 158.808 | 1299 | 1280 |
| switch1 | ether7 | 38.808 | 158.808 | 1298 | 1281 |
| switch1 | bridge | 38.808 | 158.808 | 4 | 16 |
| switch1 | host1 | 38.808 | 158.808 | 1290 | 130 |
| switch1 | host2 | 38.808 | 158.808 | 624 | 607 |
| switch1 | host3 | 38.808 | 158.808 | 145 | 1268 |
| switch1 | host4 | 38.808 | 158.808 | 1299 | 1280 |
| switch1 | host5 | 38.808 | 158.808 | 1298 | 1281 |
| switch1 | lo | 38.808 | 158.808 | 4 | 4 |
| switch1 | mgmt | 38.808 | 158.808 | 2104 | 1548 |
| switch2 | ether1 | 38.809 | 158.809 | 1960 | 1553 |
| switch2 | ether2 | 38.809 | 158.809 | 51409 | 56181 |
| switch2 | ether3 | 38.809 | 158.809 | 132 | 1263 |
| switch2 | ether4 | 38.809 | 158.809 | 134 | 118 |
| switch2 | ether5 | 38.809 | 158.809 | 1274 | 118 |
| switch2 | ether6 | 38.809 | 158.809 | 1275 | 1261 |
| switch2 | ether7 | 38.809 | 158.809 | 1275 | 1259 |
| switch2 | bridge | 38.809 | 158.809 | 4 | 16 |
| switch2 | host1 | 38.809 | 158.809 | 132 | 1263 |
| switch2 | host2 | 38.809 | 158.809 | 134 | 118 |
| switch2 | host3 | 38.809 | 158.809 | 1274 | 118 |
| switch2 | host4 | 38.809 | 158.809 | 1275 | 1261 |
| switch2 | host5 | 38.809 | 158.809 | 1275 | 1259 |
| switch2 | lo | 38.809 | 158.809 | 4 | 4 |
| switch2 | mgmt | 38.809 | 158.809 | 1967 | 1559 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.808 | 188.808 | 544 | 395 |
| switch1 | ether2 | 158.808 | 188.808 | 76 | 76 |
| switch1 | ether3 | 158.808 | 188.808 | 322 | 28 |
| switch1 | ether4 | 158.808 | 188.808 | 32 | 28 |
| switch1 | ether5 | 158.808 | 188.808 | 32 | 317 |
| switch1 | ether6 | 158.808 | 188.808 | 321 | 317 |
| switch1 | ether7 | 158.808 | 188.808 | 320 | 316 |
| switch1 | bridge | 158.808 | 188.808 | 0 | 3 |
| switch1 | host1 | 158.808 | 188.808 | 322 | 28 |
| switch1 | host2 | 158.808 | 188.808 | 32 | 28 |
| switch1 | host3 | 158.808 | 188.808 | 32 | 317 |
| switch1 | host4 | 158.808 | 188.808 | 321 | 317 |
| switch1 | host5 | 158.808 | 188.808 | 320 | 316 |
| switch1 | lo | 158.808 | 188.808 | 1 | 1 |
| switch1 | mgmt | 158.808 | 188.808 | 546 | 396 |
| switch2 | ether1 | 158.809 | 188.809 | 546 | 395 |
| switch2 | ether2 | 158.809 | 188.809 | 76 | 76 |
| switch2 | ether3 | 158.809 | 188.809 | 32 | 317 |
| switch2 | ether4 | 158.809 | 188.809 | 32 | 28 |
| switch2 | ether5 | 158.809 | 188.809 | 321 | 28 |
| switch2 | ether6 | 158.809 | 188.809 | 320 | 317 |
| switch2 | ether7 | 158.809 | 188.809 | 320 | 316 |
| switch2 | bridge | 158.809 | 188.809 | 0 | 3 |
| switch2 | host1 | 158.809 | 188.809 | 32 | 317 |
| switch2 | host2 | 158.809 | 188.809 | 32 | 28 |
| switch2 | host3 | 158.809 | 188.809 | 321 | 28 |
| switch2 | host4 | 158.809 | 188.809 | 320 | 317 |
| switch2 | host5 | 158.809 | 188.809 | 320 | 316 |
| switch2 | lo | 158.809 | 188.809 | 1 | 1 |
| switch2 | mgmt | 158.809 | 188.809 | 548 | 397 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 947 samples, 0 unreachable, longest interval 0.201163 s.
- host2 · 947 samples, 0 unreachable, longest interval 0.201481 s.
- host4 · 947 samples, 0 unreachable, longest interval 0.201411 s.
- host5 · 947 samples, 0 unreachable, longest interval 0.202326 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.191 | 3.811 | 4 | 9 |
| host1 | eth2 | -0.191 | 3.811 | 4 | 9 |
| host2 | eth1 | -0.190 | 3.811 | 4 | 9 |
| host2 | eth2 | -0.190 | 3.811 | 4 | 9 |
| host4 | eth1 | -0.190 | 3.812 | 41 | 47 |
| host4 | eth2 | -0.190 | 3.812 | 41 | 47 |
| host5 | eth1 | -0.189 | 3.813 | 42 | 47 |
| host5 | eth2 | -0.189 | 3.813 | 42 | 47 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.811 | 13.816 | 10 | 9 |
| host1 | eth2 | 3.811 | 13.816 | 9 | 13 |
| host2 | eth1 | 3.811 | 13.817 | 9 | 10 |
| host2 | eth2 | 3.811 | 13.817 | 10 | 12 |
| host4 | eth1 | 3.812 | 13.817 | 107 | 108 |
| host4 | eth2 | 3.812 | 13.817 | 106 | 106 |
| host5 | eth1 | 3.813 | 13.818 | 106 | 108 |
| host5 | eth2 | 3.813 | 13.818 | 105 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.816 | 29.023 | 162 | 14 |
| host1 | eth2 | 13.816 | 29.023 | 17 | 165 |
| host2 | eth1 | 13.817 | 29.024 | 1415 | 15 |
| host2 | eth2 | 13.817 | 29.024 | 146 | 148 |
| host4 | eth1 | 13.817 | 29.024 | 162 | 163 |
| host4 | eth2 | 13.817 | 29.024 | 161 | 160 |
| host5 | eth1 | 13.818 | 29.024 | 162 | 164 |
| host5 | eth2 | 13.818 | 29.024 | 161 | 161 |

**Only host1 sends from the shared MAC, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 29.023 | 39.028 | 105 | 14 |
| host1 | eth2 | 29.023 | 39.028 | 9 | 110 |
| host2 | eth1 | 29.024 | 39.028 | 9 | 14 |
| host2 | eth2 | 29.024 | 39.028 | 50 | 55 |
| host4 | eth1 | 29.024 | 39.029 | 105 | 110 |
| host4 | eth2 | 29.024 | 39.029 | 105 | 111 |
| host5 | eth1 | 29.024 | 39.029 | 105 | 110 |
| host5 | eth2 | 29.024 | 39.029 | 105 | 110 |

**Only host1 sends from the shared MAC, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.028 | 159.087 | 1265 | 131 |
| host1 | eth2 | 39.028 | 159.087 | 130 | 1293 |
| host2 | eth1 | 39.028 | 159.087 | 118 | 133 |
| host2 | eth2 | 39.028 | 159.087 | 607 | 624 |
| host4 | eth1 | 39.029 | 159.087 | 1282 | 1301 |
| host4 | eth2 | 39.029 | 159.087 | 1263 | 1275 |
| host5 | eth1 | 39.029 | 159.091 | 1282 | 1299 |
| host5 | eth2 | 39.029 | 159.091 | 1260 | 1276 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 159.087 | 189.101 | 317 | 32 |
| host1 | eth2 | 159.087 | 189.101 | 29 | 320 |
| host2 | eth1 | 159.087 | 189.102 | 29 | 32 |
| host2 | eth2 | 159.087 | 189.102 | 29 | 32 |
| host4 | eth1 | 159.087 | 189.101 | 317 | 320 |
| host4 | eth2 | 159.087 | 189.101 | 317 | 320 |
| host5 | eth1 | 159.091 | 189.105 | 317 | 320 |
| host5 | eth2 | 159.091 | 189.105 | 317 | 320 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.202 | test | duplicate-burst-secondary-long-continuing started in lab small-shared-mac-bystanders |
| -0.534 | state | lab state before the test, try 1: pass |
| -0.509 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.473 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.458 | switch log | marker 'networka duplicate-burst-secondary-long-continuing start' written on switch1, switch2 |
| -0.192 | state | check before the steps: pass |
| -0.192 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.192 | state | Both switches run with spanning tree off. pass |
| -0.192 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.192 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.192 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.192 | state | watching MLAG state on switch1, switch2 |
| -0.192 | state | watching host bonds on host1, host2, host4, host5 |
| -0.192 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.191 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.191 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:3e:02 |
| -0.191 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:3e:02 |
| -0.190 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:97:3e:03 |
| -0.190 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:97:3e:03 |
| -0.190 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:97:3e:05 |
| -0.190 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:97:3e:05 |
| -0.189 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:3e:06 |
| -0.189 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:97:3e:06 |
| -0.114 | capture | started at host4:bond0 |
| -0.062 | capture | started at host1:shared-mac |
| -0.062 | capture | started at host2:shared-mac |
| -0.062 | capture | started at host3:bond0 |
| -0.062 | capture | started at host4:eth1 |
| -0.061 | capture | started at host4:eth2 |
| -0.061 | capture | started at host5:bond0 |
| -0.061 | capture | started at host5:eth1 |
| -0.061 | capture | started at host5:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch1:eth2 |
| -0.061 | capture | started at switch1:eth3 |
| -0.061 | capture | started at switch1:eth4 |
| -0.061 | capture | started at switch1:eth5 |
| -0.061 | capture | started at switch1:eth6 |
| -0.061 | capture | started at switch2:eth1 |
| -0.061 | capture | started at switch2:eth2 |
| -0.061 | capture | started at switch2:eth3 |
| -0.060 | capture | started at switch2:eth4 |
| -0.060 | capture | started at switch2:eth5 |
| -0.060 | capture | started at switch2:eth6 |
| -0.006 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.912 | quiet window | clean |
| 3.913 | step | Baseline before either shared MAC sender starts |
| 13.913 | step | Both hosts send the shared MAC through the MLAG secondary |
| 29.159 | step | Only host1 sends from the shared MAC, first 10 s |
| 39.159 | step | Only host1 sends from the shared MAC, next 120 s |
| 136.705 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 136.706 | switch2 log | bridge,warning "bridge" peer link down |
| 136.731 | switch1 log | bridge,warning "bridge" peer disconnected |
| 136.731 | switch1 log | bridge,warning "bridge" peer link down |
| 136.808 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 136.809 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 136.969 | host4-to-host5-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at host4:eth1 0 of 2, host4:eth2 2 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2 |
| 137.077 | host1 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:97:3e:02 → 52:54:00:1c:e8:02; between 136.876 and 137.141 s |
| 137.077 | host2 eth1 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:97:3e:03 → 52:54:00:1c:e8:03; between 136.877 and 137.142 s |
| 137.078 | host4 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:97:3e:05 → 52:54:00:1c:e8:05; between 136.877 and 137.132 s |
| 137.082 | host5 eth2 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:97:3e:06 → 52:54:00:1c:e8:06; between 136.881 and 137.138 s |
| 137.808 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 137.809 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 138.077 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:1c:e8:02 → 52:54:00:97:3e:02; between 137.877 and 138.123 s |
| 138.078 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:1c:e8:03 → 52:54:00:97:3e:03; between 137.877 and 138.143 s |
| 138.078 | host4 eth2 | aggregator 1 → 2, partner system 52:54:00:1c:e8:05 → 52:54:00:97:3e:05; between 137.877 and 138.143 s |
| 138.082 | host5 eth2 | aggregator 2 → 1, partner system 52:54:00:1c:e8:06 → 52:54:00:97:3e:06; between 137.882 and 138.147 s |
| 138.112 | host4-to-host5-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host4:eth1 0 of 2, host4:eth2 2 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2 |
| 138.277 | host1 eth1 | eligible no → yes; between 138.077 and 138.332 s |
| 138.278 | host2 eth1 | eligible no → yes; between 138.077 and 138.342 s |
| 138.278 | host4 eth2 | eligible no → yes; between 138.077 and 138.343 s |
| 138.283 | host5 eth2 | eligible no → yes; between 138.082 and 138.337 s |
| 159.159 | step | Only host1 sends from the shared MAC, last 30 s |
| 189.160 | state | MLAG-state sampling stopped |
| 189.171 | state | host-bond sampling stopped |
| 189.171 | steps | last step ended |
| 190.061 | state | check after the steps: pass |
| 190.061 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 190.061 | state | Both switches run with spanning tree off. pass |
| 190.061 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 190.061 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 190.061 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 190.061 | streams | measurement ended; captures wait for final replies |
| 190.576 | stopped | captures and streams stopped |
| 190.617 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.648 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.652 | switch log | marker 'networka duplicate-burst-secondary-long-continuing end' written on switch1, switch2 |
