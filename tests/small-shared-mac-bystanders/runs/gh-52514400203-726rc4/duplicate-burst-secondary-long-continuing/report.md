# FAIL — duplicate-burst-secondary-long-continuing

Measure how long the sync exchange and any interruption between independent hosts last when host1 continues sending after host2's burst stops.

- Step Baseline before either shared MAC sender starts is error.
- Step Both hosts send the shared MAC through the MLAG secondary is error.
- Step Only host1 sends from the shared MAC, first 10 s is error.
- Step Only host1 sends from the shared MAC, next 120 s is error.
- Step Only host1 sends from the shared MAC, last 30 s is error.
- Frame-rate check peer-link-sync: switch1:eth1: 14507 frames in 10 s, above the limit of 300, switch2:eth1: 14507 frames in 10 s, above the limit of 300.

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
- host4-to-host5-via-switch2 requests at host4:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 requests at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host5:eth2 · 97 of 97 delivered pings.
- host4-to-host5-via-switch2 replies at host4:eth2 · 97 of 97 delivered pings.

## Frame counts · Baseline before either shared MAC sender starts

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 147 | 13.867588 | 29.043521 | 29.043521 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 13.972146 | 13.972146 | 13.972146 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.889264 | 28.035296 | 28.035296 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 13.972346 | 13.972346 | 13.972346 | pass |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |

## Frame counts · Only host1 sends from the shared MAC, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.972146 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.972346 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 29.148518 | 39.019537 | 39.019537 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.035296 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 96 | 29.148644 | 39.019668 | 39.019668 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.035289 | pass |

## Frame counts · Only host1 sends from the shared MAC, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.972146 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.972346 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 1154 | 39.123497 | 159.028527 | 159.028527 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.035296 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 1154 | 39.123613 | 159.028663 | 159.028663 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.035289 | pass |

## Frame counts · Only host1 sends from the shared MAC, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.972146 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.972346 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 288 | 159.132516 | 188.98053 | 188.98053 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.035296 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 288 | 159.132796 | 188.980751 | 188.980751 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.035289 | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 149644 frames (75020 from 52:54:00:b7:8c:01, 74624 from 52:54:00:cb:21:01), most in 10 s: 14507, from 15.0118 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 4721 · fail: 14507 frames in 10 s, above the limit of 300.
- switch2:eth1 · 149549 frames (74974 from 52:54:00:b7:8c:01, 74575 from 52:54:00:cb:21:01), most in 10 s: 14507, from 15.0118 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 4721 · fail: 14507 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500509 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.500997 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.181 | 3.819 | 193 | 131 |
| switch1 | ether2 | -0.181 | 3.819 | 18 | 17 |
| switch1 | ether3 | -0.181 | 3.819 | 11 | 5 |
| switch1 | ether4 | -0.181 | 3.819 | 11 | 5 |
| switch1 | ether5 | -0.181 | 3.819 | 10 | 6 |
| switch1 | ether6 | -0.181 | 3.819 | 48 | 43 |
| switch1 | ether7 | -0.181 | 3.819 | 48 | 42 |
| switch1 | bridge | -0.181 | 3.819 | 0 | 3 |
| switch1 | host1 | -0.181 | 3.819 | 11 | 5 |
| switch1 | host2 | -0.181 | 3.819 | 11 | 5 |
| switch1 | host3 | -0.181 | 3.819 | 10 | 6 |
| switch1 | host4 | -0.181 | 3.819 | 48 | 43 |
| switch1 | host5 | -0.181 | 3.819 | 48 | 42 |
| switch1 | lo | -0.181 | 3.819 | 1 | 1 |
| switch1 | mgmt | -0.181 | 3.819 | 195 | 128 |
| switch2 | ether1 | -0.181 | 3.819 | 196 | 137 |
| switch2 | ether2 | -0.181 | 3.819 | 17 | 18 |
| switch2 | ether3 | -0.181 | 3.819 | 9 | 6 |
| switch2 | ether4 | -0.181 | 3.819 | 10 | 5 |
| switch2 | ether5 | -0.181 | 3.819 | 10 | 5 |
| switch2 | ether6 | -0.181 | 3.819 | 48 | 42 |
| switch2 | ether7 | -0.181 | 3.819 | 47 | 42 |
| switch2 | bridge | -0.181 | 3.819 | 0 | 3 |
| switch2 | host1 | -0.181 | 3.819 | 9 | 6 |
| switch2 | host2 | -0.181 | 3.819 | 10 | 5 |
| switch2 | host3 | -0.181 | 3.819 | 10 | 5 |
| switch2 | host4 | -0.181 | 3.819 | 48 | 42 |
| switch2 | host5 | -0.181 | 3.819 | 47 | 42 |
| switch2 | lo | -0.181 | 3.819 | 1 | 1 |
| switch2 | mgmt | -0.181 | 3.819 | 198 | 134 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.819 | 13.819 | 179 | 123 |
| switch1 | ether2 | 3.819 | 13.819 | 27 | 24 |
| switch1 | ether3 | 3.819 | 13.819 | 13 | 10 |
| switch1 | ether4 | 3.819 | 13.819 | 12 | 11 |
| switch1 | ether5 | 3.819 | 13.819 | 12 | 11 |
| switch1 | ether6 | 3.819 | 13.819 | 108 | 107 |
| switch1 | ether7 | 3.819 | 13.819 | 108 | 107 |
| switch1 | host1 | 3.819 | 13.819 | 13 | 10 |
| switch1 | host2 | 3.819 | 13.819 | 12 | 11 |
| switch1 | host3 | 3.819 | 13.819 | 12 | 11 |
| switch1 | host4 | 3.819 | 13.819 | 108 | 107 |
| switch1 | host5 | 3.819 | 13.819 | 108 | 107 |
| switch1 | mgmt | 3.819 | 13.819 | 179 | 122 |
| switch2 | ether1 | 3.819 | 13.819 | 179 | 127 |
| switch2 | ether2 | 3.819 | 13.819 | 24 | 27 |
| switch2 | ether3 | 3.819 | 13.819 | 9 | 11 |
| switch2 | ether4 | 3.819 | 13.819 | 10 | 10 |
| switch2 | ether5 | 3.819 | 13.819 | 10 | 10 |
| switch2 | ether6 | 3.819 | 13.819 | 106 | 106 |
| switch2 | ether7 | 3.819 | 13.819 | 106 | 106 |
| switch2 | host1 | 3.819 | 13.819 | 9 | 11 |
| switch2 | host2 | 3.819 | 13.819 | 10 | 10 |
| switch2 | host3 | 3.819 | 13.819 | 10 | 10 |
| switch2 | host4 | 3.819 | 13.819 | 106 | 106 |
| switch2 | host5 | 3.819 | 13.819 | 106 | 106 |
| switch2 | mgmt | 3.819 | 13.819 | 179 | 126 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.819 | 28.819 | 261 | 186 |
| switch1 | ether2 | 13.819 | 28.819 | 8909 | 9301 |
| switch1 | ether3 | 13.819 | 28.819 | 163 | 16 |
| switch1 | ether4 | 13.819 | 28.819 | 86 | 83 |
| switch1 | ether5 | 13.819 | 28.819 | 18 | 159 |
| switch1 | ether6 | 13.819 | 28.819 | 163 | 160 |
| switch1 | ether7 | 13.819 | 28.819 | 163 | 160 |
| switch1 | host1 | 13.819 | 28.819 | 163 | 16 |
| switch1 | host2 | 13.819 | 28.819 | 86 | 83 |
| switch1 | host3 | 13.819 | 28.819 | 18 | 159 |
| switch1 | host4 | 13.819 | 28.819 | 163 | 160 |
| switch1 | host5 | 13.819 | 28.819 | 163 | 160 |
| switch1 | mgmt | 13.819 | 28.819 | 261 | 186 |
| switch2 | ether1 | 13.819 | 28.819 | 258 | 191 |
| switch2 | ether2 | 13.819 | 28.819 | 9301 | 8909 |
| switch2 | ether3 | 13.819 | 28.819 | 14 | 159 |
| switch2 | ether4 | 13.819 | 28.819 | 15 | 1414 |
| switch2 | ether5 | 13.819 | 28.819 | 1559 | 14 |
| switch2 | ether6 | 13.819 | 28.819 | 160 | 159 |
| switch2 | ether7 | 13.819 | 28.819 | 160 | 159 |
| switch2 | host1 | 13.819 | 28.819 | 14 | 159 |
| switch2 | host2 | 13.819 | 28.819 | 15 | 1414 |
| switch2 | host3 | 13.819 | 28.819 | 1559 | 14 |
| switch2 | host4 | 13.819 | 28.819 | 160 | 159 |
| switch2 | host5 | 13.819 | 28.819 | 160 | 159 |
| switch2 | mgmt | 13.819 | 28.819 | 258 | 191 |

**Only host1 sends from the shared MAC, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.819 | 38.819 | 162 | 127 |
| switch1 | ether2 | 28.819 | 38.819 | 4733 | 4731 |
| switch1 | ether3 | 28.819 | 38.819 | 111 | 10 |
| switch1 | ether4 | 28.819 | 38.819 | 60 | 56 |
| switch1 | ether5 | 28.819 | 38.819 | 14 | 107 |
| switch1 | ether6 | 28.819 | 38.819 | 110 | 106 |
| switch1 | ether7 | 28.819 | 38.819 | 110 | 106 |
| switch1 | bridge | 28.819 | 38.819 | 0 | 1 |
| switch1 | host1 | 28.819 | 38.819 | 111 | 10 |
| switch1 | host2 | 28.819 | 38.819 | 60 | 56 |
| switch1 | host3 | 28.819 | 38.819 | 14 | 107 |
| switch1 | host4 | 28.819 | 38.819 | 110 | 106 |
| switch1 | host5 | 28.819 | 38.819 | 110 | 106 |
| switch1 | lo | 28.819 | 38.819 | 1 | 1 |
| switch1 | mgmt | 28.819 | 38.819 | 164 | 129 |
| switch2 | ether1 | 28.819 | 38.819 | 159 | 123 |
| switch2 | ether2 | 28.819 | 38.819 | 4731 | 4734 |
| switch2 | ether3 | 28.819 | 38.819 | 14 | 107 |
| switch2 | ether4 | 28.819 | 38.819 | 14 | 10 |
| switch2 | ether5 | 28.819 | 38.819 | 111 | 10 |
| switch2 | ether6 | 28.819 | 38.819 | 110 | 106 |
| switch2 | ether7 | 28.819 | 38.819 | 110 | 106 |
| switch2 | bridge | 28.819 | 38.819 | 0 | 3 |
| switch2 | host1 | 28.819 | 38.819 | 14 | 107 |
| switch2 | host2 | 28.819 | 38.819 | 14 | 10 |
| switch2 | host3 | 28.819 | 38.819 | 111 | 10 |
| switch2 | host4 | 28.819 | 38.819 | 110 | 106 |
| switch2 | host5 | 28.819 | 38.819 | 110 | 106 |
| switch2 | lo | 28.819 | 38.819 | 1 | 1 |
| switch2 | mgmt | 28.819 | 38.819 | 161 | 125 |

**Only host1 sends from the shared MAC, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.819 | 158.819 | 1918 | 1499 |
| switch1 | ether2 | 38.819 | 158.819 | 49243 | 49239 |
| switch1 | ether3 | 38.819 | 158.819 | 1295 | 119 |
| switch1 | ether4 | 38.819 | 158.819 | 695 | 677 |
| switch1 | ether5 | 38.819 | 158.819 | 135 | 1271 |
| switch1 | ether6 | 38.819 | 158.819 | 1289 | 1271 |
| switch1 | ether7 | 38.819 | 158.819 | 1289 | 1271 |
| switch1 | bridge | 38.819 | 158.819 | 0 | 12 |
| switch1 | host1 | 38.819 | 158.819 | 1295 | 119 |
| switch1 | host2 | 38.819 | 158.819 | 695 | 677 |
| switch1 | host3 | 38.819 | 158.819 | 135 | 1271 |
| switch1 | host4 | 38.819 | 158.819 | 1289 | 1271 |
| switch1 | host5 | 38.819 | 158.819 | 1289 | 1271 |
| switch1 | lo | 38.819 | 158.819 | 4 | 4 |
| switch1 | mgmt | 38.819 | 158.819 | 1926 | 1506 |
| switch2 | ether1 | 38.819 | 158.819 | 1965 | 1519 |
| switch2 | ether2 | 38.819 | 158.819 | 49239 | 49242 |
| switch2 | ether3 | 38.819 | 158.819 | 129 | 1271 |
| switch2 | ether4 | 38.819 | 158.819 | 131 | 115 |
| switch2 | ether5 | 38.819 | 158.819 | 1285 | 115 |
| switch2 | ether6 | 38.819 | 158.819 | 1285 | 1269 |
| switch2 | ether7 | 38.819 | 158.819 | 1285 | 1269 |
| switch2 | bridge | 38.819 | 158.819 | 0 | 12 |
| switch2 | host1 | 38.819 | 158.819 | 129 | 1271 |
| switch2 | host2 | 38.819 | 158.819 | 131 | 115 |
| switch2 | host3 | 38.819 | 158.819 | 1285 | 115 |
| switch2 | host4 | 38.819 | 158.819 | 1285 | 1269 |
| switch2 | host5 | 38.819 | 158.819 | 1285 | 1269 |
| switch2 | lo | 38.819 | 158.819 | 4 | 4 |
| switch2 | mgmt | 38.819 | 158.819 | 1973 | 1526 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.819 | 188.819 | 494 | 375 |
| switch1 | ether2 | 158.819 | 188.819 | 11201 | 11198 |
| switch1 | ether3 | 158.819 | 188.819 | 320 | 29 |
| switch1 | ether4 | 158.819 | 188.819 | 173 | 170 |
| switch1 | ether5 | 158.819 | 188.819 | 32 | 317 |
| switch1 | ether6 | 158.819 | 188.819 | 320 | 317 |
| switch1 | ether7 | 158.819 | 188.819 | 320 | 317 |
| switch1 | bridge | 158.819 | 188.819 | 0 | 3 |
| switch1 | host1 | 158.819 | 188.819 | 320 | 29 |
| switch1 | host2 | 158.819 | 188.819 | 173 | 170 |
| switch1 | host3 | 158.819 | 188.819 | 32 | 317 |
| switch1 | host4 | 158.819 | 188.819 | 320 | 317 |
| switch1 | host5 | 158.819 | 188.819 | 320 | 317 |
| switch1 | lo | 158.819 | 188.819 | 1 | 1 |
| switch1 | mgmt | 158.819 | 188.819 | 496 | 376 |
| switch2 | ether1 | 158.819 | 188.819 | 502 | 392 |
| switch2 | ether2 | 158.819 | 188.819 | 11198 | 11201 |
| switch2 | ether3 | 158.819 | 188.819 | 32 | 317 |
| switch2 | ether4 | 158.819 | 188.819 | 32 | 29 |
| switch2 | ether5 | 158.819 | 188.819 | 320 | 29 |
| switch2 | ether6 | 158.819 | 188.819 | 320 | 317 |
| switch2 | ether7 | 158.819 | 188.819 | 320 | 317 |
| switch2 | bridge | 158.819 | 188.819 | 0 | 3 |
| switch2 | host1 | 158.819 | 188.819 | 32 | 317 |
| switch2 | host2 | 158.819 | 188.819 | 32 | 29 |
| switch2 | host3 | 158.819 | 188.819 | 320 | 29 |
| switch2 | host4 | 158.819 | 188.819 | 320 | 317 |
| switch2 | host5 | 158.819 | 188.819 | 320 | 317 |
| switch2 | lo | 158.819 | 188.819 | 1 | 1 |
| switch2 | mgmt | 158.819 | 188.819 | 504 | 394 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 946 samples, 0 unreachable, longest interval 0.201127 s.
- host2 · 946 samples, 0 unreachable, longest interval 0.202232 s.
- host4 · 946 samples, 0 unreachable, longest interval 0.201086 s.
- host5 · 946 samples, 0 unreachable, longest interval 0.201375 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.181 | 3.821 | 4 | 8 |
| host1 | eth2 | -0.181 | 3.821 | 4 | 9 |
| host2 | eth1 | -0.179 | 3.823 | 4 | 8 |
| host2 | eth2 | -0.179 | 3.823 | 4 | 9 |
| host4 | eth1 | -0.180 | 3.821 | 43 | 46 |
| host4 | eth2 | -0.180 | 3.821 | 42 | 46 |
| host5 | eth1 | -0.179 | 3.822 | 42 | 47 |
| host5 | eth2 | -0.179 | 3.822 | 42 | 46 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.821 | 13.826 | 12 | 9 |
| host1 | eth2 | 3.821 | 13.826 | 10 | 14 |
| host2 | eth1 | 3.823 | 13.827 | 10 | 10 |
| host2 | eth2 | 3.823 | 13.827 | 11 | 12 |
| host4 | eth1 | 3.821 | 13.826 | 107 | 108 |
| host4 | eth2 | 3.821 | 13.826 | 106 | 106 |
| host5 | eth1 | 3.822 | 13.826 | 107 | 108 |
| host5 | eth2 | 3.822 | 13.826 | 106 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.826 | 29.032 | 161 | 14 |
| host1 | eth2 | 13.826 | 29.032 | 16 | 165 |
| host2 | eth1 | 13.827 | 29.033 | 1414 | 15 |
| host2 | eth2 | 13.827 | 29.033 | 84 | 87 |
| host4 | eth1 | 13.826 | 29.033 | 161 | 164 |
| host4 | eth2 | 13.826 | 29.033 | 160 | 161 |
| host5 | eth1 | 13.826 | 29.033 | 161 | 164 |
| host5 | eth2 | 13.826 | 29.033 | 160 | 161 |

**Only host1 sends from the shared MAC, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 29.032 | 39.037 | 106 | 15 |
| host1 | eth2 | 29.032 | 39.037 | 10 | 110 |
| host2 | eth1 | 29.033 | 39.037 | 10 | 14 |
| host2 | eth2 | 29.033 | 39.037 | 56 | 60 |
| host4 | eth1 | 29.033 | 39.037 | 106 | 110 |
| host4 | eth2 | 29.033 | 39.037 | 106 | 110 |
| host5 | eth1 | 29.033 | 39.037 | 107 | 111 |
| host5 | eth2 | 29.033 | 39.037 | 107 | 111 |

**Only host1 sends from the shared MAC, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.037 | 158.897 | 1270 | 128 |
| host1 | eth2 | 39.037 | 158.897 | 119 | 1294 |
| host2 | eth1 | 39.037 | 158.896 | 115 | 131 |
| host2 | eth2 | 39.037 | 158.896 | 677 | 695 |
| host4 | eth1 | 39.037 | 158.897 | 1270 | 1288 |
| host4 | eth2 | 39.037 | 158.897 | 1268 | 1284 |
| host5 | eth1 | 39.037 | 158.898 | 1269 | 1287 |
| host5 | eth2 | 39.037 | 158.898 | 1267 | 1283 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 158.897 | 188.914 | 317 | 33 |
| host1 | eth2 | 158.897 | 188.914 | 29 | 321 |
| host2 | eth1 | 158.896 | 188.913 | 29 | 33 |
| host2 | eth2 | 158.896 | 188.913 | 170 | 174 |
| host4 | eth1 | 158.897 | 188.912 | 318 | 322 |
| host4 | eth2 | 158.897 | 188.912 | 318 | 322 |
| host5 | eth1 | 158.898 | 188.913 | 317 | 321 |
| host5 | eth2 | 158.898 | 188.913 | 318 | 322 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.150 | test | duplicate-burst-secondary-long-continuing started in lab small-shared-mac-bystanders |
| -0.519 | state | lab state before the test, try 1: pass |
| -0.480 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.442 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.433 | switch log | marker 'networka duplicate-burst-secondary-long-continuing start' written on switch1, switch2 |
| -0.182 | state | check before the steps: pass |
| -0.182 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.182 | state | Both switches run with spanning tree off. pass |
| -0.182 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.182 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.182 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.182 | state | watching MLAG state on switch1, switch2 |
| -0.181 | state | watching host bonds on host1, host2, host4, host5 |
| -0.181 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.181 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.181 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:02 |
| -0.181 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:02 |
| -0.180 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:05 |
| -0.180 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:05 |
| -0.179 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:06 |
| -0.179 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:06 |
| -0.179 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:03 |
| -0.179 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:cb:21:03 |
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
| -0.059 | capture | started at switch1:eth4 |
| -0.059 | capture | started at switch1:eth5 |
| -0.059 | capture | started at switch1:eth6 |
| -0.059 | capture | started at switch2:eth1 |
| -0.059 | capture | started at switch2:eth2 |
| -0.058 | capture | started at switch2:eth3 |
| -0.058 | capture | started at switch2:eth4 |
| -0.058 | capture | started at switch2:eth5 |
| -0.058 | capture | started at switch2:eth6 |
| -0.005 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.846 | quiet window | clean |
| 3.846 | step | Baseline before either shared MAC sender starts |
| 13.846 | step | Both hosts send the shared MAC through the MLAG secondary |
| 29.056 | step | Only host1 sends from the shared MAC, first 10 s |
| 39.056 | step | Only host1 sends from the shared MAC, next 120 s |
| 159.056 | step | Only host1 sends from the shared MAC, last 30 s |
| 189.058 | state | MLAG-state sampling stopped |
| 189.058 | state | host-bond sampling stopped |
| 189.058 | steps | last step ended |
| 189.926 | state | check after the steps: pass |
| 189.926 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.926 | state | Both switches run with spanning tree off. pass |
| 189.926 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.926 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.926 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.926 | streams | measurement ended; captures wait for final replies |
| 190.442 | stopped | captures and streams stopped |
| 190.466 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.505 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.510 | switch log | marker 'networka duplicate-burst-secondary-long-continuing end' written on switch1, switch2 |
