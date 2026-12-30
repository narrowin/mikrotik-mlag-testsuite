# PASS — sequential-move

Move one source MAC from host1 to host2 on separate MLAG bonds without overlapping transmissions. Measure sync traffic and independent pings.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline before either shared MAC sender starts | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Learn the MAC on host1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Learn the MAC on host1 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the old location during a silent interval | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the old location during a silent interval | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Move the MAC to host2 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Move the MAC to host2 | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, first 10 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, next 120 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both shared MAC senders are silent, last 30 s | host4:bond0 → host5:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Learn the MAC on host1 state** · pass
- Both peers learned the source on the first bond. · pass

**Verify the old location during a silent interval state** · pass
- Both peers learned the source on the first bond. · pass

**Move the MAC to host2 state** · pass
- Both peers learned the source on the second bond. · pass

**Both shared MAC senders are silent, next 120 s state** · pass
- Both peers learned the source on the second bond. · pass

**Both shared MAC senders are silent, last 30 s state** · pass
- Both peers learned the source on the second bond. · pass

**quiet window** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host4:bond0 → host5:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Learn the MAC on host1

**pass**
- Destination capture · 0 lost, 0 duplicates.
- switch1:eth2 · 0 flows, 0 packets, 0 UDP payload bytes, 0%.
- switch2:eth2 · 12 flows, 96 packets, 1056 UDP payload bytes, 100%.

## Move the MAC to host2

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
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.348021 | 13.34769 | 13.34769 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.348005 | 13.347692 | 13.347692 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Learn the MAC on host1

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 96 | 13.930807 | 14.891916 | 14.891916 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth1 | eth.type == 0x88b5 | 8 | 14.347302 | 15.345916 | 15.345916 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 8 | 14.347312 | 15.345915 | 15.345915 | pass |

## Frame counts · Verify the old location during a silent interval

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 8 | 16.346843 | 16.3472 | 16.3472 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 8 | 16.346857 | 16.347206 | 16.347206 | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.891916 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Move the MAC to host2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.891916 | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 1400 | 16.978059 | 31.127205 | 31.127205 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 72 | 16.97838 | 31.348102 | 31.348102 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 72 | 16.978373 | 31.348099 | 31.348099 | pass |

## Frame counts · Both shared MAC senders are silent, first 10 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 32.342187 | 41.347538 | 41.347538 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 32.342199 | 41.347546 | 41.347546 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.891916 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.127205 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.127335 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, next 120 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 576 | 42.347522 | 161.347712 | 161.347712 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 576 | 42.347533 | 161.347716 | 161.347716 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.891916 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.127205 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.127335 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame counts · Both shared MAC senders are silent, last 30 s

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 162.34915 | 191.347495 | 191.347495 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 162.34916 | 191.347488 | 191.347488 | pass |
| switch1:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch1:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth1 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth2 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 14.891916 | pass |
| switch2:eth3 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.127205 | pass |
| switch2:eth4 | eth.src == 02:00:00:00:00:01 | 0 | — | — | 31.127335 | pass |
| switch2:eth5 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |
| switch2:eth6 | eth.src == 02:00:00:00:00:01 | 0 | — | — | — | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 932 frames (466 from 52:54:00:25:72:01, 466 from 52:54:00:2c:d4:01), most in 10 s: 56, from 6.3474 s (Baseline before either shared MAC sender starts), most in 1 s: 12 · pass.
- switch2:eth1 · 932 frames (466 from 52:54:00:25:72:01, 466 from 52:54:00:2c:d4:01), most in 10 s: 56, from 6.34741 s (Baseline before either shared MAC sender starts), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 385 samples, 0 unreachable, longest interval 0.500357 s.
- switch2 · 385 samples, 0 unreachable, longest interval 0.500491 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.148 | 3.852 | 197 | 137 |
| switch1 | ether2 | -0.148 | 3.852 | 24 | 21 |
| switch1 | ether3 | -0.148 | 3.852 | 15 | 7 |
| switch1 | ether4 | -0.148 | 3.852 | 14 | 8 |
| switch1 | ether5 | -0.148 | 3.852 | 14 | 8 |
| switch1 | ether6 | -0.148 | 3.852 | 52 | 45 |
| switch1 | ether7 | -0.148 | 3.852 | 52 | 46 |
| switch1 | bridge | -0.148 | 3.852 | 0 | 3 |
| switch1 | host1 | -0.148 | 3.852 | 15 | 7 |
| switch1 | host2 | -0.148 | 3.852 | 14 | 8 |
| switch1 | host3 | -0.148 | 3.852 | 14 | 8 |
| switch1 | host4 | -0.148 | 3.852 | 52 | 45 |
| switch1 | host5 | -0.148 | 3.852 | 52 | 46 |
| switch1 | lo | -0.148 | 3.852 | 1 | 1 |
| switch1 | mgmt | -0.148 | 3.852 | 199 | 134 |
| switch2 | ether1 | -0.148 | 3.853 | 205 | 145 |
| switch2 | ether2 | -0.148 | 3.853 | 21 | 24 |
| switch2 | ether3 | -0.148 | 3.853 | 12 | 8 |
| switch2 | ether4 | -0.148 | 3.853 | 13 | 7 |
| switch2 | ether5 | -0.148 | 3.853 | 13 | 7 |
| switch2 | ether6 | -0.148 | 3.853 | 51 | 44 |
| switch2 | ether7 | -0.148 | 3.853 | 51 | 45 |
| switch2 | bridge | -0.148 | 3.853 | 0 | 3 |
| switch2 | host1 | -0.148 | 3.853 | 12 | 8 |
| switch2 | host2 | -0.148 | 3.853 | 13 | 7 |
| switch2 | host3 | -0.148 | 3.853 | 13 | 7 |
| switch2 | host4 | -0.148 | 3.853 | 51 | 44 |
| switch2 | host5 | -0.148 | 3.853 | 51 | 45 |
| switch2 | lo | -0.148 | 3.853 | 1 | 1 |
| switch2 | mgmt | -0.148 | 3.853 | 207 | 142 |

**Baseline before either shared MAC sender starts**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.852 | 13.852 | 177 | 130 |
| switch1 | ether2 | 3.852 | 13.852 | 28 | 25 |
| switch1 | ether3 | 3.852 | 13.852 | 13 | 9 |
| switch1 | ether4 | 3.852 | 13.852 | 12 | 10 |
| switch1 | ether5 | 3.852 | 13.852 | 12 | 10 |
| switch1 | ether6 | 3.852 | 13.852 | 108 | 107 |
| switch1 | ether7 | 3.852 | 13.852 | 108 | 106 |
| switch1 | host1 | 3.852 | 13.852 | 13 | 9 |
| switch1 | host2 | 3.852 | 13.852 | 12 | 10 |
| switch1 | host3 | 3.852 | 13.852 | 12 | 10 |
| switch1 | host4 | 3.852 | 13.852 | 108 | 107 |
| switch1 | host5 | 3.852 | 13.852 | 108 | 106 |
| switch1 | mgmt | 3.852 | 13.852 | 177 | 130 |
| switch2 | ether1 | 3.853 | 13.853 | 178 | 133 |
| switch2 | ether2 | 3.853 | 13.853 | 25 | 28 |
| switch2 | ether3 | 3.853 | 13.853 | 9 | 10 |
| switch2 | ether4 | 3.853 | 13.853 | 10 | 9 |
| switch2 | ether5 | 3.853 | 13.853 | 10 | 9 |
| switch2 | ether6 | 3.853 | 13.853 | 106 | 106 |
| switch2 | ether7 | 3.853 | 13.853 | 106 | 105 |
| switch2 | host1 | 3.853 | 13.853 | 9 | 10 |
| switch2 | host2 | 3.853 | 13.853 | 10 | 9 |
| switch2 | host3 | 3.853 | 13.853 | 10 | 9 |
| switch2 | host4 | 3.853 | 13.853 | 106 | 106 |
| switch2 | host5 | 3.853 | 13.853 | 106 | 105 |
| switch2 | mgmt | 3.853 | 13.853 | 178 | 133 |

**Learn the MAC on host1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.852 | 15.852 | 36 | 24 |
| switch1 | ether2 | 13.852 | 15.852 | 4 | 4 |
| switch1 | ether3 | 13.852 | 15.852 | 2 | 2 |
| switch1 | ether4 | 13.852 | 15.852 | 2 | 2 |
| switch1 | ether5 | 13.852 | 15.852 | 1 | 2 |
| switch1 | ether6 | 13.852 | 15.852 | 21 | 21 |
| switch1 | ether7 | 13.852 | 15.852 | 20 | 21 |
| switch1 | host1 | 13.852 | 15.852 | 2 | 2 |
| switch1 | host2 | 13.852 | 15.852 | 2 | 2 |
| switch1 | host3 | 13.852 | 15.852 | 1 | 2 |
| switch1 | host4 | 13.852 | 15.852 | 21 | 21 |
| switch1 | host5 | 13.852 | 15.852 | 20 | 21 |
| switch1 | mgmt | 13.852 | 15.852 | 36 | 24 |
| switch2 | ether1 | 13.853 | 15.853 | 37 | 26 |
| switch2 | ether2 | 13.853 | 15.853 | 4 | 4 |
| switch2 | ether3 | 13.853 | 15.853 | 2 | 98 |
| switch2 | ether4 | 13.853 | 15.853 | 2 | 2 |
| switch2 | ether5 | 13.853 | 15.853 | 98 | 2 |
| switch2 | ether6 | 13.853 | 15.853 | 20 | 21 |
| switch2 | ether7 | 13.853 | 15.853 | 21 | 21 |
| switch2 | host1 | 13.853 | 15.853 | 2 | 98 |
| switch2 | host2 | 13.853 | 15.853 | 2 | 2 |
| switch2 | host3 | 13.853 | 15.853 | 98 | 2 |
| switch2 | host4 | 13.853 | 15.853 | 20 | 21 |
| switch2 | host5 | 13.853 | 15.853 | 21 | 21 |
| switch2 | mgmt | 13.853 | 15.853 | 37 | 25 |

**Verify the old location during a silent interval**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.852 | 16.852 | 23 | 16 |
| switch1 | ether2 | 15.852 | 16.852 | 4 | 4 |
| switch1 | ether3 | 15.852 | 16.852 | 1 | 1 |
| switch1 | ether4 | 15.852 | 16.852 | 1 | 1 |
| switch1 | ether5 | 15.852 | 16.852 | 2 | 1 |
| switch1 | ether6 | 15.852 | 16.852 | 11 | 11 |
| switch1 | ether7 | 15.852 | 16.852 | 12 | 11 |
| switch1 | host1 | 15.852 | 16.852 | 1 | 1 |
| switch1 | host2 | 15.852 | 16.852 | 1 | 1 |
| switch1 | host3 | 15.852 | 16.852 | 2 | 1 |
| switch1 | host4 | 15.852 | 16.852 | 11 | 11 |
| switch1 | host5 | 15.852 | 16.852 | 12 | 11 |
| switch1 | mgmt | 15.852 | 16.852 | 23 | 16 |
| switch2 | ether1 | 15.853 | 16.853 | 24 | 20 |
| switch2 | ether2 | 15.853 | 16.853 | 4 | 4 |
| switch2 | ether3 | 15.853 | 16.853 | 0 | 1 |
| switch2 | ether4 | 15.853 | 16.853 | 0 | 1 |
| switch2 | ether5 | 15.853 | 16.853 | 0 | 1 |
| switch2 | ether6 | 15.853 | 16.853 | 11 | 11 |
| switch2 | ether7 | 15.853 | 16.853 | 11 | 11 |
| switch2 | host1 | 15.853 | 16.853 | 0 | 1 |
| switch2 | host2 | 15.853 | 16.853 | 0 | 1 |
| switch2 | host3 | 15.853 | 16.853 | 0 | 1 |
| switch2 | host4 | 15.853 | 16.853 | 11 | 11 |
| switch2 | host5 | 15.853 | 16.853 | 11 | 11 |
| switch2 | mgmt | 15.853 | 16.853 | 24 | 20 |

**Move the MAC to host2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 16.852 | 31.852 | 283 | 197 |
| switch1 | ether2 | 16.852 | 31.852 | 40 | 37 |
| switch1 | ether3 | 16.852 | 31.852 | 17 | 14 |
| switch1 | ether4 | 16.852 | 31.852 | 16 | 15 |
| switch1 | ether5 | 16.852 | 31.852 | 16 | 15 |
| switch1 | ether6 | 16.852 | 31.852 | 161 | 159 |
| switch1 | ether7 | 16.852 | 31.852 | 160 | 159 |
| switch1 | host1 | 16.852 | 31.852 | 17 | 14 |
| switch1 | host2 | 16.852 | 31.852 | 16 | 15 |
| switch1 | host3 | 16.852 | 31.852 | 16 | 15 |
| switch1 | host4 | 16.852 | 31.852 | 161 | 159 |
| switch1 | host5 | 16.852 | 31.852 | 160 | 159 |
| switch1 | mgmt | 16.852 | 31.852 | 283 | 196 |
| switch2 | ether1 | 16.853 | 31.853 | 281 | 202 |
| switch2 | ether2 | 16.853 | 31.853 | 37 | 40 |
| switch2 | ether3 | 16.853 | 31.853 | 14 | 15 |
| switch2 | ether4 | 16.853 | 31.853 | 15 | 1414 |
| switch2 | ether5 | 16.853 | 31.853 | 1415 | 14 |
| switch2 | ether6 | 16.853 | 31.853 | 159 | 158 |
| switch2 | ether7 | 16.853 | 31.853 | 158 | 158 |
| switch2 | host1 | 16.853 | 31.853 | 14 | 15 |
| switch2 | host2 | 16.853 | 31.853 | 15 | 1414 |
| switch2 | host3 | 16.853 | 31.853 | 1415 | 14 |
| switch2 | host4 | 16.853 | 31.853 | 159 | 158 |
| switch2 | host5 | 16.853 | 31.853 | 158 | 158 |
| switch2 | mgmt | 16.853 | 31.853 | 281 | 202 |

**Both shared MAC senders are silent, first 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 31.852 | 41.852 | 190 | 137 |
| switch1 | ether2 | 31.852 | 41.852 | 28 | 28 |
| switch1 | ether3 | 31.852 | 41.852 | 14 | 10 |
| switch1 | ether4 | 31.852 | 41.852 | 14 | 10 |
| switch1 | ether5 | 31.852 | 41.852 | 14 | 10 |
| switch1 | ether6 | 31.852 | 41.852 | 110 | 106 |
| switch1 | ether7 | 31.852 | 41.852 | 110 | 106 |
| switch1 | bridge | 31.852 | 41.852 | 0 | 3 |
| switch1 | host1 | 31.852 | 41.852 | 14 | 10 |
| switch1 | host2 | 31.852 | 41.852 | 14 | 10 |
| switch1 | host3 | 31.852 | 41.852 | 14 | 10 |
| switch1 | host4 | 31.852 | 41.852 | 110 | 106 |
| switch1 | host5 | 31.852 | 41.852 | 110 | 106 |
| switch1 | lo | 31.852 | 41.852 | 1 | 1 |
| switch1 | mgmt | 31.852 | 41.852 | 192 | 139 |
| switch2 | ether1 | 31.853 | 41.853 | 189 | 135 |
| switch2 | ether2 | 31.853 | 41.853 | 28 | 28 |
| switch2 | ether3 | 31.853 | 41.853 | 14 | 10 |
| switch2 | ether4 | 31.853 | 41.853 | 14 | 10 |
| switch2 | ether5 | 31.853 | 41.853 | 14 | 10 |
| switch2 | ether6 | 31.853 | 41.853 | 110 | 106 |
| switch2 | ether7 | 31.853 | 41.853 | 110 | 106 |
| switch2 | bridge | 31.853 | 41.853 | 0 | 3 |
| switch2 | host1 | 31.853 | 41.853 | 14 | 10 |
| switch2 | host2 | 31.853 | 41.853 | 14 | 10 |
| switch2 | host3 | 31.853 | 41.853 | 14 | 10 |
| switch2 | host4 | 31.853 | 41.853 | 110 | 106 |
| switch2 | host5 | 31.853 | 41.853 | 110 | 106 |
| switch2 | lo | 31.853 | 41.853 | 1 | 1 |
| switch2 | mgmt | 31.853 | 41.853 | 191 | 137 |

**Both shared MAC senders are silent, next 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.852 | 161.852 | 2182 | 1559 |
| switch1 | ether2 | 41.852 | 161.852 | 312 | 306 |
| switch1 | ether3 | 41.852 | 161.852 | 137 | 115 |
| switch1 | ether4 | 41.852 | 161.852 | 135 | 117 |
| switch1 | ether5 | 41.852 | 161.852 | 135 | 117 |
| switch1 | ether6 | 41.852 | 161.852 | 1289 | 1271 |
| switch1 | ether7 | 41.852 | 161.852 | 1289 | 1271 |
| switch1 | bridge | 41.852 | 161.852 | 0 | 12 |
| switch1 | host1 | 41.852 | 161.852 | 137 | 115 |
| switch1 | host2 | 41.852 | 161.852 | 135 | 117 |
| switch1 | host3 | 41.852 | 161.852 | 135 | 117 |
| switch1 | host4 | 41.852 | 161.852 | 1289 | 1271 |
| switch1 | host5 | 41.852 | 161.852 | 1289 | 1271 |
| switch1 | lo | 41.852 | 161.852 | 4 | 4 |
| switch1 | mgmt | 41.852 | 161.852 | 2190 | 1566 |
| switch2 | ether1 | 41.853 | 161.853 | 2156 | 1574 |
| switch2 | ether2 | 41.853 | 161.853 | 306 | 312 |
| switch2 | ether3 | 41.853 | 161.853 | 129 | 117 |
| switch2 | ether4 | 41.853 | 161.853 | 131 | 115 |
| switch2 | ether5 | 41.853 | 161.853 | 131 | 115 |
| switch2 | ether6 | 41.853 | 161.853 | 1285 | 1269 |
| switch2 | ether7 | 41.853 | 161.853 | 1285 | 1269 |
| switch2 | bridge | 41.853 | 161.853 | 0 | 12 |
| switch2 | host1 | 41.853 | 161.853 | 129 | 117 |
| switch2 | host2 | 41.853 | 161.853 | 131 | 115 |
| switch2 | host3 | 41.853 | 161.853 | 131 | 115 |
| switch2 | host4 | 41.853 | 161.853 | 1285 | 1269 |
| switch2 | host5 | 41.853 | 161.853 | 1285 | 1269 |
| switch2 | lo | 41.853 | 161.853 | 4 | 4 |
| switch2 | mgmt | 41.853 | 161.853 | 2164 | 1581 |

**Both shared MAC senders are silent, last 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 161.852 | 191.852 | 545 | 386 |
| switch1 | ether2 | 161.852 | 191.852 | 76 | 76 |
| switch1 | ether3 | 161.852 | 191.852 | 33 | 29 |
| switch1 | ether4 | 161.852 | 191.852 | 33 | 29 |
| switch1 | ether5 | 161.852 | 191.852 | 33 | 29 |
| switch1 | ether6 | 161.852 | 191.852 | 320 | 317 |
| switch1 | ether7 | 161.852 | 191.852 | 321 | 317 |
| switch1 | bridge | 161.852 | 191.852 | 0 | 3 |
| switch1 | host1 | 161.852 | 191.852 | 33 | 29 |
| switch1 | host2 | 161.852 | 191.852 | 33 | 29 |
| switch1 | host3 | 161.852 | 191.852 | 33 | 29 |
| switch1 | host4 | 161.852 | 191.852 | 320 | 317 |
| switch1 | host5 | 161.852 | 191.852 | 321 | 317 |
| switch1 | lo | 161.852 | 191.852 | 1 | 1 |
| switch1 | mgmt | 161.852 | 191.852 | 547 | 388 |
| switch2 | ether1 | 161.853 | 191.853 | 543 | 403 |
| switch2 | ether2 | 161.853 | 191.853 | 76 | 76 |
| switch2 | ether3 | 161.853 | 191.853 | 32 | 29 |
| switch2 | ether4 | 161.853 | 191.853 | 32 | 29 |
| switch2 | ether5 | 161.853 | 191.853 | 32 | 29 |
| switch2 | ether6 | 161.853 | 191.853 | 320 | 317 |
| switch2 | ether7 | 161.853 | 191.853 | 321 | 317 |
| switch2 | bridge | 161.853 | 191.853 | 0 | 3 |
| switch2 | host1 | 161.853 | 191.853 | 32 | 29 |
| switch2 | host2 | 161.853 | 191.853 | 32 | 29 |
| switch2 | host3 | 161.853 | 191.853 | 32 | 29 |
| switch2 | host4 | 161.853 | 191.853 | 320 | 317 |
| switch2 | host5 | 161.853 | 191.853 | 321 | 317 |
| switch2 | lo | 161.853 | 191.853 | 1 | 1 |
| switch2 | mgmt | 161.853 | 191.853 | 545 | 405 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 962 samples, 0 unreachable, longest interval 0.200324 s.
- host2 · 962 samples, 0 unreachable, longest interval 0.202366 s.
- host4 · 962 samples, 0 unreachable, longest interval 0.20028 s.
- host5 · 962 samples, 0 unreachable, longest interval 0.200841 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.146 | 3.856 | 4 | 9 |
| host1 | eth2 | -0.146 | 3.856 | 4 | 9 |
| host2 | eth1 | -0.145 | 3.856 | 4 | 9 |
| host2 | eth2 | -0.145 | 3.856 | 4 | 9 |
| host4 | eth1 | -0.147 | 3.855 | 41 | 46 |
| host4 | eth2 | -0.147 | 3.855 | 41 | 47 |
| host5 | eth1 | -0.146 | 3.856 | 42 | 47 |
| host5 | eth2 | -0.146 | 3.856 | 42 | 47 |

**Baseline before either shared MAC sender starts**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.856 | 13.860 | 10 | 9 |
| host1 | eth2 | 3.856 | 13.860 | 9 | 13 |
| host2 | eth1 | 3.856 | 13.861 | 9 | 10 |
| host2 | eth2 | 3.856 | 13.861 | 10 | 12 |
| host4 | eth1 | 3.855 | 13.860 | 107 | 109 |
| host4 | eth2 | 3.855 | 13.860 | 106 | 106 |
| host5 | eth1 | 3.856 | 13.861 | 106 | 108 |
| host5 | eth2 | 3.856 | 13.861 | 105 | 106 |

**Learn the MAC on host1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 13.860 | 15.861 | 98 | 2 |
| host1 | eth2 | 13.860 | 15.861 | 2 | 2 |
| host2 | eth1 | 13.861 | 15.861 | 2 | 2 |
| host2 | eth2 | 13.861 | 15.861 | 2 | 2 |
| host4 | eth1 | 13.860 | 15.861 | 21 | 21 |
| host4 | eth2 | 13.860 | 15.861 | 22 | 21 |
| host5 | eth1 | 13.861 | 15.862 | 21 | 21 |
| host5 | eth2 | 13.861 | 15.862 | 22 | 22 |

**Verify the old location during a silent interval**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 15.861 | 16.862 | 1 | 0 |
| host1 | eth2 | 15.861 | 16.862 | 1 | 1 |
| host2 | eth1 | 15.861 | 16.862 | 1 | 0 |
| host2 | eth2 | 15.861 | 16.862 | 1 | 1 |
| host4 | eth1 | 15.861 | 16.861 | 11 | 10 |
| host4 | eth2 | 15.861 | 16.861 | 10 | 10 |
| host5 | eth1 | 15.862 | 16.862 | 11 | 11 |
| host5 | eth2 | 15.862 | 16.862 | 10 | 10 |

**Move the MAC to host2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 16.862 | 32.068 | 16 | 19 |
| host1 | eth2 | 16.862 | 32.068 | 15 | 17 |
| host2 | eth1 | 16.862 | 32.068 | 1415 | 20 |
| host2 | eth2 | 16.862 | 32.068 | 16 | 16 |
| host4 | eth1 | 16.861 | 32.068 | 163 | 164 |
| host4 | eth2 | 16.861 | 32.068 | 162 | 167 |
| host5 | eth1 | 16.862 | 32.068 | 162 | 162 |
| host5 | eth2 | 16.862 | 32.068 | 161 | 166 |

**Both shared MAC senders are silent, first 10 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 32.068 | 42.073 | 9 | 10 |
| host1 | eth2 | 32.068 | 42.073 | 9 | 14 |
| host2 | eth1 | 32.068 | 42.073 | 9 | 10 |
| host2 | eth2 | 32.068 | 42.073 | 9 | 14 |
| host4 | eth1 | 32.068 | 42.072 | 105 | 110 |
| host4 | eth2 | 32.068 | 42.072 | 105 | 105 |
| host5 | eth1 | 32.068 | 42.073 | 106 | 111 |
| host5 | eth2 | 32.068 | 42.073 | 106 | 105 |

**Both shared MAC senders are silent, next 120 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.073 | 162.126 | 118 | 128 |
| host1 | eth2 | 42.073 | 162.126 | 116 | 138 |
| host2 | eth1 | 42.073 | 162.126 | 116 | 130 |
| host2 | eth2 | 42.073 | 162.126 | 118 | 136 |
| host4 | eth1 | 42.072 | 162.125 | 1272 | 1289 |
| host4 | eth2 | 42.072 | 162.125 | 1270 | 1285 |
| host5 | eth1 | 42.073 | 162.126 | 1272 | 1290 |
| host5 | eth2 | 42.073 | 162.126 | 1270 | 1286 |

**Both shared MAC senders are silent, last 30 s**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 162.126 | 192.139 | 29 | 33 |
| host1 | eth2 | 162.126 | 192.139 | 29 | 32 |
| host2 | eth1 | 162.126 | 192.140 | 29 | 33 |
| host2 | eth2 | 162.126 | 192.140 | 29 | 32 |
| host4 | eth1 | 162.125 | 192.139 | 317 | 322 |
| host4 | eth2 | 162.125 | 192.139 | 317 | 322 |
| host5 | eth1 | 162.126 | 192.139 | 318 | 321 |
| host5 | eth2 | 162.126 | 192.139 | 318 | 321 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.135 | test | sequential-move started in lab small-shared-mac-bystanders |
| -0.474 | state | lab state before the test, try 1: pass |
| -0.448 | switch1 log | script,info networka sequential-move start |
| -0.411 | switch2 log | script,info networka sequential-move start |
| -0.404 | switch log | marker 'networka sequential-move start' written on switch1, switch2 |
| -0.149 | state | check before the steps: pass |
| -0.149 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.149 | state | Both switches run with spanning tree off. pass |
| -0.149 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| -0.149 | state | Both bridges use a heartbeat interval of 5s. pass |
| -0.149 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| -0.149 | state | Both bond members of host4 and host5 collect and distribute. pass |
| -0.148 | state | watching MLAG state on switch1, switch2 |
| -0.148 | state | watching host bonds on host1, host2, host4, host5 |
| -0.148 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.148 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:05 |
| -0.147 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:05 |
| -0.146 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:02 |
| -0.146 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:02 |
| -0.146 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:06 |
| -0.146 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:06 |
| -0.145 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:03 |
| -0.145 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:25:72:03 |
| -0.061 | capture | started at host1:shared-mac |
| -0.061 | capture | started at host2:shared-mac |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at host4:bond0 |
| -0.060 | capture | started at host4:eth1 |
| -0.060 | capture | started at host4:eth2 |
| -0.060 | capture | started at host5:bond0 |
| -0.060 | capture | started at host5:eth1 |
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
| -0.059 | capture | started at switch2:eth5 |
| -0.059 | capture | started at switch2:eth6 |
| -0.005 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.002 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.879 | quiet window | clean |
| 3.879 | step | Baseline before either shared MAC sender starts |
| 13.879 | step | Learn the MAC on host1 |
| 15.920 | state | Learn the MAC on host1 pass |
| 15.920 | step | Verify the old location during a silent interval |
| 16.927 | state | Verify the old location during a silent interval pass |
| 16.927 | step | Move the MAC to host2 |
| 32.155 | state | Move the MAC to host2 pass |
| 32.155 | step | Both shared MAC senders are silent, first 10 s |
| 42.156 | step | Both shared MAC senders are silent, next 120 s |
| 162.162 | state | Both shared MAC senders are silent, next 120 s pass |
| 162.162 | step | Both shared MAC senders are silent, last 30 s |
| 192.169 | state | Both shared MAC senders are silent, last 30 s pass |
| 192.169 | state | MLAG-state sampling stopped |
| 192.204 | state | host-bond sampling stopped |
| 192.205 | steps | last step ended |
| 193.093 | state | check after the steps: pass |
| 193.093 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 193.093 | state | Both switches run with spanning tree off. pass |
| 193.093 | state | Both bridges have mlag-lacp-fallback set to yes. pass |
| 193.093 | state | Both bridges use a heartbeat interval of 5s. pass |
| 193.093 | state | Both bond members of host1, host2 and host3 are eligible. pass |
| 193.093 | state | Both bond members of host4 and host5 collect and distribute. pass |
| 193.093 | streams | measurement ended; captures wait for final replies |
| 193.609 | stopped | captures and streams stopped |
| 193.643 | switch1 log | script,info networka sequential-move end |
| 193.684 | switch2 log | script,info networka sequential-move end |
| 193.686 | switch log | marker 'networka sequential-move end' written on switch1, switch2 |
