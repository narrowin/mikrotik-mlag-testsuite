# FAIL — duplicate-burst-secondary-long-silent

Measure whether the sync exchange or an interruption between independent hosts persists after both senders using the same MAC stop.

- Step Baseline before either shared MAC sender starts is error.
- Step Both hosts send the shared MAC through the MLAG secondary is error.
- Step Both shared MAC senders are silent, first 10 s is error.
- Step Both shared MAC senders are silent, next 120 s is fail.
- Step Both shared MAC senders are silent, last 30 s is error.
- Frame-rate check peer-link-sync: switch1:eth1: 18372 frames in 10 s, above the limit of 300, switch2:eth1: 18366 frames in 10 s, above the limit of 300.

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
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 4 at one ping every 100 ms | 0.104037 to 0.313031 s | fail |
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
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |

## Frame counts · Both hosts send the shared MAC through the MLAG secondary

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 137 | 13.883232 | 28.027737 | 28.027737 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 1 | 13.884435 | 13.884435 | 13.884435 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 13.909537 | 28.079741 | 28.079741 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 1 | 13.884608 | 13.884608 | 13.884608 | pass |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |

## Frame counts · Both shared MAC senders are silent, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.884435 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.884608 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.027737 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.079741 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.079924 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.884435 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.884608 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.027737 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.079741 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.079924 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth1 | eth.type == 0x88b5 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.884435 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 13.884608 | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | — | — | — | — | error the capture is missing or dropped packets |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.027737 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.079741 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 28.079924 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame-rate check · peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 133850 frames (69244 from 52:54:00:4a:ab:01, 64606 from 52:54:00:e6:08:01), most in 10 s: 18372, from 14.196 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5263 · fail: 18372 frames in 10 s, above the limit of 300.
- switch2:eth1 · 133826 frames (69233 from 52:54:00:4a:ab:01, 64593 from 52:54:00:e6:08:01), most in 10 s: 18366, from 14.196 s (Both hosts send the shared MAC through the MLAG secondary), most in 1 s: 5257 · fail: 18366 frames in 10 s, above the limit of 300.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 379 samples, 0 unreachable, longest interval 0.500582 s.
- switch2 · 379 samples, 0 unreachable, longest interval 0.500762 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.183 | 3.817 | 106 | 79 |
| switch1 | ether2 | -0.183 | 3.817 | 18 | 17 |
| switch1 | ether3 | -0.183 | 3.817 | 10 | 4 |
| switch1 | ether4 | -0.183 | 3.817 | 10 | 4 |
| switch1 | ether5 | -0.183 | 3.817 | 9 | 5 |
| switch1 | ether6 | -0.183 | 3.817 | 48 | 41 |
| switch1 | ether7 | -0.183 | 3.817 | 48 | 42 |
| switch1 | bridge | -0.183 | 3.817 | 0 | 3 |
| switch1 | host1 | -0.183 | 3.817 | 10 | 4 |
| switch1 | host2 | -0.183 | 3.817 | 10 | 4 |
| switch1 | host3 | -0.183 | 3.817 | 9 | 5 |
| switch1 | host4 | -0.183 | 3.817 | 48 | 41 |
| switch1 | host5 | -0.183 | 3.817 | 48 | 42 |
| switch1 | lo | -0.183 | 3.817 | 1 | 1 |
| switch1 | mgmt | -0.183 | 3.817 | 108 | 81 |
| switch2 | ether1 | -0.182 | 3.818 | 182 | 132 |
| switch2 | ether2 | -0.182 | 3.818 | 19 | 20 |
| switch2 | ether3 | -0.182 | 3.818 | 10 | 6 |
| switch2 | ether4 | -0.182 | 3.818 | 11 | 5 |
| switch2 | ether5 | -0.182 | 3.818 | 11 | 5 |
| switch2 | ether6 | -0.182 | 3.818 | 48 | 42 |
| switch2 | ether7 | -0.182 | 3.818 | 49 | 42 |
| switch2 | bridge | -0.182 | 3.818 | 0 | 3 |
| switch2 | host1 | -0.182 | 3.818 | 10 | 6 |
| switch2 | host2 | -0.182 | 3.818 | 11 | 5 |
| switch2 | host3 | -0.182 | 3.818 | 11 | 5 |
| switch2 | host4 | -0.182 | 3.818 | 48 | 42 |
| switch2 | host5 | -0.182 | 3.818 | 49 | 42 |
| switch2 | lo | -0.182 | 3.818 | 1 | 1 |
| switch2 | mgmt | -0.182 | 3.818 | 184 | 129 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.817 | 13.817 | 175 | 120 |
| switch1 | ether2 | 3.817 | 13.817 | 28 | 25 |
| switch1 | ether3 | 3.817 | 13.817 | 14 | 10 |
| switch1 | ether4 | 3.817 | 13.817 | 13 | 11 |
| switch1 | ether5 | 3.817 | 13.817 | 13 | 11 |
| switch1 | ether6 | 3.817 | 13.817 | 108 | 107 |
| switch1 | ether7 | 3.817 | 13.817 | 108 | 107 |
| switch1 | host1 | 3.817 | 13.817 | 14 | 10 |
| switch1 | host2 | 3.817 | 13.817 | 13 | 11 |
| switch1 | host3 | 3.817 | 13.817 | 13 | 11 |
| switch1 | host4 | 3.817 | 13.817 | 108 | 107 |
| switch1 | host5 | 3.817 | 13.817 | 108 | 107 |
| switch1 | mgmt | 3.817 | 13.817 | 175 | 119 |
| switch2 | ether1 | 3.818 | 13.818 | 175 | 124 |
| switch2 | ether2 | 3.818 | 13.818 | 25 | 28 |
| switch2 | ether3 | 3.818 | 13.818 | 9 | 11 |
| switch2 | ether4 | 3.818 | 13.818 | 10 | 10 |
| switch2 | ether5 | 3.818 | 13.818 | 10 | 10 |
| switch2 | ether6 | 3.818 | 13.818 | 106 | 106 |
| switch2 | ether7 | 3.818 | 13.818 | 106 | 106 |
| switch2 | host1 | 3.818 | 13.818 | 9 | 11 |
| switch2 | host2 | 3.818 | 13.818 | 10 | 10 |
| switch2 | host3 | 3.818 | 13.818 | 10 | 10 |
| switch2 | host4 | 3.818 | 13.818 | 106 | 106 |
| switch2 | host5 | 3.818 | 13.818 | 106 | 106 |
| switch2 | mgmt | 3.818 | 13.818 | 175 | 124 |

**Both hosts send the shared MAC through the MLAG secondary**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.817 | 28.817 | 237 | 177 |
| switch1 | ether2 | 13.817 | 28.817 | 12297 | 11564 |
| switch1 | ether3 | 13.817 | 28.817 | 156 | 17 |
| switch1 | ether4 | 13.817 | 28.817 | 99 | 98 |
| switch1 | ether5 | 13.817 | 28.817 | 17 | 153 |
| switch1 | ether6 | 13.817 | 28.817 | 163 | 161 |
| switch1 | ether7 | 13.817 | 28.817 | 163 | 160 |
| switch1 | host1 | 13.817 | 28.817 | 156 | 17 |
| switch1 | host2 | 13.817 | 28.817 | 99 | 98 |
| switch1 | host3 | 13.817 | 28.817 | 17 | 153 |
| switch1 | host4 | 13.817 | 28.817 | 163 | 161 |
| switch1 | host5 | 13.817 | 28.817 | 163 | 160 |
| switch1 | mgmt | 13.817 | 28.817 | 237 | 177 |
| switch2 | ether1 | 13.818 | 28.818 | 234 | 184 |
| switch2 | ether2 | 13.818 | 28.818 | 11564 | 12297 |
| switch2 | ether3 | 13.818 | 28.818 | 13 | 153 |
| switch2 | ether4 | 13.818 | 28.818 | 14 | 1415 |
| switch2 | ether5 | 13.818 | 28.818 | 1551 | 15 |
| switch2 | ether6 | 13.818 | 28.818 | 159 | 160 |
| switch2 | ether7 | 13.818 | 28.818 | 159 | 159 |
| switch2 | host1 | 13.818 | 28.818 | 13 | 153 |
| switch2 | host2 | 13.818 | 28.818 | 14 | 1415 |
| switch2 | host3 | 13.818 | 28.818 | 1551 | 15 |
| switch2 | host4 | 13.818 | 28.818 | 159 | 160 |
| switch2 | host5 | 13.818 | 28.818 | 159 | 159 |
| switch2 | mgmt | 13.818 | 28.818 | 234 | 183 |

**Both shared MAC senders are silent, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 28.817 | 38.817 | 163 | 122 |
| switch1 | ether2 | 28.817 | 38.817 | 7326 | 6804 |
| switch1 | ether3 | 28.817 | 38.817 | 14 | 9 |
| switch1 | ether4 | 28.817 | 38.817 | 14 | 9 |
| switch1 | ether5 | 28.817 | 38.817 | 14 | 9 |
| switch1 | ether6 | 28.817 | 38.817 | 110 | 105 |
| switch1 | ether7 | 28.817 | 38.817 | 110 | 106 |
| switch1 | bridge | 28.817 | 38.817 | 0 | 3 |
| switch1 | host1 | 28.817 | 38.817 | 14 | 9 |
| switch1 | host2 | 28.817 | 38.817 | 14 | 9 |
| switch1 | host3 | 28.817 | 38.817 | 14 | 9 |
| switch1 | host4 | 28.817 | 38.817 | 110 | 105 |
| switch1 | host5 | 28.817 | 38.817 | 110 | 106 |
| switch1 | lo | 28.817 | 38.817 | 1 | 1 |
| switch1 | mgmt | 28.817 | 38.817 | 165 | 124 |
| switch2 | ether1 | 28.818 | 38.818 | 158 | 123 |
| switch2 | ether2 | 28.818 | 38.818 | 6804 | 7326 |
| switch2 | ether3 | 28.818 | 38.818 | 14 | 9 |
| switch2 | ether4 | 28.818 | 38.818 | 14 | 9 |
| switch2 | ether5 | 28.818 | 38.818 | 14 | 9 |
| switch2 | ether6 | 28.818 | 38.818 | 111 | 105 |
| switch2 | ether7 | 28.818 | 38.818 | 110 | 106 |
| switch2 | bridge | 28.818 | 38.818 | 0 | 3 |
| switch2 | host1 | 28.818 | 38.818 | 14 | 9 |
| switch2 | host2 | 28.818 | 38.818 | 14 | 9 |
| switch2 | host3 | 28.818 | 38.818 | 14 | 9 |
| switch2 | host4 | 28.818 | 38.818 | 111 | 105 |
| switch2 | host5 | 28.818 | 38.818 | 110 | 106 |
| switch2 | lo | 28.818 | 38.818 | 1 | 1 |
| switch2 | mgmt | 28.818 | 38.818 | 160 | 125 |

**Both shared MAC senders are silent, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 38.817 | 158.817 | 2090 | 1462 |
| switch1 | ether2 | 38.817 | 158.817 | 49571 | 46172 |
| switch1 | ether3 | 38.817 | 158.817 | 138 | 116 |
| switch1 | ether4 | 38.817 | 158.817 | 136 | 118 |
| switch1 | ether5 | 38.817 | 158.817 | 137 | 118 |
| switch1 | ether6 | 38.817 | 158.817 | 1300 | 1281 |
| switch1 | ether7 | 38.817 | 158.817 | 1300 | 1280 |
| switch1 | bridge | 38.817 | 158.817 | 4 | 16 |
| switch1 | host1 | 38.817 | 158.817 | 138 | 116 |
| switch1 | host2 | 38.817 | 158.817 | 136 | 118 |
| switch1 | host3 | 38.817 | 158.817 | 137 | 118 |
| switch1 | host4 | 38.817 | 158.817 | 1300 | 1281 |
| switch1 | host5 | 38.817 | 158.817 | 1300 | 1280 |
| switch1 | lo | 38.817 | 158.817 | 4 | 4 |
| switch1 | mgmt | 38.817 | 158.817 | 2097 | 1468 |
| switch2 | ether1 | 38.818 | 158.818 | 1987 | 1503 |
| switch2 | ether2 | 38.818 | 158.818 | 46172 | 49571 |
| switch2 | ether3 | 38.818 | 158.818 | 131 | 120 |
| switch2 | ether4 | 38.818 | 158.818 | 133 | 118 |
| switch2 | ether5 | 38.818 | 158.818 | 133 | 118 |
| switch2 | ether6 | 38.818 | 158.818 | 1272 | 1263 |
| switch2 | ether7 | 38.818 | 158.818 | 1274 | 1257 |
| switch2 | bridge | 38.818 | 158.818 | 4 | 16 |
| switch2 | host1 | 38.818 | 158.818 | 131 | 120 |
| switch2 | host2 | 38.818 | 158.818 | 133 | 118 |
| switch2 | host3 | 38.818 | 158.818 | 133 | 118 |
| switch2 | host4 | 38.818 | 158.818 | 1272 | 1263 |
| switch2 | host5 | 38.818 | 158.818 | 1274 | 1257 |
| switch2 | lo | 38.818 | 158.818 | 4 | 4 |
| switch2 | mgmt | 38.818 | 158.818 | 1994 | 1509 |

**Both shared MAC senders are silent, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.817 | 188.817 | 528 | 365 |
| switch1 | ether2 | 158.817 | 188.817 | 76 | 76 |
| switch1 | ether3 | 158.817 | 188.817 | 33 | 28 |
| switch1 | ether4 | 158.817 | 188.817 | 33 | 28 |
| switch1 | ether5 | 158.817 | 188.817 | 33 | 28 |
| switch1 | ether6 | 158.817 | 188.817 | 320 | 316 |
| switch1 | ether7 | 158.817 | 188.817 | 321 | 317 |
| switch1 | bridge | 158.817 | 188.817 | 0 | 3 |
| switch1 | host1 | 158.817 | 188.817 | 33 | 28 |
| switch1 | host2 | 158.817 | 188.817 | 33 | 28 |
| switch1 | host3 | 158.817 | 188.817 | 33 | 28 |
| switch1 | host4 | 158.817 | 188.817 | 320 | 316 |
| switch1 | host5 | 158.817 | 188.817 | 321 | 317 |
| switch1 | lo | 158.817 | 188.817 | 1 | 1 |
| switch1 | mgmt | 158.817 | 188.817 | 530 | 366 |
| switch2 | ether1 | 158.818 | 188.818 | 536 | 385 |
| switch2 | ether2 | 158.818 | 188.818 | 76 | 76 |
| switch2 | ether3 | 158.818 | 188.818 | 33 | 28 |
| switch2 | ether4 | 158.818 | 188.818 | 33 | 28 |
| switch2 | ether5 | 158.818 | 188.818 | 33 | 28 |
| switch2 | ether6 | 158.818 | 188.818 | 321 | 316 |
| switch2 | ether7 | 158.818 | 188.818 | 321 | 317 |
| switch2 | bridge | 158.818 | 188.818 | 0 | 3 |
| switch2 | host1 | 158.818 | 188.818 | 33 | 28 |
| switch2 | host2 | 158.818 | 188.818 | 33 | 28 |
| switch2 | host3 | 158.818 | 188.818 | 33 | 28 |
| switch2 | host4 | 158.818 | 188.818 | 321 | 316 |
| switch2 | host5 | 158.818 | 188.818 | 321 | 317 |
| switch2 | lo | 158.818 | 188.818 | 1 | 1 |
| switch2 | mgmt | 158.818 | 188.818 | 539 | 387 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 946 samples, 0 unreachable, longest interval 0.200209 s.
- host2 · 946 samples, 0 unreachable, longest interval 0.200765 s.
- host4 · 946 samples, 0 unreachable, longest interval 0.200711 s.
- host5 · 946 samples, 0 unreachable, longest interval 0.201275 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.182 | 3.820 | 4 | 9 |
| host1 | eth2 | -0.182 | 3.820 | 4 | 9 |
| host2 | eth1 | -0.182 | 3.820 | 4 | 9 |
| host2 | eth2 | -0.182 | 3.820 | 4 | 9 |
| host4 | eth1 | -0.181 | 3.821 | 42 | 47 |
| host4 | eth2 | -0.181 | 3.821 | 42 | 47 |
| host5 | eth1 | -0.180 | 3.822 | 41 | 47 |
| host5 | eth2 | -0.180 | 3.822 | 41 | 47 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.820 | 13.825 | 10 | 9 |
| host1 | eth2 | 3.820 | 13.825 | 9 | 13 |
| host2 | eth1 | 3.820 | 13.826 | 9 | 10 |
| host2 | eth2 | 3.820 | 13.826 | 10 | 12 |
| host4 | eth1 | 3.821 | 13.826 | 106 | 108 |
| host4 | eth2 | 3.821 | 13.826 | 105 | 106 |
| host5 | eth1 | 3.822 | 13.827 | 107 | 108 |
| host5 | eth2 | 3.822 | 13.827 | 106 | 106 |

**Both hosts send the shared MAC through the MLAG secondary**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.825 | 29.033 | 153 | 13 |
| host1 | eth2 | 13.825 | 29.033 | 17 | 157 |
| host2 | eth1 | 13.826 | 29.034 | 1415 | 14 |
| host2 | eth2 | 13.826 | 29.034 | 98 | 100 |
| host4 | eth1 | 13.826 | 29.034 | 162 | 165 |
| host4 | eth2 | 13.826 | 29.034 | 161 | 161 |
| host5 | eth1 | 13.827 | 29.033 | 162 | 164 |
| host5 | eth2 | 13.827 | 29.033 | 161 | 160 |

**Both shared MAC senders are silent, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 29.033 | 39.038 | 9 | 15 |
| host1 | eth2 | 29.033 | 39.038 | 9 | 14 |
| host2 | eth1 | 29.034 | 39.039 | 9 | 15 |
| host2 | eth2 | 29.034 | 39.039 | 9 | 14 |
| host4 | eth1 | 29.034 | 39.039 | 106 | 111 |
| host4 | eth2 | 29.034 | 39.039 | 105 | 110 |
| host5 | eth1 | 29.033 | 39.039 | 105 | 110 |
| host5 | eth2 | 29.033 | 39.039 | 105 | 110 |

**Both shared MAC senders are silent, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 39.038 | 159.101 | 120 | 131 |
| host1 | eth2 | 39.038 | 159.101 | 116 | 138 |
| host2 | eth1 | 39.039 | 158.902 | 118 | 133 |
| host2 | eth2 | 39.039 | 158.902 | 118 | 135 |
| host4 | eth1 | 39.039 | 159.101 | 1281 | 1299 |
| host4 | eth2 | 39.039 | 159.101 | 1264 | 1274 |
| host5 | eth1 | 39.039 | 159.102 | 1282 | 1302 |
| host5 | eth2 | 39.039 | 159.102 | 1259 | 1276 |

**Both shared MAC senders are silent, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 159.101 | 188.917 | 29 | 32 |
| host1 | eth2 | 159.101 | 188.917 | 29 | 32 |
| host2 | eth1 | 158.902 | 188.917 | 29 | 32 |
| host2 | eth2 | 158.902 | 188.917 | 29 | 33 |
| host4 | eth1 | 159.101 | 188.917 | 316 | 319 |
| host4 | eth2 | 159.101 | 188.917 | 315 | 318 |
| host5 | eth1 | 159.102 | 188.917 | 315 | 319 |
| host5 | eth2 | 159.102 | 188.917 | 315 | 319 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.150 | test | duplicate-burst-secondary-long-silent started in lab small-shared-mac-bystanders |
| -0.525 | state | lab state before the test, try 1: pass |
| -0.492 | switch1 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.452 | switch2 log | script,info networka duplicate-burst-secondary-long-silent start |
| -0.448 | switch log | marker 'networka duplicate-burst-secondary-long-silent start' written on switch1, switch2 |
| -0.183 | state | check before the steps: pass |
| -0.183 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.183 | state | Both switches run with spanning tree off. pass |
| -0.183 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.183 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.183 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.183 | state | watching MLAG state on switch1, switch2 |
| -0.183 | state | watching host bonds on host1, host2, host4, host5 |
| -0.183 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.182 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.182 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:02 |
| -0.182 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:02 |
| -0.182 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:03 |
| -0.182 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:03 |
| -0.181 | host4 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:05 |
| -0.181 | host4 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:05 |
| -0.180 | host5 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:06 |
| -0.180 | host5 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:4a:ab:06 |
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
| -0.059 | capture | started at switch2:eth3 |
| -0.059 | capture | started at switch2:eth4 |
| -0.059 | capture | started at switch2:eth5 |
| -0.059 | capture | started at switch2:eth6 |
| -0.005 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.857 | quiet window | clean |
| 3.857 | step | Baseline before either shared MAC sender starts |
| 13.857 | step | Both hosts send the shared MAC through the MLAG secondary |
| 29.101 | step | Both shared MAC senders are silent, first 10 s |
| 39.101 | step | Both shared MAC senders are silent, next 120 s |
| 107.795 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 107.795 | switch2 log | bridge,warning "bridge" peer link down |
| 107.817 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 107.817 | switch1 log | bridge,warning "bridge" peer disconnected |
| 107.818 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 107.819 | switch1 log | bridge,warning "bridge" peer link down |
| 107.956 | host4-to-host5-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at host4:eth1 0 of 2, host4:eth2 2 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2 |
| 108.074 | host1 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:4a:ab:02 → 52:54:00:e6:08:02; between 107.874 and 108.130 s |
| 108.075 | host4 eth2 | eligible yes → no, partner system 52:54:00:4a:ab:05 → 52:54:00:e6:08:05; between 107.874 and 108.140 s |
| 108.075 | host2 eth1 | aggregator 1 → 2, eligible yes → no, partner system 52:54:00:4a:ab:03 → 52:54:00:e6:08:03; between 107.875 and 108.130 s |
| 108.075 | host5 eth2 | eligible yes → no, partner system 52:54:00:4a:ab:06 → 52:54:00:e6:08:06; between 107.875 and 108.130 s |
| 108.275 | host4 eth2 | aggregator 1 → 2; between 108.074 and 108.324 s |
| 108.275 | host5 eth2 | aggregator 1 → 2; between 108.075 and 108.329 s |
| 109.075 | host1 eth1 | aggregator 2 → 1, partner system 52:54:00:e6:08:02 → 52:54:00:4a:ab:02; between 108.874 and 109.130 s |
| 109.075 | host4 eth2 | aggregator 2 → 1, partner system 52:54:00:e6:08:05 → 52:54:00:4a:ab:05; between 108.875 and 109.140 s |
| 109.076 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:e6:08:03 → 52:54:00:4a:ab:03; between 108.875 and 109.140 s |
| 109.076 | host5 eth2 | aggregator 2 → 1, partner system 52:54:00:e6:08:06 → 52:54:00:4a:ab:06; between 108.875 and 109.125 s |
| 109.100 | host4-to-host5-via-switch2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at host4:eth1 0 of 2, host4:eth2 2 of 2, host5:eth1 0 of 2, host5:eth2 0 of 2 |
| 109.317 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 109.318 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 109.475 | host1 eth1 | eligible no → yes; between 109.275 and 109.522 s |
| 109.476 | host4 eth2 | eligible no → yes; between 109.275 and 109.530 s |
| 109.476 | host2 eth1 | eligible no → yes; between 109.275 and 109.523 s |
| 109.476 | host5 eth2 | eligible no → yes; between 109.275 and 109.525 s |
| 159.102 | step | Both shared MAC senders are silent, last 30 s |
| 189.103 | state | MLAG-state sampling stopped |
| 189.103 | state | host-bond sampling stopped |
| 189.104 | steps | last step ended |
| 189.979 | state | check after the steps: pass |
| 189.979 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 189.979 | state | Both switches run with spanning tree off. pass |
| 189.979 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 189.979 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 189.979 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 189.980 | streams | measurement ended; captures wait for final replies |
| 190.493 | stopped | captures and streams stopped |
| 190.521 | switch1 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.561 | switch2 log | script,info networka duplicate-burst-secondary-long-silent end |
| 190.569 | switch log | marker 'networka duplicate-burst-secondary-long-silent end' written on switch1, switch2 |
