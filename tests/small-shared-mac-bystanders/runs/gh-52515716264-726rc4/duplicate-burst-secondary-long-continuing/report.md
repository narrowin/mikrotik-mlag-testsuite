# FAIL — duplicate-burst-secondary-long-continuing

Measure how long the sync exchange and any interruption between independent hosts last when host1 continues sending after host2's burst stops.

- Step Baseline before either shared MAC sender starts is error.
- Step Both hosts send the shared MAC through the MLAG secondary is error.
- Step Only host1 sends from the shared MAC, first 10 s is error.
- Step Only host1 sends from the shared MAC, next 120 s is error.
- Step Only host1 sends from the shared MAC, last 30 s is fail.
- Frame-rate check peer-link-sync: switch1:eth1: 20486 frames in 10 s, above the limit of 300, switch2:eth1: 20468 frames in 10 s, above the limit of 300.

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
| Only host1 sends from the shared MAC, last 30 s | host4:bond0 → host5:bond0 | 0 s | 4 at one ping every 100 ms | 0.208 to 0.416018 s | fail |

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 3.912396 | 12.912146 | 12.912146 | pass |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 147 | 13.81593 | 29.002849 | 29.002849 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 13.81655 | 13.81655 | 13.81655 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.83546 | 27.980779 | 27.980779 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 13.816702 | 13.816702 | 13.816702 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 22691 | 13.816157 | 28.193395 | 28.193395 | pass |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |

## Frame counts · Only host1 sends from the shared MAC, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 17087 | 29.193029 | 38.752753 | 38.752753 | pass |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.81655 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.816702 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 29.105854 | 38.985862 | 38.985862 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.980779 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 96 | 29.106139 | 38.985947 | 38.985947 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.980773 | pass |

## Frame counts · Only host1 sends from the shared MAC, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 185387 | 39.731306 | 159.001675 | 159.001675 | pass |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.81655 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.816702 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 1154 | 39.090034 | 159.00287 | 159.00287 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.980779 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 1154 | 39.090147 | 159.002957 | 159.002957 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.980773 | pass |

## Frame counts · Only host1 sends from the shared MAC, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 22364 | 159.004164 | 188.932057 | 188.932057 | pass |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 10 | 178.033843 | 178.969977 | 178.969977 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.816702 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 10 | 178.033924 | 178.970215 | 178.970215 | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 278 | 159.106862 | 188.953856 | 188.953856 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.980779 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 275 | 159.106941 | 188.953966 | 188.953966 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| host2:shared-mac | eth.src == 02:00:00:00:00:01 | 0 | — | — | 27.980773 | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 247601 frames (127438 from 52:54:00:2e:31:01, 120163 from 52:54:00:85:1e:01), most in 10 s: 20486, from 17.042 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5844 · fail: 20486 frames in 10 s, above the limit of 300.
- switch2:eth1 · 247583 frames (127432 from 52:54:00:2e:31:01, 120151 from 52:54:00:85:1e:01), most in 10 s: 20468, from 17.042 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5844 · fail: 20468 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500488 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.50059 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.271 | 3.729 | 175 | 124 |
| switch1 | ether2 | -0.271 | 3.729 | 20 | 17 |
| switch1 | ether3 | -0.271 | 3.729 | 13 | 5 |
| switch1 | ether4 | -0.271 | 3.729 | 12 | 6 |
| switch1 | ether5 | -0.271 | 3.729 | 12 | 6 |
| switch1 | ether6 | -0.271 | 3.729 | 48 | 42 |
| switch1 | ether7 | -0.271 | 3.729 | 48 | 42 |
| switch1 | bridge | -0.271 | 3.729 | 0 | 3 |
| switch1 | host1 | -0.271 | 3.729 | 13 | 5 |
| switch1 | host2 | -0.271 | 3.729 | 12 | 6 |
| switch1 | host3 | -0.271 | 3.729 | 12 | 6 |
| switch1 | host4 | -0.271 | 3.729 | 48 | 42 |
| switch1 | host5 | -0.271 | 3.729 | 48 | 42 |
| switch1 | lo | -0.271 | 3.729 | 1 | 1 |
| switch1 | mgmt | -0.271 | 3.729 | 177 | 121 |
| switch2 | ether1 | -0.271 | 3.729 | 85 | 63 |
| switch2 | ether2 | -0.271 | 3.729 | 14 | 15 |
| switch2 | ether3 | -0.271 | 3.729 | 9 | 4 |
| switch2 | ether4 | -0.271 | 3.729 | 9 | 4 |
| switch2 | ether5 | -0.271 | 3.729 | 9 | 4 |
| switch2 | ether6 | -0.271 | 3.729 | 45 | 40 |
| switch2 | ether7 | -0.271 | 3.729 | 45 | 40 |
| switch2 | bridge | -0.271 | 3.729 | 0 | 3 |
| switch2 | host1 | -0.271 | 3.729 | 9 | 4 |
| switch2 | host2 | -0.271 | 3.729 | 9 | 4 |
| switch2 | host3 | -0.271 | 3.729 | 9 | 4 |
| switch2 | host4 | -0.271 | 3.729 | 45 | 40 |
| switch2 | host5 | -0.271 | 3.729 | 45 | 40 |
| switch2 | lo | -0.271 | 3.729 | 1 | 1 |
| switch2 | mgmt | -0.271 | 3.729 | 87 | 65 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.729 | 13.729 | 178 | 123 |
| switch1 | ether2 | 3.729 | 13.729 | 28 | 25 |
| switch1 | ether3 | 3.729 | 13.729 | 13 | 10 |
| switch1 | ether4 | 3.729 | 13.729 | 12 | 11 |
| switch1 | ether5 | 3.729 | 13.729 | 12 | 11 |
| switch1 | ether6 | 3.729 | 13.729 | 109 | 108 |
| switch1 | ether7 | 3.729 | 13.729 | 109 | 108 |
| switch1 | host1 | 3.729 | 13.729 | 13 | 10 |
| switch1 | host2 | 3.729 | 13.729 | 12 | 11 |
| switch1 | host3 | 3.729 | 13.729 | 12 | 11 |
| switch1 | host4 | 3.729 | 13.729 | 109 | 108 |
| switch1 | host5 | 3.729 | 13.729 | 109 | 108 |
| switch1 | mgmt | 3.729 | 13.729 | 178 | 123 |
| switch2 | ether1 | 3.729 | 13.729 | 178 | 128 |
| switch2 | ether2 | 3.729 | 13.729 | 25 | 28 |
| switch2 | ether3 | 3.729 | 13.729 | 9 | 11 |
| switch2 | ether4 | 3.729 | 13.729 | 10 | 10 |
| switch2 | ether5 | 3.729 | 13.729 | 10 | 10 |
| switch2 | ether6 | 3.729 | 13.729 | 107 | 107 |
| switch2 | ether7 | 3.729 | 13.729 | 107 | 107 |
| switch2 | host1 | 3.729 | 13.729 | 9 | 11 |
| switch2 | host2 | 3.729 | 13.729 | 10 | 10 |
| switch2 | host3 | 3.729 | 13.729 | 10 | 10 |
| switch2 | host4 | 3.729 | 13.729 | 107 | 107 |
| switch2 | host5 | 3.729 | 13.729 | 107 | 107 |
| switch2 | mgmt | 3.729 | 13.729 | 178 | 128 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.729 | 28.729 | 229 | 180 |
| switch1 | ether2 | 13.729 | 28.729 | 11083 | 11615 |
| switch1 | ether3 | 13.729 | 28.729 | 164 | 16 |
| switch1 | ether4 | 13.729 | 28.729 | 124 | 121 |
| switch1 | ether5 | 13.729 | 28.729 | 18 | 159 |
| switch1 | ether6 | 13.729 | 28.729 | 163 | 159 |
| switch1 | ether7 | 13.729 | 28.729 | 163 | 159 |
| switch1 | host1 | 13.729 | 28.729 | 164 | 16 |
| switch1 | host2 | 13.729 | 28.729 | 124 | 121 |
| switch1 | host3 | 13.729 | 28.729 | 18 | 159 |
| switch1 | host4 | 13.729 | 28.729 | 163 | 159 |
| switch1 | host5 | 13.729 | 28.729 | 163 | 159 |
| switch1 | mgmt | 13.729 | 28.729 | 229 | 179 |
| switch2 | ether1 | 13.729 | 28.729 | 235 | 183 |
| switch2 | ether2 | 13.729 | 28.729 | 11615 | 11083 |
| switch2 | ether3 | 13.729 | 28.729 | 14 | 159 |
| switch2 | ether4 | 13.729 | 28.729 | 15 | 1414 |
| switch2 | ether5 | 13.729 | 28.729 | 1559 | 14 |
| switch2 | ether6 | 13.729 | 28.729 | 159 | 158 |
| switch2 | ether7 | 13.729 | 28.729 | 159 | 158 |
| switch2 | host1 | 13.729 | 28.729 | 14 | 159 |
| switch2 | host2 | 13.729 | 28.729 | 15 | 1414 |
| switch2 | host3 | 13.729 | 28.729 | 1559 | 14 |
| switch2 | host4 | 13.729 | 28.729 | 159 | 158 |
| switch2 | host5 | 13.729 | 28.729 | 159 | 158 |
| switch2 | mgmt | 13.729 | 28.729 | 235 | 182 |

**Only host1 sends from the shared MAC, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.729 | 38.729 | 151 | 120 |
| switch1 | ether2 | 28.729 | 38.729 | 8276 | 8782 |
| switch1 | ether3 | 28.729 | 38.729 | 110 | 10 |
| switch1 | ether4 | 28.729 | 38.729 | 85 | 81 |
| switch1 | ether5 | 28.729 | 38.729 | 14 | 106 |
| switch1 | ether6 | 28.729 | 38.729 | 110 | 106 |
| switch1 | ether7 | 28.729 | 38.729 | 110 | 106 |
| switch1 | bridge | 28.729 | 38.729 | 0 | 3 |
| switch1 | host1 | 28.729 | 38.729 | 110 | 10 |
| switch1 | host2 | 28.729 | 38.729 | 85 | 81 |
| switch1 | host3 | 28.729 | 38.729 | 14 | 106 |
| switch1 | host4 | 28.729 | 38.729 | 110 | 106 |
| switch1 | host5 | 28.729 | 38.729 | 110 | 106 |
| switch1 | lo | 28.729 | 38.729 | 1 | 1 |
| switch1 | mgmt | 28.729 | 38.729 | 153 | 122 |
| switch2 | ether1 | 28.729 | 38.729 | 157 | 120 |
| switch2 | ether2 | 28.729 | 38.729 | 8782 | 8276 |
| switch2 | ether3 | 28.729 | 38.729 | 14 | 106 |
| switch2 | ether4 | 28.729 | 38.729 | 14 | 10 |
| switch2 | ether5 | 28.729 | 38.729 | 110 | 10 |
| switch2 | ether6 | 28.729 | 38.729 | 110 | 106 |
| switch2 | ether7 | 28.729 | 38.729 | 110 | 106 |
| switch2 | bridge | 28.729 | 38.729 | 0 | 3 |
| switch2 | host1 | 28.729 | 38.729 | 14 | 106 |
| switch2 | host2 | 28.729 | 38.729 | 14 | 10 |
| switch2 | host3 | 28.729 | 38.729 | 110 | 10 |
| switch2 | host4 | 28.729 | 38.729 | 110 | 106 |
| switch2 | host5 | 28.729 | 38.729 | 110 | 106 |
| switch2 | lo | 28.729 | 38.729 | 1 | 1 |
| switch2 | mgmt | 28.729 | 38.729 | 159 | 122 |

**Only host1 sends from the shared MAC, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.729 | 158.729 | 1813 | 1519 |
| switch1 | ether2 | 38.729 | 158.729 | 89805 | 95331 |
| switch1 | ether3 | 38.729 | 158.729 | 1294 | 118 |
| switch1 | ether4 | 38.729 | 158.729 | 707 | 689 |
| switch1 | ether5 | 38.729 | 158.729 | 135 | 1271 |
| switch1 | ether6 | 38.729 | 158.729 | 1289 | 1271 |
| switch1 | ether7 | 38.729 | 158.729 | 1289 | 1271 |
| switch1 | bridge | 38.729 | 158.729 | 0 | 12 |
| switch1 | host1 | 38.729 | 158.729 | 1294 | 118 |
| switch1 | host2 | 38.729 | 158.729 | 707 | 689 |
| switch1 | host3 | 38.729 | 158.729 | 135 | 1271 |
| switch1 | host4 | 38.729 | 158.729 | 1289 | 1271 |
| switch1 | host5 | 38.729 | 158.729 | 1289 | 1271 |
| switch1 | lo | 38.729 | 158.729 | 4 | 4 |
| switch1 | mgmt | 38.729 | 158.729 | 1821 | 1526 |
| switch2 | ether1 | 38.729 | 158.729 | 1937 | 1693 |
| switch2 | ether2 | 38.729 | 158.729 | 95329 | 89801 |
| switch2 | ether3 | 38.729 | 158.729 | 129 | 1271 |
| switch2 | ether4 | 38.729 | 158.729 | 131 | 115 |
| switch2 | ether5 | 38.729 | 158.729 | 1285 | 115 |
| switch2 | ether6 | 38.729 | 158.729 | 1285 | 1269 |
| switch2 | ether7 | 38.729 | 158.729 | 1285 | 1269 |
| switch2 | bridge | 38.729 | 158.729 | 0 | 12 |
| switch2 | host1 | 38.729 | 158.729 | 129 | 1271 |
| switch2 | host2 | 38.729 | 158.729 | 131 | 115 |
| switch2 | host3 | 38.729 | 158.729 | 1285 | 115 |
| switch2 | host4 | 38.729 | 158.729 | 1285 | 1269 |
| switch2 | host5 | 38.729 | 158.729 | 1285 | 1269 |
| switch2 | lo | 38.729 | 158.729 | 4 | 4 |
| switch2 | mgmt | 38.729 | 158.729 | 1945 | 1700 |

**Only host1 sends from the shared MAC, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.729 | 188.729 | 490 | 391 |
| switch1 | ether2 | 158.729 | 188.729 | 11001 | 11701 |
| switch1 | ether3 | 158.729 | 188.729 | 319 | 40 |
| switch1 | ether4 | 158.729 | 188.729 | 146 | 142 |
| switch1 | ether5 | 158.729 | 188.729 | 43 | 314 |
| switch1 | ether6 | 158.729 | 188.729 | 329 | 327 |
| switch1 | ether7 | 158.729 | 188.729 | 331 | 326 |
| switch1 | bridge | 158.729 | 188.729 | 4 | 7 |
| switch1 | host1 | 158.729 | 188.729 | 319 | 40 |
| switch1 | host2 | 158.729 | 188.729 | 146 | 142 |
| switch1 | host3 | 158.729 | 188.729 | 43 | 314 |
| switch1 | host4 | 158.729 | 188.729 | 329 | 327 |
| switch1 | host5 | 158.729 | 188.729 | 331 | 326 |
| switch1 | lo | 158.729 | 188.729 | 1 | 1 |
| switch1 | mgmt | 158.729 | 188.729 | 491 | 392 |
| switch2 | ether1 | 158.729 | 188.729 | 495 | 433 |
| switch2 | ether2 | 158.729 | 188.729 | 11703 | 11005 |
| switch2 | ether3 | 158.729 | 188.729 | 34 | 309 |
| switch2 | ether4 | 158.729 | 188.729 | 34 | 31 |
| switch2 | ether5 | 158.729 | 188.729 | 309 | 31 |
| switch2 | ether6 | 158.729 | 188.729 | 310 | 307 |
| switch2 | ether7 | 158.729 | 188.729 | 309 | 307 |
| switch2 | bridge | 158.729 | 188.729 | 4 | 7 |
| switch2 | host1 | 158.729 | 188.729 | 34 | 309 |
| switch2 | host2 | 158.729 | 188.729 | 34 | 31 |
| switch2 | host3 | 158.729 | 188.729 | 309 | 31 |
| switch2 | host4 | 158.729 | 188.729 | 310 | 307 |
| switch2 | host5 | 158.729 | 188.729 | 309 | 307 |
| switch2 | lo | 158.729 | 188.729 | 1 | 1 |
| switch2 | mgmt | 158.729 | 188.729 | 496 | 434 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 946 samples, 0 unreachable, longest interval 0.200683 s.
- host2 · 946 samples, 0 unreachable, longest interval 0.200742 s.
- host4 · 946 samples, 0 unreachable, longest interval 0.200761 s.
- host5 · 946 samples, 0 unreachable, longest interval 0.200859 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.071 | 3.731 | 4 | 8 |
| host1 | eth2 | -0.071 | 3.731 | 4 | 8 |
| host2 | eth1 | -0.070 | 3.732 | 4 | 8 |
| host2 | eth2 | -0.070 | 3.732 | 4 | 8 |
| host4 | eth1 | -0.070 | 3.732 | 41 | 45 |
| host4 | eth2 | -0.070 | 3.732 | 41 | 45 |
| host5 | eth1 | -0.070 | 3.732 | 41 | 45 |
| host5 | eth2 | -0.070 | 3.732 | 41 | 45 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.731 | 13.736 | 11 | 9 |
| host1 | eth2 | 3.731 | 13.736 | 10 | 13 |
| host2 | eth1 | 3.732 | 13.737 | 10 | 10 |
| host2 | eth2 | 3.732 | 13.737 | 11 | 12 |
| host4 | eth1 | 3.732 | 13.736 | 107 | 108 |
| host4 | eth2 | 3.732 | 13.736 | 106 | 106 |
| host5 | eth1 | 3.732 | 13.737 | 107 | 108 |
| host5 | eth2 | 3.732 | 13.737 | 106 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.736 | 28.943 | 161 | 14 |
| host1 | eth2 | 13.736 | 28.943 | 16 | 166 |
| host2 | eth1 | 13.737 | 28.943 | 1414 | 15 |
| host2 | eth2 | 13.737 | 28.943 | 121 | 124 |
| host4 | eth1 | 13.736 | 28.943 | 161 | 165 |
| host4 | eth2 | 13.736 | 28.943 | 160 | 161 |
| host5 | eth1 | 13.737 | 28.943 | 161 | 165 |
| host5 | eth2 | 13.737 | 28.943 | 160 | 161 |

**Only host1 sends from the shared MAC, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.943 | 38.948 | 107 | 14 |
| host1 | eth2 | 28.943 | 38.948 | 10 | 111 |
| host2 | eth1 | 28.943 | 38.948 | 10 | 14 |
| host2 | eth2 | 28.943 | 38.948 | 81 | 85 |
| host4 | eth1 | 28.943 | 38.948 | 106 | 110 |
| host4 | eth2 | 28.943 | 38.948 | 106 | 110 |
| host5 | eth1 | 28.943 | 38.948 | 106 | 110 |
| host5 | eth2 | 28.943 | 38.948 | 106 | 110 |

**Only host1 sends from the shared MAC, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 38.948 | 158.997 | 1271 | 129 |
| host1 | eth2 | 38.948 | 158.997 | 118 | 1294 |
| host2 | eth1 | 38.948 | 158.998 | 115 | 131 |
| host2 | eth2 | 38.948 | 158.998 | 692 | 710 |
| host4 | eth1 | 38.948 | 158.997 | 1272 | 1290 |
| host4 | eth2 | 38.948 | 158.997 | 1270 | 1286 |
| host5 | eth1 | 38.948 | 158.997 | 1272 | 1290 |
| host5 | eth2 | 38.948 | 158.997 | 1270 | 1286 |

**Only host1 sends from the shared MAC, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 158.997 | 188.809 | 308 | 34 |
| host1 | eth2 | 158.997 | 188.809 | 40 | 318 |
| host2 | eth1 | 158.998 | 188.809 | 31 | 34 |
| host2 | eth2 | 158.998 | 188.809 | 139 | 143 |
| host4 | eth1 | 158.997 | 188.810 | 325 | 327 |
| host4 | eth2 | 158.997 | 188.810 | 305 | 308 |
| host5 | eth1 | 158.997 | 188.809 | 324 | 329 |
| host5 | eth2 | 158.997 | 188.809 | 305 | 307 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.169 | test | duplicate-burst-secondary-long-continuing started in lab small-shared-mac-bystanders |
| -0.593 | state | lab state before the test, try 1: pass |
| -0.555 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.523 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing start |
| -0.522 | switch log | marker 'networka duplicate-burst-secondary-long-continuing start' written on switch1, switch2 |
| -0.272 | state | check before the steps: pass |
| -0.272 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.272 | state | Both switches run with spanning tree off. pass |
| -0.272 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.272 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.272 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.272 | state | watching MLAG state on switch1, switch2 |
| -0.272 | state | watching host bonds on host1, host2, host4, host5 |
| -0.271 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.271 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.271 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:1e:02 |
| -0.271 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:1e:02 |
| -0.271 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:1e:03 |
| -0.271 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:85:1e:03 |
| -0.270 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:85:1e:05 |
| -0.270 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:85:1e:05 |
| -0.270 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:85:1e:06 |
| -0.270 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:85:1e:06 |
| -0.057 | capture | started at host1:shared-mac |
| -0.057 | capture | started at host2:shared-mac |
| -0.057 | capture | started at host3:bond0 |
| -0.057 | capture | started at host4:bond0 |
| -0.057 | capture | started at host4:eth1 |
| -0.057 | capture | started at host4:eth2 |
| -0.057 | capture | started at host5:bond0 |
| -0.057 | capture | started at host5:eth1 |
| -0.057 | capture | started at host5:eth2 |
| -0.057 | capture | started at switch1:eth1 |
| -0.057 | capture | started at switch1:eth2 |
| -0.057 | capture | started at switch1:eth3 |
| -0.057 | capture | started at switch1:eth4 |
| -0.057 | capture | started at switch1:eth5 |
| -0.057 | capture | started at switch1:eth6 |
| -0.057 | capture | started at switch2:eth1 |
| -0.057 | capture | started at switch2:eth2 |
| -0.057 | capture | started at switch2:eth3 |
| -0.057 | capture | started at switch2:eth4 |
| -0.057 | capture | started at switch2:eth5 |
| -0.056 | capture | started at switch2:eth6 |
| -0.004 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.798 | quiet window | clean |
| 3.798 | step | Baseline before either shared MAC sender starts |
| 13.798 | step | Both hosts send the shared MAC through the MLAG secondary |
| 29.003 | step | Only host1 sends from the shared MAC, first 10 s |
| 39.003 | step | Only host1 sends from the shared MAC, next 120 s |
| 159.004 | step | Only host1 sends from the shared MAC, last 30 s |
| 177.910 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 177.910 | switch1 log | bridge,warning "bridge" peer link down |
| 177.930 | switch2 log | bridge,warning "bridge" peer disconnected |
| 177.931 | switch2 log | bridge,warning "bridge" peer link down |
| 178.005 | host5 eth2 | partner system 52:54:00:85:1e:06 → 52:54:00:2e:31:06; between 177.804 and 178.069 s |
| 178.005 | host4 eth2 | aggregator 2 → 1, eligible yes → no, partner system 52:54:00:85:1e:05 → 52:54:00:2e:31:05; between 177.804 and 178.059 s |
| 178.005 | host2 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:85:1e:03 → 52:54:00:2e:31:03; between 177.804 and 178.054 s |
| 178.005 | host1 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:85:1e:02 → 52:54:00:2e:31:02; between 177.804 and 178.059 s |
| 178.050 | host4-to-host5-via-switch2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at host4:eth1 1 of 1, host4:eth2 0 of 1, host5:eth1 1 of 1, host5:eth2 0 of 1; lost replies seen at host4:eth1 0 of 1, host4:eth2 1 of 1, host5:eth1 0 of 1, host5:eth2 1 of 1 |
| 178.205 | host5 eth2 | aggregator 2 → 1, eligible yes → no; between 178.004 and 178.251 s |
| 178.229 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 178.229 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 179.005 | host5 eth2 | aggregator 1 → 2, partner system 52:54:00:2e:31:06 → 52:54:00:85:1e:06; between 178.804 and 179.059 s |
| 179.005 | host4 eth2 | partner system 52:54:00:2e:31:05 → 52:54:00:85:1e:05; between 178.805 and 179.054 s |
| 179.005 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:2e:31:03 → 52:54:00:85:1e:03; between 178.805 and 179.070 s |
| 179.005 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:2e:31:02 → 52:54:00:85:1e:02; between 178.805 and 179.070 s |
| 179.090 | host4-to-host5-via-switch2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at host4:eth1 0 of 3, host4:eth2 3 of 3, host5:eth1 0 of 3, host5:eth2 0 of 3 |
| 179.205 | host4 eth2 | aggregator 1 → 2; between 179.005 and 179.259 s |
| 179.229 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 179.229 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 179.405 | host5 eth2 | eligible no → yes; between 179.205 and 179.454 s |
| 179.405 | host4 eth2 | eligible no → yes; between 179.205 and 179.460 s |
| 179.405 | host2 eth1 | eligible no → yes; between 179.205 and 179.460 s |
| 179.406 | host1 eth1 | eligible no → yes; between 179.205 and 179.470 s |
| 189.005 | state | MLAG-state sampling stopped |
| 189.005 | state | host-bond sampling stopped |
| 189.005 | steps | last step ended |
| 189.877 | state | check after the steps: pass |
| 189.877 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.877 | state | Both switches run with spanning tree off. pass |
| 189.877 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.877 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.877 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.878 | streams | measurement ended; captures wait for final replies |
| 190.395 | stopped | captures and streams stopped |
| 190.420 | switch1 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.444 | switch2 log | script,info networka duplicate-burst-secondary-long-continuing end |
| 190.447 | switch log | marker 'networka duplicate-burst-secondary-long-continuing end' written on switch1, switch2 |
